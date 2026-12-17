
(() => {
  "use strict";

  const db = window.SPS_CORE?.db;
  if (!db) {
    console.error("SPS Core belum tersedia untuk modul keringanan.");
    return;
  }

  const $ = (s, r = document) => r.querySelector(s);
  let ctx = null;
  let paymentTypes = [];
  let concessions = [];
  let busy = false;

  const esc = v => String(v ?? "").replace(/[&<>"']/g, c => ({
    "&": "&amp;", "<": "&lt;", ">": "&gt;",
    '"': "&quot;", "'": "&#39;"
  }[c]));

  const rupiah = v => new Intl.NumberFormat("id-ID", {
    style: "currency",
    currency: "IDR",
    maximumFractionDigits: 0
  }).format(Number(v || 0));

  function toast(message, type = "success") {
    const region = $("#toastRegion");
    if (!region) return alert(message);
    const item = document.createElement("div");
    item.className = "toast " + type;
    item.textContent = message;
    region.append(item);
    setTimeout(() => item.remove(), 3500);
  }

  function today() {
    const d = new Date();
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
  }

  async function getContext() {
    const shared = await window.SPS_CORE.getContext();

    if (shared.role !== "admin") {
      throw new Error("Hanya Admin yang dapat mengelola keringanan.");
    }
    ctx = {
  userId: shared.userId,
  institutionId: shared.institutionId,
  role: shared.role
};
  }
function activeStudentSheet() {
  return $("#spsV1StudentSheet") || $("#dbsSheet");
}

function activeStudentId() {
  const sheet = activeStudentSheet();

  return (
    sheet?.querySelector("[data-db-edit]")?.dataset.dbEdit ||
    sheet?.querySelector("[data-sc-open]")?.dataset.studentId ||
    null
  );
}

function activeStudentName() {
  const sheet = activeStudentSheet();

  return (
    $(".sps-v1-profile h3", sheet)?.textContent ||
    $(".dbs-profile h3", sheet)?.textContent ||
    "Detail santri"
  );
}
  async function loadData(studentId) {
    const [typesResult, concessionsResult] = await Promise.all([
      db.from("payment_types")
        .select("id,name,amount")
        .eq("institution_id", ctx.institutionId)
        .eq("is_active", true)
        .order("name"),

      db.from("student_payment_concessions")
        .select("id,payment_type_id,concession_type,concession_value,reason,valid_from,valid_until,is_active,payment_types(name,amount)")
        .eq("institution_id", ctx.institutionId)
        .eq("student_id", studentId)
        .order("created_at", { ascending: false })
    ]);

    if (typesResult.error) throw typesResult.error;
    if (concessionsResult.error) throw concessionsResult.error;

    paymentTypes = typesResult.data || [];
    concessions = concessionsResult.data || [];
  }

  
function typeLabel(type) {
  return ({
    special_amount: "Nominal khusus",
    discount: "Diskon nominal",
    scholarship: "Beasiswa nominal",
    discount_percentage: "Diskon persentase",
    scholarship_percentage: "Beasiswa persentase",
    exemption: "Pembebasan proporsional"
  })[type] || type;
}


  
function amountLabel(item) {
  const standard = Number(item.payment_types?.amount || 0);
  const value = Number(item.concession_value || 0);

  if (item.concession_type === "exemption") {
    return "Pembebasan 100% selama masa berlaku";
  }

  if (item.concession_type === "special_amount") {
    return `Nominal akhir bulanan ${rupiah(value)} sebelum prorata`;
  }

  if (
    ["discount_percentage", "scholarship_percentage"]
      .includes(item.concession_type)
  ) {
    return `${value}% dari ${rupiah(standard)} sebelum prorata`;
  }

  return `${rupiah(value)} potongan bulanan sebelum prorata`;
}


  function renderList() {
    if (!concessions.length) {
      return `<div class="sc-empty">Belum ada aturan keringanan untuk santri ini.</div>`;
    }

    return concessions.map(item => `
      <article class="sc-item">
        <div class="sc-item-head">
          <div>
            <b>${esc(item.payment_types?.name || "Jenis pembayaran")}</b>
            <small>${esc(typeLabel(item.concession_type))}</small>
          </div>
          <span class="sc-status ${item.is_active ? "active" : "inactive"}">
            ${item.is_active ? "Aktif" : "Nonaktif"}
          </span>
        </div>

        <div class="sc-item-value">${esc(amountLabel(item))}</div>
        <p>${esc(item.reason)}</p>
        <small>Berlaku mulai ${esc(item.valid_from)}
          ${item.valid_until ? `sampai ${esc(item.valid_until)}` : " · Tanpa batas akhir"}
        </small>

        ${item.is_active ? `
          <button type="button" class="btn btn-secondary sc-deactivate"
            data-sc-deactivate="${esc(item.id)}">
            Nonaktifkan aturan
          </button>
        ` : ""}
      </article>
    `).join("");
  }

  function openModal(studentId, studentName) {
    const old = $("#scModal");
    old?.remove();

    const modal = document.createElement("div");
    modal.id = "scModal";
    modal.className = "sc-modal";

    modal.innerHTML = `
      <section class="sc-dialog">
        <div class="sc-heading">
          <div>
            <span class="eyebrow muted">PENGELOLAAN KEUANGAN</span>
            <h2>Keringanan pembayaran</h2>
            <p>${esc(studentName)}</p>
          </div>
          <button type="button" class="icon-btn" data-sc-close>×</button>
        </div>

        <h3>Aturan yang sudah dibuat</h3>
        <div class="sc-list">${renderList()}</div>

        <div class="sc-form-section">
          <h3>Tambah aturan keringanan</h3>

          ${paymentTypes.length ? `
            <form id="scForm">
              <label class="sc-field">
                <span>Jenis pembayaran *</span>
                <select name="payment_type_id" id="scPaymentType" required>
                  <option value="">Pilih pembayaran</option>
                  ${paymentTypes.map(t => `
                    <option value="${esc(t.id)}" data-amount="${Number(t.amount)}">
                      ${esc(t.name)} — ${rupiah(t.amount)}
                    </option>
                  `).join("")}
                </select>
              </label>

              <label class="sc-field">
                <span>Jenis keringanan *</span>
                <select name="concession_type" id="scType" required>
                  
<option value="">Pilih jenis keringanan</option>
<option value="special_amount">Nominal khusus</option>
<option value="discount">Diskon nominal</option>
<option value="scholarship">Beasiswa nominal</option>
<option value="discount_percentage">Diskon persentase</option>
<option value="scholarship_percentage">Beasiswa persentase</option>
<option value="exemption">Pembebasan proporsional</option>

                </select>
              </label>

              <label class="sc-field">
                <span id="scValueLabel">Nominal keringanan *</span>
                <input name="concession_value" id="scValue" type="number"
                  min="0" step="0.01" required placeholder="Masukkan nominal">
                <small id="scValueHelp">Pilih jenis pembayaran dan keringanan terlebih dahulu.</small>
              </label>

              <label class="sc-field">
                <span>Alasan keringanan *</span>
                <textarea name="reason" required minlength="3" maxlength="1000"
                  rows="3" placeholder="Contoh: Beasiswa prestasi atau kondisi ekonomi keluarga"></textarea>
              </label>

              <div class="sc-grid">
                <label class="sc-field">
                  <span>Berlaku mulai *</span>
                  <input name="valid_from" type="date" value="${today()}" required>
                </label>
                <label class="sc-field">
                  <span>Berlaku sampai</span>
                  <input name="valid_until" type="date">
                </label>
              </div>

              <div class="sc-info">
                Pembebasan 100% otomatis menggunakan nominal Rp0 dan status khusus exempt.
              </div>

              <button class="btn btn-primary sc-submit" type="submit">
                Simpan aturan keringanan
              </button>
            </form>
          ` : `
            <div class="sc-empty">
              Belum ada jenis pembayaran aktif. Buat jenis pembayaran terlebih dahulu.
            </div>
          `}
        </div>
      </section>
    `;

    document.body.append(modal);
  }

  
function updateValueHelp() {
  const type = $("#scType");
  const payment = $("#scPaymentType");
  const value = $("#scValue");
  const label = $("#scValueLabel");
  const help = $("#scValueHelp");

  if (!type || !payment || !value) return;

  const selected = payment.selectedOptions[0];
  const standard = Number(selected?.dataset.amount || 0);
  const kind = type.value;

  value.disabled = kind === "exemption";
  value.required = kind !== "exemption";
  value.removeAttribute("max");

  if (kind === "exemption") {
    value.value = "0";
    label.textContent = "Nominal";
    help.textContent =
      "Pembebasan mengikuti jumlah hari berlaku. Jika sebagian bulan, tagihan tetap memiliki sisa pembayaran.";
  } else if (kind === "special_amount") {
    value.value = "";
    value.max = String(standard);
    label.textContent = "Nominal akhir bulanan *";
    help.textContent =
      `Nominal lebih dari Rp0 dan maksimal ${rupiah(standard)}. Dihitung proporsional untuk masa berlaku sebagian bulan.`;
  } else if (
    kind === "discount" ||
    kind === "scholarship"
  ) {
    value.value = "";
    value.max = String(Math.max(0, standard - 1));
    label.textContent = "Potongan nominal bulanan *";
    help.textContent =
      `Potongan bulanan harus kurang dari ${rupiah(standard)}.`;
  } else if (
    kind === "discount_percentage" ||
    kind === "scholarship_percentage"
  ) {
    value.value = "";
    value.max = "100";
    label.textContent = "Persentase keringanan *";
    help.textContent =
      "Masukkan persentase lebih dari 0 sampai maksimal 100%.";
  } else {
    value.value = "";
    label.textContent = "Nominal keringanan *";
    help.textContent = "Pilih jenis keringanan.";
  }
}

  async function saveForm(form, studentId) {
    if (busy) return;

    const data = new FormData(form);
    const paymentTypeId = data.get("payment_type_id");
    const kind = data.get("concession_type");
    const value = kind === "exemption" ? 0 : Number(data.get("concession_value"));
    const reason = String(data.get("reason") || "").trim();
    const validFrom = data.get("valid_from");
    const validUntil = data.get("valid_until") || null;
    const paymentType = paymentTypes.find(x => x.id === paymentTypeId);

    if (!paymentType) {
      toast("Jenis pembayaran tidak valid.", "error");
      return;
    }

    const standard = Number(paymentType.amount);

    if (kind === "special_amount" && !(value > 0 && value <= standard)) {
      toast("Nominal khusus harus lebih dari Rp0 dan tidak melebihi nominal standar.", "error");
      return;
    }

    
if (
  ["discount", "scholarship"].includes(kind) &&
  !(value > 0 && value < standard)
) {
  toast(
    "Nominal potongan harus lebih dari Rp0 dan kurang dari nominal standar.",
    "error"
  );
  return;
}

if (
  ["discount_percentage", "scholarship_percentage"].includes(kind) &&
  !(value > 0 && value <= 100)
) {
  toast(
    "Persentase harus lebih dari 0 dan maksimal 100%.",
    "error"
  );
  return;
}


    if (kind === "exemption" && value !== 0) {
      toast("Pembebasan 100% harus menggunakan nominal Rp0.", "error");
      return;
    }

    if (!kind || !validFrom || reason.length < 3) {
      toast("Lengkapi data keringanan terlebih dahulu.", "error");
      return;
    }

    if (validUntil && validUntil < validFrom) {
      toast("Tanggal akhir tidak boleh lebih awal dari tanggal mulai.", "error");
      return;
    }

    
const duplicate = concessions.some(x => {
  if (
    !x.is_active ||
    x.payment_type_id !== paymentTypeId
  ) {
    return false;
  }

  const existingStart = x.valid_from;
  const existingEnd = x.valid_until || "9999-12-31";

  const newStart = validFrom;
  const newEnd = validUntil || "9999-12-31";

  return (
    existingStart <= newEnd &&
    existingEnd >= newStart
  );
});

if (duplicate) {
  toast(
    "Masa berlaku bertumpang tindih dengan aturan keringanan aktif lainnya.",
    "error"
  );
  return;
}


    if (duplicate) {
      toast("Masih ada aturan aktif untuk jenis pembayaran ini. Nonaktifkan aturan lama terlebih dahulu.", "error");
      return;
    }

    busy = true;
    const button = $(".sc-submit");
    if (button) {
      button.disabled = true;
      button.textContent = "Menyimpan...";
    }

    try {
      const { error } = await db
        .from("student_payment_concessions")
        .insert({
          institution_id: ctx.institutionId,
          student_id: studentId,
          payment_type_id: paymentTypeId,
          concession_type: kind,
          concession_value: value,
          reason,
          valid_from: validFrom,
          valid_until: validUntil,
          is_active: true,
          approved_by: ctx.userId
        });

      if (error) throw error;

      toast("Aturan keringanan berhasil disimpan.");
      await loadData(studentId);
      openModal(studentId, activeStudentName());
    } catch (error) {
      console.error("Simpan keringanan:", error);
      toast(error.message || "Aturan keringanan gagal disimpan.", "error");
      if (button) {
        button.disabled = false;
        button.textContent = "Simpan aturan keringanan";
      }
    } finally {
      busy = false;
    }
  }

  async function deactivate(id, studentId) {
    if (busy) return;
    if (!confirm("Nonaktifkan aturan keringanan ini?")) return;

    busy = true;
    try {
      const { error } = await db
        .from("student_payment_concessions")
        .update({ is_active: false })
        .eq("id", id)
        .eq("institution_id", ctx.institutionId);

      if (error) throw error;

      toast("Aturan keringanan berhasil dinonaktifkan.");
      await loadData(studentId);
      openModal(studentId, activeStudentName());
    } catch (error) {
      console.error("Nonaktifkan keringanan:", error);
      toast(error.message || "Aturan gagal dinonaktifkan.", "error");
    } finally {
      busy = false;
    }
  }

  async function showManager(studentId, studentName) {
    try {
      await getContext();
      await loadData(studentId);
      openModal(studentId, studentName);
    } catch (error) {
      console.error(error);
      toast(error.message || "Data keringanan gagal dimuat.", "error");
    }
  }

function addButton(sheet) {
  if (!ctx || ctx.role !== "admin") return;

  const actions = $(".dbs-sheet-actions", sheet);
  if (!actions || $("[data-sc-open]", actions)) return;

  const button = document.createElement("button");
  button.type = "button";
  button.className = "btn btn-secondary";
  button.dataset.scOpen = "";
  button.dataset.studentId =
    sheet.querySelector("[data-db-edit]")?.dataset.dbEdit || "";

  button.textContent = "Atur keringanan";
  actions.prepend(button);
}

  document.addEventListener("click", async event => {
    const open = event.target.closest("[data-sc-open]");
    if (open) {
      event.preventDefault();
      const studentId = activeStudentId();
      const studentName = activeStudentName();

if (!studentId) {
  toast("Identitas santri tidak ditemukan.", "error");
  return;
}

await showManager(studentId, studentName);
return;
    }

    if (event.target.closest("[data-sc-close]") ||
        event.target.id === "scModal") {
      $("#scModal")?.remove();
      return;
    }

    const deactivateButton = event.target.closest("[data-sc-deactivate]");
    if (deactivateButton) {
      const studentId = activeStudentId();
      if (studentId) {
        await deactivate(deactivateButton.dataset.scDeactivate, studentId);
      }
    }
  });

  document.addEventListener("change", event => {
    if (event.target.id === "scType" ||
        event.target.id === "scPaymentType") {
      updateValueHelp();
    }
  });

  document.addEventListener("submit", event => {
    if (event.target.id !== "scForm") return;
    event.preventDefault();

    const studentId = activeStudentId();
    if (studentId) saveForm(event.target, studentId);
  });


  let contextPromise = null;

  async function ensureContextAndButton(sheet) {
    if (!ctx) {
      if (!contextPromise) {
        contextPromise = window.SPS_CORE.getContext()
          .then(shared => {
            ctx = {
              userId: shared.userId,
              institutionId: shared.institutionId,
              role: shared.role
            };
            return ctx;
          })
          .catch(error => {
            console.error("Gagal memuat konteks keringanan:", error);
            return null;
          })
          .finally(() => {
            contextPromise = null;
          });
      }

      await contextPromise;
    }

    if (sheet && document.body.contains(sheet)) {
      addButton(sheet);
    }
  }

  const observer = new MutationObserver(() => {
    const sheet = $("#dbsSheet");
    if (sheet) {
      ensureContextAndButton(sheet);
    }
  });

  observer.observe(document.body, {
    childList: true,
    subtree: true
  });

  db.auth.onAuthStateChange(() => {
    ctx = null;
    const sheet = $("#dbsSheet");
    if (sheet) {
      ensureContextAndButton(sheet);
    }
  });

  console.info("Modul pengelolaan keringanan siap.");
})();
