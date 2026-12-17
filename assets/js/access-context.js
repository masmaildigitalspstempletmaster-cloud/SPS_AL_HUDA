
(() => {
  "use strict";

  const roles = {
    admin: "Administrator",
    pimpinan: "Pimpinan / Pengawas",
    petugas: "Petugas Pembayaran"
  };

  const form = document.querySelector("#loginForm");
  if (!form) return;

  const params = new URLSearchParams(location.search);
  const currentRole = params.get("akses");

  const select = document.createElement("select");
  select.id = "spsRoleSelect";
  select.name = "role";
  select.required = true;
  select.autocomplete = "off";

  select.innerHTML = `
    <option value="">Pilih hak akses</option>
    ${Object.entries(roles).map(([value, label]) =>
      `<option value="${value}">${label}</option>`
    ).join("")}
  `;

  if (Object.hasOwn(roles, currentRole)) {
    select.value = currentRole;
  }

  const label = document.createElement("label");
  label.htmlFor = "spsRoleSelect";
  label.textContent = "Hak Akses";

  const button = form.querySelector('button[type="submit"]');

  form.insertBefore(label, button);
  form.insertBefore(select, button);

  select.addEventListener("change", () => {
    const role = select.value;

    if (!Object.hasOwn(roles, role)) return;

    const url = new URL(location.href);
    url.searchParams.set("akses", role);

    // Tetap pada tab yang sama.
    location.replace(
      url.pathname + url.search + url.hash
    );
  });
})();
