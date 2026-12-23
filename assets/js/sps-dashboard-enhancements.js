(() => {
  "use strict";

  const idr = (n) =>
    new Intl.NumberFormat("id-ID", {
      style: "currency",
      currency: "IDR",
      maximumFractionDigits: 0,
    }).format(Number(n || 0));

  function parseNumber(text) {
    const clean = String(text || "").replace(/[^\d-]/g, "");
    if (!clean) return null;
    const val = Number(clean);
    return Number.isFinite(val) ? val : null;
  }

    function runCounterAnimation(el, raw, target, isCurrency) {
    if (el.dataset.spsCounted === "1") return;
    el.dataset.spsCounted = "1";
    const duration = 900;
    const start = performance.now();

    function tick(now) {
      const p = Math.min(1, (now - start) / duration);
      const eased = 1 - Math.pow(1 - p, 3);
      const current = Math.round(target * eased);
      el.textContent = isCurrency ? idr(current) : current.toLocaleString("id-ID");
      if (p < 1) {
        requestAnimationFrame(tick);
      } else {
        el.textContent = raw;
      }
    }

    requestAnimationFrame(tick);
  }

  function animateCounters() {
    const els = Array.from(document.querySelectorAll(".dsh-stats .stat-value"));
    if (!els.length) return;

    if (typeof IntersectionObserver === "undefined") {
      els.forEach((el) => {
        if (el.dataset.spsCounted === "1") return;
        const raw = el.textContent.trim();
        const target = parseNumber(raw);
        if (target === null) return;
        runCounterAnimation(el, raw, target, /rp/i.test(raw));
      });
      return;
    }

    const io = new IntersectionObserver(
      (entries, observer) => {
        entries.forEach((entry) => {
          if (!entry.isIntersecting) return;
          const el = entry.target;
          observer.unobserve(el);
          const raw = el.dataset.spsRaw ?? el.textContent.trim();
          const target = parseNumber(raw);
          if (target === null) return;
          runCounterAnimation(el, raw, target, /rp/i.test(raw));
        });
      },
      { threshold: 0.15 }
    );

    els.forEach((el) => {
      if (el.dataset.spsCounted === "1" || el.dataset.spsObserved === "1") return;
      const raw = el.textContent.trim();
      const target = parseNumber(raw);
      if (target === null) return;
      el.dataset.spsObserved = "1";
      el.dataset.spsRaw = raw;
      el.textContent = /rp/i.test(raw) ? idr(0) : "0";
      io.observe(el);
    });
  }

  function extractDailyData() {
    const map = {};
    const rows = document.querySelectorAll("table tbody tr");
    rows.forEach((tr) => {
      const tds = tr.querySelectorAll("td");
      if (tds.length < 5) return;
      const dateText = (tds[0].textContent || "").trim();
      const dayMatch = dateText.match(/\b(\d{1,2})\s+[A-Za-z]+/);
      if (!dayMatch) return;
      const day = dayMatch[1].padStart(2, "0");
      const label = dateText.split("\n")[0].trim().slice(0, 6);
      const isCashFlow = /arus kas/i.test(dateText);
      const typeText = (tds[2].textContent || "").toLowerCase();
      const amount = Math.abs(parseNumber(tds[4].textContent) || 0);
      if (!amount) return;

      if (!map[day]) {
        map[day] = { day, label: label || day, payment: 0, income: 0, expense: 0 };
      }
      if (typeText.includes("pengeluaran")) {
        map[day].expense += amount;
      } else if (isCashFlow) {
        map[day].income += amount;
      } else {
        map[day].payment += amount;
      }
    });

    return Object.values(map).sort((a, b) => Number(a.day) - Number(b.day));
  }

  function renderDailyChart() {
    const stats = document.querySelector(".dsh-stats");
    if (!stats) return;
    if (document.getElementById("spsDailyChartPanel")) return;

    const data = extractDailyData();
    const panel = document.createElement("section");
    panel.id = "spsDailyChartPanel";
    panel.className = "sps-chart-panel";
    panel.innerHTML = `
      <div class="sps-chart-head">
        <div>
          <h3>Grafik Aktivitas Harian</h3>
          <small>Pembayaran santri (bulanan & lainnya), pemasukan kas, dan pengeluaran.</small>
        </div>
        <div class="sps-chart-legend">
          <span><i style="background:#10b981"></i>Pembayaran Santri</span>
          <span><i style="background:#3b82f6"></i>Pemasukan Lainnya</span>
          <span><i style="background:#ef4444"></i>Pengeluaran</span>
        </div>
      </div>
      <div class="sps-chart-scroll">
        <canvas id="spsDailyChartCanvas" class="sps-chart-canvas"></canvas>
      </div>
    `;
    stats.insertAdjacentElement("afterend", panel);

    const canvas = document.getElementById("spsDailyChartCanvas");
    if (!canvas) return;
    const ctx = canvas.getContext("2d");

    const draw = (progress) => {
      const dpr = window.devicePixelRatio || 1;
      const w = Math.max(520, canvas.clientWidth || 520);
      const h = 240;
      canvas.width = w * dpr;
      canvas.height = h * dpr;
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      ctx.clearRect(0, 0, w, h);

      const pad = { top: 18, right: 16, bottom: 34, left: 54 };
      const cw = w - pad.left - pad.right;
      const ch = h - pad.top - pad.bottom;

      if (!data.length) {
        ctx.fillStyle = "#64748b";
        ctx.font = "13px sans-serif";
        ctx.textAlign = "center";
        ctx.fillText("Belum ada aktivitas transaksi untuk digambar pada bulan ini.", w / 2, h / 2);
        return;
      }

      const maxVal = Math.max(
        100000,
        ...data.flatMap((d) => [d.payment, d.income, d.expense])
      );

      // Grid horizontal
      ctx.strokeStyle = "rgba(100,116,139,0.16)";
      ctx.lineWidth = 1;
      ctx.fillStyle = "#64748b";
      ctx.font = "11px sans-serif";
      ctx.textAlign = "right";
      for (let i = 0; i <= 4; i++) {
        const y = pad.top + ch - (ch * i) / 4;
        ctx.beginPath();
        ctx.moveTo(pad.left, y);
        ctx.lineTo(w - pad.right, y);
        ctx.stroke();
        const v = Math.round((maxVal * i) / 4);
        const lbl = v >= 1000000 ? `${(v / 1000000).toFixed(1)}jt` : v >= 1000 ? `${Math.round(v / 1000)}rb` : `${v}`;
        ctx.fillText(lbl, pad.left - 8, y + 4);
      }

      const groupW = cw / data.length;
      const barW = Math.min(18, Math.max(6, (groupW - 14) / 3));
      const colors = ["#10b981", "#3b82f6", "#ef4444"];

      data.forEach((d, idx) => {
        const cx = pad.left + idx * groupW + groupW / 2;
        const vals = [d.payment, d.income, d.expense];
        const reveal = Math.max(0, Math.min(1, progress * 1.25 - (idx / data.length) * 0.25));

        vals.forEach((val, j) => {
          const bh = (val / maxVal) * ch * reveal;
          const x = cx - (barW * 3 + 4) / 2 + j * (barW + 2);
          const y = pad.top + ch - bh;
          ctx.fillStyle = colors[j];
          ctx.beginPath();
          if (ctx.roundRect) {
            ctx.roundRect(x, y, barW, Math.max(0, bh), [5, 5, 0, 0]);
          } else {
            ctx.rect(x, y, barW, Math.max(0, bh));
          }
          ctx.fill();
        });

        ctx.fillStyle = "#475569";
        ctx.font = "11px sans-serif";
        ctx.textAlign = "center";
        ctx.fillText(d.label, cx, h - 12);
      });
    };

       const animDuration = 1100;
    const startChartAnimation = () => {
      if (panel.dataset.spsChartAnimated === "1") return;
      panel.dataset.spsChartAnimated = "1";
      const start = performance.now();
      function step(now) {
        const p = Math.min(1, (now - start) / animDuration);
        const eased = 1 - Math.pow(1 - p, 3);
        draw(eased);
        if (p < 1) requestAnimationFrame(step);
      }
      requestAnimationFrame(step);
    };

    draw(0);

    if (typeof IntersectionObserver === "undefined") {
      startChartAnimation();
      return;
    }

    const chartObserver = new IntersectionObserver(
      (entries, observer) => {
        entries.forEach((entry) => {
          if (!entry.isIntersecting) return;
          observer.unobserve(entry.target);
          startChartAnimation();
        });
      },
      { threshold: 0.15 }
    );
    chartObserver.observe(panel);
  }
        function navigateTo(target) {
    const navById = {
      history: "paymentHistoryNavigation",
      entry: "paymentEntryNavigation",
      finance: "financeNavigation",
      bills: "billsNavigation",
      reports: "reportsNavigation",
      audit: "auditNavigation",
    };

    let navBtn = null;
    if (navById[target]) {
      navBtn = document.getElementById(navById[target]);
    }
    if (!navBtn) {
      navBtn = document.querySelector(`#mainNav [data-page="${target}"]:not([hidden])`);
    }

    if (navBtn) {
      navBtn.click();
      return;
    }
    if (window.SPSUI?.info) {
      window.SPSUI.info("Menu ini tidak tersedia untuk hak akses Anda.");
    }
  }

  function getCurrentRole() {
    const roleText = (
      document.querySelector("#userRole, #topUserRole")?.textContent || ""
    ).toLowerCase();
    if (/petugas|kasir/.test(roleText)) return "petugas";
    if (/admin|pimpinan|pengawas/.test(roleText)) return "admin_or_pimpinan";

    const footText = (
      document.querySelector(".dsh-foot")?.textContent || ""
    ).toLowerCase();
    if (/hak akses:\s*petugas/.test(footText)) return "petugas";
    if (document.getElementById("paymentEntryNavigation")) return "petugas";

    return "admin_or_pimpinan";
  }

  function guessPageFromCard(card) {
    const label = (card.querySelector(".stat-label")?.textContent || "").toLowerCase();
    const role = getCurrentRole();

    // Akses Petugas / Kasir
    if (role === "petugas") {
      if (/transaksi\s+(hari|bulan)\s+ini|^transaksi/.test(label)) return "history";
      return "entry";
    }

    // Akses Admin & Pimpinan / Pengawas
    if (/pembayaran santri/.test(label)) return "history";
    if (/pemasukan|pengeluaran|saldo/.test(label)) return "finance";
    if (/santri/.test(label)) return "students";
    if (/tagihan|tunggakan|jatuh tempo/.test(label)) return "bills";
    if (/keringanan/.test(label)) return "concessions";
    if (/laporan/.test(label)) return "reports";
    return "reports";
  }

  function bindCardClicks() {
    document.querySelectorAll(".dsh-stats .dsh-stat, .dsh-stats .stat-card").forEach((card) => {
      if (card.dataset.spsClickBound === "1") return;
      card.dataset.spsClickBound = "1";
      card.setAttribute("role", "button");
      card.setAttribute("tabindex", "0");

      const go = () => navigateTo(guessPageFromCard(card));
      card.addEventListener("click", go);
      card.addEventListener("keydown", (e) => {
        if (e.key === "Enter" || e.key === " ") {
          e.preventDefault();
          go();
        }
      });
    });
  }

  function showRowDetail(tr) {
    const tds = tr.querySelectorAll("td");
    if (tds.length < 5) return;
    const fields = [
      ["Tanggal / Kode", tds[0].innerText.trim().replace(/\n+/g, " · ")],
      ["Keterangan", tds[1].innerText.trim().replace(/\n+/g, " · ")],
      ["Jenis", tds[2].innerText.trim()],
      ["Petugas", tds[3].innerText.trim()],
      ["Nominal", tds[4].innerText.trim()],
    ];

    const backdrop = document.createElement("div");
    backdrop.className = "sps-modal-backdrop";
    backdrop.addEventListener("click", (e) => {
      if (e.target === backdrop) backdrop.remove();
    });

    const listHtml = fields
      .map(
        ([k, v]) =>
          `<div class="sps-detail-item"><span>${k}</span><b>${v || "—"}</b></div>`
      )
      .join("");

    const modal = document.createElement("div");
    modal.className = "sps-modal";
    modal.setAttribute("role", "dialog");
    modal.setAttribute("aria-modal", "true");
    modal.innerHTML = `
      <div class="sps-modal-icon info">i</div>
      <h3 class="sps-modal-title">Detail Aktivitas</h3>
      <div class="sps-detail-list">${listHtml}</div>
      <div class="sps-modal-actions">
        <button type="button" class="sps-modal-btn ok" data-sps-close>Tutup</button>
      </div>
    `;
    modal.querySelector("[data-sps-close]").onclick = () => backdrop.remove();
    backdrop.appendChild(modal);
    document.body.appendChild(backdrop);
  }

  function bindActivityRows() {
    document.querySelectorAll(".panel table tbody tr").forEach((tr) => {
      if (tr.dataset.spsRowBound === "1") return;
      if (tr.querySelectorAll("td").length < 5) return;
      tr.dataset.spsRowBound = "1";
      tr.addEventListener("click", () => showRowDetail(tr));
    });
  }
    function enhance() {
    animateCounters();
    renderDailyChart();
    bindCardClicks();
    bindActivityRows();
  }
  const observer = new MutationObserver(() => {
    if (document.querySelector(".dsh-stats")) {
      clearTimeout(window.__spsDashTimer);
      window.__spsDashTimer = setTimeout(enhance, 120);
    }
  });

  document.addEventListener("DOMContentLoaded", () => {
    observer.observe(document.body, { childList: true, subtree: true });
    setTimeout(enhance, 300);
  });
})();
