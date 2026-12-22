## 2026-12-22 — Peningkatan UI Modern, Toast/Modal Seragam & Tagihan Otomatis

- **Pembayaran di Muka:** Menambahkan `+3 / +6 / +12 bln` tanpa pop-up konfirmasi browser (`public.generate_student_future_bills`) serta reset nominal saat kembali ke tab `Tunggakan`.
- **Notifikasi & Konfirmasi Modern (`assets/css/sps-ui.css`, `assets/js/sps-ui.js`):** Menambahkan `SPSUI` toast & modal modern serta override otomatis `window.alert()`.
- **Tagihan Bulanan Otomatis (Supabase):** Trigger `trg_payment_types_auto_bills` otomatis membuat tagihan bulan berjalan saat jenis pembayaran bulanan baru dibuat/diaktifkan (serta opsi `pg_cron` setiap tanggal 1).
- **Tema & Formulir Modern (`assets/css/sps-modern-theme.css`):** Sidebar indigo-ungu, 4 kartu statistik gradasi (hijau, biru, ungu, oranye) selaras `docs/dashboard-responsive-reference.jpg`, tombol & input formulir seragam, serta grid 2×2 di HP.
- **Belum Selesai (Opsional Template):** Ekspor skema SQL lengkap ke `supabase/migrations/` untuk kemudahan instalasi di Supabase klien baru.
## 2026-12-22 — Pembayaran di Muka Multi-Bulan & Sinkronisasi Filter Tagihan

- **Perubahan Database (Supabase):** Menambahkan fungsi `private.generate_student_future_bills_core()` dan RPC `public.generate_student_future_bills(p_institution_id, p_student_id, p_months_ahead)` (1–24 bulan) agar Admin & Petugas dapat menyiapkan tagihan bulanan mendatang untuk 1 santri tanpa tagihan ganda (`on conflict do nothing`), tetap menerapkan keringanan, prorata, tanggal wajib bayar, dan audit log.
- **Perubahan Frontend (`assets/js/payment-transactions-integration.js`):**
  - Reset nominal tagihan mendatang saat berpindah dari tab `Semua Tagihan` ke `Tunggakan` agar `Total pembayaran` selalu sinkron.
  - Menambahkan tombol `+3 bln`, `+6 bln`, dan `+12 bln` pada tab `Semua Tagihan` untuk memanggil `generate_student_future_bills` dan memuat ulang daftar tagihan santri.
- **Status Audit:** VERIFIED (2026-12-22) — Sudah diuji langsung oleh pemilik proyek di aplikasi live dan berjalan sesuai harapan.
- **Belum Selesai (Berikutnya):** Ekspor skema SQL lengkap ke folder `supabase/migrations/` agar template siap *copy-paste* ke klien baru.
CHANGELOG — SPS MASTER TEMPLATE

Dokumen ini mencatat perubahan penting pada SPS MASTER TEMPLATE, baik perubahan fitur, perbaikan bug, database, keamanan, tampilan, maupun dokumentasi.

Changelog harus mencatat perubahan yang benar-benar dilakukan. Rencana pekerjaan tidak boleh dicatat sebagai perubahan yang sudah selesai.

Format Status

- "SELESAI": perubahan sudah diterapkan dan hasilnya sudah dikonfirmasi.
- "SELESAI SEBAGIAN": sebagian pekerjaan sudah dilakukan.
- "DALAM PENGERJAAN": perubahan sedang dikerjakan.
- "DIRANCANG": masih berupa rencana.
- "DIBATALKAN": perubahan tidak jadi dilakukan.

[22-12-2026] Konsolidasi Dokumentasi Proyek

Status: SELESAI SEBAGIAN

Dokumentasi yang telah disusun atau diperbarui

- "AGENTS.md"
- "README.md"
- "PROJECT_STATUS.md"
- "TASKS.md"
- "DECISIONS.md"
- "HANDOVER.md"
- "CHANGELOG.md"
- "AUDIT_CHECKLIST.md"
- "SPS_MASTER_WORKLOG.md"
- "PANDUAN-PENGGUNA-FINAL-V1.md"
- "docs/README.md"
- "docs/BUSINESS_RULES.md"
- "docs/BILLING_PAYMENT_FLOW.md"
- "docs/UI_UX_GUIDELINES.md"
- "docs/FEATURES.md"
- "docs/ARCHITECTURE.md"
- "docs/DATABASE.md"
- "docs/SECURITY.md"
- "docs/DEPLOYMENT.md"
- "docs/OPERATIONS.md"
- "docs/MULTI_AI_WORKFLOW.md"

Tambahan referensi desain dashboard responsif:

- "docs/dashboard-responsive-reference.jpg"

Catatan: referensi dashboard merupakan acuan visual. Implementasi dashboard responsif masih termasuk pekerjaan penyempurnaan, bukan perubahan fitur yang sudah selesai.

Tujuan

- Menyatukan aturan bisnis SPS.
- Menjelaskan arsitektur dan struktur aplikasi.
- Menetapkan standar keamanan.
- Menjelaskan workflow pengembangan.
- Memudahkan AI berbeda melanjutkan pekerjaan.
- Mengurangi pemeriksaan berulang.
- Menyediakan pedoman verifikasi berbasis bukti.

Catatan

Dokumen yang sudah disimpan oleh pemilik proyek belum otomatis berarti seluruh isinya sudah diverifikasi terhadap implementasi terbaru.

Pemeriksaan konsistensi dan sinkronisasi dokumentasi tetap diperlukan.

Riwayat Perubahan Sebelumnya

Autentikasi dan Akun

Fitur yang pernah dilaporkan telah dikembangkan atau diuji:

- Login username dan password.
- Aturan username case-sensitive.
- Pemulihan username melalui OTP.
- Pemulihan password.
- Penggantian password dengan verifikasi password lama.
- Penggantian email dengan konfirmasi.
- Pemilihan role saat login.
- Kontrol tampil/sembunyi password.

Keamanan

Pekerjaan keamanan yang pernah dilaporkan:

- Penerapan RLS.
- Pembatasan hak akses berdasarkan role.
- Pemeriksaan akses tabel.
- Pemeriksaan Edge Function.
- Konfigurasi CORS dan frontend origin.
- Pengaturan SMTP.
- Perlindungan terhadap password bocor.

Tagihan dan Keringanan

Pekerjaan yang pernah dilaporkan:

- Perhitungan prorata santri baru.
- Keringanan nominal rupiah.
- Keringanan persentase.
- Pembebasan tagihan.
- Snapshot tagihan.
- Pencegahan keringanan tumpang tindih.
- Pencegahan tagihan ganda.

Data Santri

Pernah terjadi masalah halaman Daftar Santri yang terus menampilkan status memuat data.

Masalah kemudian dilaporkan berhasil diperbaiki melalui perubahan pada integrasi JavaScript santri dan "assets/js/app.js".

Pemilik proyek mengonfirmasi data santri kembali muncul.

Template Pencatatan Perubahan Baru

Setiap perubahan baru wajib menggunakan format berikut:

[Tanggal] Nama Perubahan

Status: DALAM PENGERJAAN / SELESAI SEBAGIAN / SELESAI / DIRANCANG / DIBATALKAN

Kategori: Fitur / Bug Fix / Database / Security / UI-UX / Documentation / Performance

Masalah atau Tujuan:

Jelaskan alasan perubahan.

Bagian yang Diubah:

Tuliskan file, tabel, fungsi, atau konfigurasi yang terdampak.

Perubahan:

Jelaskan apa yang benar-benar dilakukan.

Pengujian:

Tuliskan langkah pengujian dan hasilnya.

Bukti:

Cantumkan commit, hasil query, hasil pengujian, atau referensi lain jika tersedia.

Dampak dan Risiko:

Jelaskan dampak terhadap fitur lain, role, database, atau keamanan.

Persetujuan Pemilik Proyek:

Tuliskan status persetujuan jika perubahan memerlukan persetujuan.

---

Aturan Pemeliharaan Changelog

1. Tambahkan catatan terbaru di bagian paling atas.
2. Jangan menghapus riwayat perubahan sebelumnya.
3. Jangan mencatat rencana sebagai pekerjaan selesai.
4. Jangan mengklaim pengujian berhasil tanpa bukti.
5. Cantumkan file dan database yang terdampak.
6. Catat perubahan yang memengaruhi aturan bisnis atau keamanan.
7. Jika perubahan membatalkan keputusan lama, perbarui "DECISIONS.md".
8. Jika perubahan mengubah kondisi proyek, perbarui "PROJECT_STATUS.md".
9. Jika pekerjaan belum selesai, tuliskan bagian yang masih tertunda.

Prinsip utama: changelog adalah riwayat faktual perkembangan SPS, bukan daftar klaim keberhasilan.
