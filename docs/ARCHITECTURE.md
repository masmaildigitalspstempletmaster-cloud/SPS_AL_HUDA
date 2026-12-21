ARCHITECTURE — SPS MASTER TEMPLATE

Produk: Sistem Pembayaran Santri (SPS)
Pengembang: Mas Mail Digital
Institusi saat ini: Al-Huda
Repository: "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA"
Branch utama: "main"

---

1. Tujuan

Dokumen ini menjelaskan arsitektur teknis SPS sebagai acuan seluruh AI dan pengembang.

Setiap perubahan teknis wajib mempertahankan keamanan, kestabilan, dan kompatibilitas sistem yang sudah berjalan.

2. Gambaran arsitektur

SPS menggunakan arsitektur web application dengan komponen utama:

1. Frontend: HTML, CSS, dan JavaScript.
2. Backend dan database: Supabase.
3. Database engine: PostgreSQL.
4. Authentication: Supabase Auth dengan mekanisme login SPS.
5. Backend functions: Supabase Edge Functions.
6. Hosting frontend: GitHub Pages.
7. Version control: GitHub repository.

Gambaran alur:

Pengguna
   |
   v
GitHub Pages
   |
   v
Frontend HTML / CSS / JavaScript
   |
   v
Supabase Client
   |
   +----------------------+
   |                      |
   v                      v
Supabase Auth          Supabase Database
                          |
                          v
                     PostgreSQL
                          |
                          v
                    RLS Policies

Frontend
   |
   v
Supabase Edge Functions
   |
   v
Validasi dan proses backend

Diagram ini merupakan gambaran konseptual. Hubungan aktual setiap modul harus diperiksa pada implementasi.

3. Frontend

Frontend SPS menggunakan:

- HTML untuk struktur halaman.
- CSS untuk desain dan responsivitas.
- JavaScript untuk interaksi dan proses aplikasi.
- Supabase JavaScript Client untuk komunikasi dengan Supabase.

Tidak boleh memperkenalkan framework besar atau mengganti arsitektur frontend tanpa persetujuan pemilik proyek.

Struktur frontend

Lokasi yang diketahui dalam proyek:

assets/
├── css/
│   ├── ...
└── js/
    ├── app.js
    ├── students-integration.js
    ├── student-concessions-integration.js
    └── supabase-config.js

Daftar tersebut hanya contoh file yang diketahui, bukan daftar lengkap.

AI wajib membaca struktur repository aktual sebelum menambahkan, memindahkan, atau menghapus file.

Aturan frontend

- Hindari duplikasi fungsi.
- Hindari event listener ganda.
- Jangan mengubah fungsi global tanpa memeriksa pemanggilnya.
- Perhatikan urutan pemuatan JavaScript.
- Perhatikan dependensi antarfile.
- Gunakan pola penamaan dan struktur yang sudah digunakan proyek.
- Pertahankan kompatibilitas modul lama.

4. Supabase

Supabase digunakan untuk:

- Database PostgreSQL.
- Authentication.
- Row Level Security.
- Edge Functions.
- Storage.
- Operasi backend lainnya yang telah diterapkan.

Project saat ini:

Nama: DATABASE_AL_HUDA
Project ID: ctnoeyzthhemozomwimd

Informasi ini adalah identitas proyek, bukan kredensial rahasia.

AI tidak boleh mengubah konfigurasi proyek tanpa persetujuan.

5. Database

PostgreSQL menjadi sumber utama data aplikasi.

Ketentuan:

- Relasi antar tabel harus dipertahankan.
- Foreign key harus diperhatikan.
- Constraint dan unique index tidak boleh dihapus sembarangan.
- RLS harus tetap aktif sesuai kebijakan.
- Perubahan skema harus memperhatikan data lama.
- Migrasi harus dapat ditelusuri.
- Data transaksi dan audit tidak boleh hilang akibat perubahan fitur.

Struktur tabel aktual mengacu pada hasil pemeriksaan Supabase, bukan perkiraan AI.

6. Authentication dan otorisasi

Autentikasi menggunakan Supabase Auth dengan mekanisme login SPS.

Otorisasi harus mempertimbangkan:

- Identitas pengguna.
- Role pengguna.
- Institusi pengguna.
- Status akun.
- Hak akses terhadap operasi tertentu.

Penyembunyian menu di frontend bukan mekanisme keamanan yang cukup.

Akses data wajib tetap dilindungi melalui RLS dan validasi backend yang sesuai.

7. Edge Functions

Edge Functions digunakan untuk proses backend yang membutuhkan validasi atau hak akses khusus.

Fungsi yang pernah tercatat dalam proyek:

- "login-with-username"
- "admin-create-member"
- "admin-set-member-status"
- "profile-update"
- "sps-usage-metrics"

Daftar, versi, konfigurasi, dan status aktif harus diverifikasi langsung pada Supabase sebelum perubahan.

Jangan menganggap daftar di atas sebagai bukti bahwa semua fungsi masih aktif atau berada pada versi yang sama.

8. Multi-institusi

Arah pengembangan SPS MASTER TEMPLATE adalah pemisahan lingkungan setiap institusi.

Target arsitektur:

Mas Mail Digital
       |
       +-----------------------+
       |                       |
       v                       v
Repository Institusi A    Repository Institusi B
       |                       |
       v                       v
Supabase Institusi A      Supabase Institusi B
       |                       |
       v                       v
Data Institusi A          Data Institusi B

Setiap institusi memiliki:

- Repository frontend sendiri.
- Supabase project sendiri.
- Database sendiri.
- Akun Admin awal yang dibuat melalui prosedur onboarding.

Pemisahan ini menjadi lapisan isolasi utama antar-institusi.

Jangan menganggap arsitektur multi-institusi sudah selesai hanya karena template mendukung konfigurasi berbeda. Proses onboarding dan pengujian isolasi tetap harus diverifikasi.

9. Deployment

Frontend dipublikasikan melalui GitHub Pages.

Repository saat ini:

"https://github.com/masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA"

URL aplikasi:

"https://masmaildigitalspstempletmaster-cloud.github.io/SPS_AL_HUDA/"

Branch deployment yang digunakan adalah "main" dengan sumber publikasi root repository sesuai konfigurasi GitHub Pages yang telah ditetapkan.

Status deployment aktif harus diperiksa jika ada perubahan konfigurasi atau gangguan aplikasi.

10. Alur pengembangan

Alur pengembangan yang disesuaikan dengan cara kerja pemilik proyek:

1. AI memeriksa kode dan dokumentasi secara read-only.
2. AI menjelaskan masalah dan penyebab berdasarkan bukti.
3. AI menyiapkan kode atau SQL lengkap untuk ditempel.
4. Pemilik proyek melakukan perubahan melalui GitHub atau Supabase.
5. Pemilik proyek menguji hasilnya.
6. AI membantu mengevaluasi hasil pengujian.
7. Dokumentasi dan checklist diperbarui setelah hasil terverifikasi.

AI tidak boleh melakukan perubahan langsung ke repository atau database tanpa persetujuan eksplisit.

11. Standar perubahan arsitektur

Perubahan berikut membutuhkan persetujuan pemilik:

- Penggantian framework frontend.
- Perubahan struktur autentikasi.
- Perubahan model database utama.
- Perubahan pola isolasi institusi.
- Perubahan mekanisme deployment.
- Penghapusan modul atau dependensi penting.
- Perubahan besar pada struktur repository.

Perubahan kecil yang tidak mengubah arsitektur tetap wajib melalui pemeriksaan dampak.

12. Prinsip pemulihan dan kompatibilitas

Sebelum perubahan berisiko:

- Periksa kondisi kode saat ini.
- Pastikan tersedia salinan atau riwayat perubahan.
- Identifikasi dependensi.
- Catat file dan fungsi yang terdampak.
- Siapkan cara memeriksa hasil.
- Jangan menghapus data historis.

Jika terjadi regresi, prioritaskan pemulihan fungsi yang rusak tanpa memperluas perubahan ke modul yang tidak berkaitan.

13. Hal yang belum boleh diasumsikan

AI tidak boleh menganggap hal berikut sudah terverifikasi tanpa pemeriksaan:

- Semua tabel database sudah sesuai dokumentasi.
- Semua RLS sudah benar.
- Semua Edge Functions aktif dan mutakhir.
- Semua fitur frontend sudah berfungsi.
- Semua proses deployment berjalan otomatis.
- Backup dan restore sudah berhasil diuji.
- Isolasi antar-institusi sudah lolos pengujian menyeluruh.

Status setiap hal tersebut harus dicatat pada "PROJECT_STATUS.md" dan "AUDIT_CHECKLIST.md".

---

Dokumen ini menjadi acuan arsitektur SPS. Perubahan arsitektur besar harus mendapat persetujuan pemilik proyek.
