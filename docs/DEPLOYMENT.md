# Deployment dan Konfigurasi

## Hosting frontend
- Hosting yang digunakan: GitHub Pages (metadata repository menunjukkan Pages aktif).
- URL yang tercatat: https://masmaildigitalspstempletmaster-cloud.github.io/SPS_AL_HUDA/
- Branch yang diaudit: `main`.
- Status URL live, source branch/folder Pages, dan deployment terakhir: BELUM DIVERIFIKASI.

## Backend
Supabase project ID: `ctnoeyzthhemozomwimd`.
Edge Functions yang teridentifikasi:
- `login-with-username`
- `admin-create-member`
- `admin-set-member-status`
- `profile-update`
- `sps-usage-metrics`

Sumber di repository cocok dengan sumber aktif setelah normalisasi newline akhir.

## Konfigurasi frontend
`assets/js/supabase-config.js` menginisialisasi Supabase client. Jangan pernah menaruh Secret Key atau `service_role` di file frontend. Jangan salin nilai key ke dokumentasi.

## Otomasi
Pada pohon repository yang diaudit tidak ditemukan folder `.github/workflows/`. Status workflow/CI otomatis: belum ditemukan dalam repository pada saat audit.

## Prosedur rilis yang disarankan (belum menjadi konfigurasi aktif)
1. Tinjau perubahan pada branch kerja.
2. Pastikan tidak ada secret atau data pribadi.
3. Jalankan pemeriksaan yang sesuai.
4. Minta review pemilik.
5. Gabungkan melalui Pull Request bila disetujui.
6. Verifikasi deployment Pages.
7. Catat commit SHA, URL, waktu, dan hasil smoke test.
8. Siapkan rollback yang jelas sebelum perubahan berisiko.

Jangan mengklaim prosedur ini sudah otomatis diterapkan.
