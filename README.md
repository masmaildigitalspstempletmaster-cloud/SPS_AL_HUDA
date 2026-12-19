# SPS Al-Huda — Sistem Pembayaran Santri

Repository ini berisi aplikasi web SPS Al-Huda. Dokumentasi ini disusun dari audit read-only repository dan Supabase pada 19 Desember 2026. Status yang belum memiliki bukti langsung ditandai secara eksplisit.

## Repository dan deployment
- Repository: https://github.com/masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA
- Branch yang diaudit: `main`
- Alamat GitHub Pages yang tercatat dalam konteks project: https://masmaildigitalspstempletmaster-cloud.github.io/SPS_AL_HUDA/
- GitHub Pages: metadata repository menunjukkan aktif; keberhasilan deployment/akses langsung belum diverifikasi dalam audit ini.

## Teknologi yang ditemukan
- Frontend: HTML5, CSS, JavaScript browser.
- Backend: Supabase.
- Database: PostgreSQL 17, region Singapore.
- Client SDK: `@supabase/supabase-js` v2 melalui CDN.
- Edge Functions: Deno/TypeScript.
- Library CDN lain yang direferensikan: JSZip 3.10.1, QRCode.js 1.0.0, html5-qrcode 2.3.8.

Tidak ditemukan `package.json`, lockfile, test runner, atau workflow GitHub Actions pada pohon repository yang diaudit.

## Struktur utama
```text
.
├── index.html
├── README.md
├── AGENTS.md
├── PROJECT_STATUS.md
├── TASKS.md
├── DECISIONS.md
├── CHANGELOG.md
├── HANDOVER.md
├── PANDUAN-PENGGUNA-FINAL-V1.md
├── SPS_MASTER_WORKLOG.md
├── assets/
│   ├── css/
│   └── js/
├── supabase/
│   └── functions/
└── docs/
```
Dokumen di atas adalah struktur dokumentasi yang diusulkan dalam paket ini. Sebelum disetujui dan diunggah, sebagian file dokumentasi tersebut memang belum ada di repository.

## Fitur/modul yang teridentifikasi
Modul frontend meliputi autentikasi, konteks akses, dashboard, data santri, petugas/tim, jenis pembayaran, tagihan bulanan, transaksi pembayaran, keuangan, laporan, pengaturan, tampilan, audit aktivitas, pemantauan kapasitas, dan backup ZIP. Daftar ini adalah inventaris modul berdasarkan nama file dan referensi `index.html`, bukan sertifikasi bahwa seluruh alur fitur telah lulus uji.

## Supabase
- Project ID: `ctnoeyzthhemozomwimd` (identifier project, bukan kredensial).
- 11 tabel pada schema `public` terinventarisasi.
- Semua 11 tabel tersebut dilaporkan mengaktifkan RLS.
- 5 Edge Functions aktif dan sumbernya telah dibandingkan dengan file repository; setelah mengabaikan newline akhir, isinya cocok.
- 2 bucket Storage ditemukan privat.
- Dashboard mencatat 4 migration; arsip SQL migration belum ditemukan dalam repository.

Rincian ada di `docs/DATABASE.md` dan `docs/SECURITY.md`.

## Mulai bekerja sebagai AI
1. Baca `AGENTS.md`.
2. Baca `PROJECT_STATUS.md`, `TASKS.md`, `DECISIONS.md`, dan `HANDOVER.md`.
3. Baca dokumen teknis yang sesuai di `docs/`.
4. Cocokkan status dengan repository dan layanan aktual sebelum mengubah apa pun.
5. Minta persetujuan pemilik sebelum perubahan kode, database, konfigurasi, deployment, atau tindakan destruktif.

## Status project
Project sudah memiliki frontend dan backend yang terhubung. Audit menemukan pekerjaan dokumentasi, pengarsipan migration, pengujian fungsional, verifikasi deployment, dan peninjauan keamanan yang masih perlu ditindaklanjuti. Lihat `PROJECT_STATUS.md` dan `TASKS.md`.

## Keamanan
Jangan pernah memasukkan kredensial rahasia ke repository. Publishable key yang memang digunakan di frontend berbeda dari Secret Key/Service Role Key. Backup dapat berisi data pribadi dan harus diperlakukan sebagai data sensitif.
