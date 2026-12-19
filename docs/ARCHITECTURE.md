# Arsitektur Aplikasi SPS

## Gambaran umum
Aplikasi menggunakan frontend statis berbasis HTML/CSS/JavaScript browser dan layanan Supabase sebagai backend. `index.html` memuat Supabase JS SDK v2 dari CDN, konfigurasi client, modul inti, lalu modul fitur.

## Diagram tingkat tinggi
```text
Browser / GitHub Pages
  ├── index.html
  ├── assets/css/*.css
  └── assets/js/*.js
        ├── Supabase JS SDK v2
        ├── Supabase Auth
        ├── Supabase Data API / PostgreSQL
        ├── Supabase Storage
        └── Supabase Edge Functions
```

Diagram ini menunjukkan integrasi yang teridentifikasi dari kode dan inventaris layanan. Detail setiap request dan alur runtime perlu diverifikasi per fitur.

## Modul frontend yang ditemukan
- `supabase-config.js`: konfigurasi client Supabase.
- `access-context.js`: konteks akses.
- `sps-core.js`, `app.js`: modul inti aplikasi.
- `auth.js`: autentikasi.
- `students-integration.js`: data santri.
- `student-concessions-integration.js`: keringanan.
- `staff-integration.js`: petugas/tim.
- `payment-types-integration.js`: jenis pembayaran.
- `monthly-bills-integration.js`: tagihan bulanan.
- `payment-transactions-integration.js`: transaksi.
- `finance-integration.js`: keuangan.
- `dashboard-integration.js`: dashboard.
- `reports-integration.js`: laporan.
- `settings-integration.js`: pengaturan.
- `appearance-integration.js`: tampilan.
- `audit-integration.js`: aktivitas/audit.
- `capacity-archive-integration.js`, `capacity-monitor-integration.js`, `capacity-zip-backup.js`: kapasitas/backup.
- `profile-integration.js`: profil.
- `student-v1-enhancements.js`: peningkatan antarmuka santri.

Nama modul bukan jaminan seluruh fungsi internalnya aktif atau lulus pengujian.

## Edge Functions
Folder `supabase/functions/` berisi:
- `login-with-username`
- `admin-create-member`
- `admin-set-member-status`
- `profile-update`
- `sps-usage-metrics`

Sumber fungsi di GitHub dibandingkan dengan fungsi aktif Supabase saat audit dan cocok setelah mengabaikan newline akhir.

## Ketergantungan eksternal yang direferensikan
- `@supabase/supabase-js@2`
- `jszip@3.10.1`
- `qrcodejs@1.0.0`
- `html5-qrcode@2.3.8`

Karena beberapa dependensi dimuat dari CDN, ketersediaan CDN dan kebijakan versi merupakan bagian dari risiko supply-chain. Tidak ditemukan manifest/lockfile npm dalam pohon repository saat audit.

## Hal yang belum diketahui
- Detail lengkap diagram alur setiap transaksi.
- Seluruh pemanggilan RPC per modul.
- Strategi error handling global dan observability.
- Strategi test otomatis.
- Mekanisme rilis/rollback yang teruji.
