Dokumentasi Teknis SPS

Folder ini berisi dokumentasi teknis resmi SPS (Sistem Pembayaran Santri) — Mas Mail Digital.

Dokumen di sini menjadi pedoman bagi pengembang dan seluruh AI yang membantu pemeliharaan maupun pengembangan SPS.

1. Daftar Dokumentasi

Dokumen| Isi dan Fungsi
"ARCHITECTURE.md"| Arsitektur aplikasi, hubungan frontend, backend, dan database.
"BUSINESS_RULES.md"| Aturan bisnis dan ketentuan operasional SPS.
"BILLING_PAYMENT_FLOW.md"| Alur pembuatan tagihan, pembayaran, alokasi, dan status tagihan.
"DATABASE.md"| Struktur tabel, relasi, fungsi, dan aturan database.
"SECURITY.md"| Autentikasi, otorisasi, RLS, dan keamanan sistem.
"UI_UX_GUIDELINES.md"| Standar tampilan, navigasi, responsivitas, dan pengalaman pengguna.
"FEATURES.md"| Daftar modul, fitur, dan fungsi aplikasi.
"DEPLOYMENT.md"| Standar publikasi, deployment, dan pembaruan aplikasi.
"OPERATIONS.md"| Panduan operasional, pemeliharaan, dan penanganan masalah.
"MULTI_AI_WORKFLOW.md"| Aturan kerja dan koordinasi pengembangan menggunakan beberapa AI.

2. Urutan Membaca Dokumentasi

AI atau pengembang yang baru melanjutkan proyek wajib mengikuti urutan berikut:

1. Membaca "../AGENTS.md" untuk memahami instruksi kerja wajib.
2. Membaca "../README.md" untuk memahami gambaran proyek.
3. Membaca "../PROJECT_STATUS.md" untuk mengetahui kondisi terakhir proyek.
4. Membaca "../DECISIONS.md" untuk memahami keputusan resmi pemilik.
5. Membaca "../TASKS.md" untuk mengetahui pekerjaan yang masih terbuka.
6. Membaca "../HANDOVER.md" untuk memahami konteks serah terima.
7. Membaca "../AUDIT_CHECKLIST.md" untuk memahami standar pemeriksaan.
8. Membaca dokumen teknis yang relevan dengan pekerjaan.
9. Membaca "../CHANGELOG.md" untuk memahami riwayat perubahan.
10. Memeriksa kode atau database aktual apabila diperlukan.
11. Memastikan bukti terbaru sebelum menyatakan pekerjaan berhasil.

Jangan mengulang pemeriksaan yang masih valid tanpa alasan teknis.

3. Panduan Memilih Dokumen

Jika mengembangkan atau memperbaiki fitur

Baca:

- "ARCHITECTURE.md"
- "FEATURES.md"
- "UI_UX_GUIDELINES.md"
- "MULTI_AI_WORKFLOW.md"

Jika mengubah aturan tagihan atau pembayaran

Baca:

- "BUSINESS_RULES.md"
- "BILLING_PAYMENT_FLOW.md"
- "DATABASE.md"

Jika mengubah autentikasi atau keamanan

Baca:

- "SECURITY.md"
- "ARCHITECTURE.md"
- "DATABASE.md"

Jika mengubah database

Baca:

- "DATABASE.md"
- "BUSINESS_RULES.md"
- "SECURITY.md"

Jika melakukan deployment atau pembaruan

Baca:

- "DEPLOYMENT.md"
- "OPERATIONS.md"
- "SECURITY.md"

Jika melanjutkan pekerjaan dari AI sebelumnya

Baca:

- "../HANDOVER.md"
- "../PROJECT_STATUS.md"
- "../TASKS.md"
- "MULTI_AI_WORKFLOW.md"

4. Prinsip Konsistensi Dokumentasi

Seluruh dokumentasi harus mengikuti prinsip berikut:

1. Keputusan resmi pemilik proyek di "../DECISIONS.md" menjadi acuan keputusan bisnis.
2. Aturan bisnis dijelaskan secara terperinci dalam "BUSINESS_RULES.md".
3. Alur tagihan dan pembayaran mengikuti "BILLING_PAYMENT_FLOW.md".
4. Struktur database harus sesuai dengan implementasi Supabase aktual.
5. Dokumentasi tidak boleh menyatakan fitur sudah berjalan tanpa bukti.
6. Jika ditemukan perbedaan antara dokumentasi dan implementasi, catat sebagai temuan audit.
7. Jangan mengubah aturan bisnis hanya berdasarkan asumsi AI.
8. Perubahan penting harus diperbarui pada dokumentasi terkait.

5. Status dan Pemeliharaan

Dokumentasi perlu diperbarui apabila terjadi:

- Penambahan atau penghapusan fitur.
- Perubahan aturan bisnis.
- Perubahan struktur database.
- Perubahan autentikasi dan hak akses.
- Perubahan desain atau navigasi.
- Perubahan konfigurasi deployment.
- Perbaikan bug yang berdampak pada cara kerja sistem.

Setiap pembaruan harus mencantumkan informasi yang jelas dan tidak bertentangan dengan dokumen lain.

6. Batasan dan Keamanan

- Dokumentasi tidak boleh memuat password, Secret Key, Service Role Key, atau kredensial rahasia.
- Jangan menjalankan SQL atau mengubah database hanya berdasarkan contoh dokumentasi.
- Verifikasi struktur database dan fungsi aktual sebelum memberikan instruksi perubahan.
- Jangan menghapus data atau riwayat transaksi untuk menyelesaikan masalah tanpa persetujuan pemilik.
- Semua perubahan harus mempertahankan keamanan dan integritas data SPS.

---

Pemelihara: Mas Mail Digital
Proyek: SPS MASTER TEMPLATE — Al-Huda
Dokumentasi: Pedoman teknis resmi SPS
