
(() => {
  "use strict";

  const roles = {
    admin: "Administrator",
    pimpinan: "Pimpinan / Pengawas",
    petugas: "Petugas Pembayaran"
  };

  const params = new URLSearchParams(location.search);
  const role = params.get("akses");

  window.SPS_ACCESS_ROLE = Object.hasOwn(roles, role)
    ? role
    : null;

  function renderAccessContext() {
    const wrap = document.querySelector(
      "#loginScreen .login-form-wrap"
    );

    if (!wrap || document.querySelector("#spsAccessContext")) return;

    const panel = document.createElement("section");
    panel.id = "spsAccessContext";
    panel.className = "sps-access-context";

    const links = Object.entries(roles).map(([key, label]) => `
      <a href="?akses=${key}" target="_blank" rel="noopener">
        <span>${label}</span>
        <span>↗</span>
      </a>
    `).join("");

    if (window.SPS_ACCESS_ROLE) {
      panel.innerHTML = `
        <div class="sps-access-current">
          <small>HALAMAN PENGUJIAN AKSES</small>
          <strong>${roles[role]}</strong>
          <span>Login hanya menerima akun dengan hak akses ini.</span>
        </div>
        <details>
          <summary>Buka halaman akses lainnya</summary>
          <div class="sps-access-links">${links}</div>
        </details>
      `;
    } else {
      panel.innerHTML = `
        <div class="sps-access-current">
          <small>PILIH HALAMAN PENGUJIAN</small>
          <strong>Selamat datang di SPS</strong>
          <span>Pilih salah satu akses untuk membuka halaman login.</span>
        </div>
        <div class="sps-access-links">${links}</div>
      `;
    }

    wrap.insertBefore(panel, document.querySelector("#loginForm"));
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", renderAccessContext);
  } else {
    renderAccessContext();
  }
})();
