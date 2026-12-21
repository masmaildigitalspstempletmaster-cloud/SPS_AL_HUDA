DEPLOYMENT — SPS MASTER TEMPLATE

Produk: SPS MASTER TEMPLATE
Pengembang: Mas Mail Digital
Repository saat ini: "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA"
Branch deployment: "main"

---

1. Tujuan

Dokumen ini menjadi pedoman publikasi, pembaruan, pemeriksaan, dan pemulihan aplikasi SPS.

Setiap perubahan harus dapat ditelusuri dan tidak boleh menyebabkan aplikasi yang sudah berjalan menjadi rusak.

2. Infrastruktur deployment

Komponen deployment SPS:

Komponen| Layanan
Repository frontend| GitHub
Hosting frontend| GitHub Pages
Database| Supabase
Authentication| Supabase Auth
Backend functions| Supabase Edge Functions
Database engine| PostgreSQL

3. Repository aktif

Repository saat ini:

"https://github.com/masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA"

Branch utama:

"main"

URL aplikasi:

"https://masmaildigitalspstempletmaster-cloud.github.io/SPS_AL_HUDA/"

Konfigurasi GitHub Pages yang digunakan adalah publikasi dari branch "main" dengan folder root ("/").

Jika konfigurasi berubah, dokumentasi ini harus diperbarui berdasarkan pemeriksaan aktual.

4. Lingkungan Supabase

Proyek Supabase saat ini:

- Nama: "DATABASE_AL_HUDA"
- Project ID: "ctnoeyzthhemozomwimd"

Informasi sensitif seperti password, service role key, SMTP secret, dan token tidak boleh dicantumkan dalam dokumentasi.

5. Alur pembaruan aplikasi

Alur pembaruan yang digunakan:

1. AI memeriksa kode dan dokumentasi.
2. AI mengidentifikasi file yang perlu diperbaiki.
3. AI memberikan kode lengkap atau SQL yang diperlukan.
4. Pemilik proyek melakukan perubahan melalui GitHub atau Supabase.
5. Pemilik proyek menyimpan perubahan.
6. GitHub Pages mempublikasikan perubahan sesuai konfigurasi.
7. Pemilik proyek membuka aplikasi dan menguji hasilnya.
8. AI membantu mengevaluasi hasil pengujian.
9. Status dokumentasi diperbarui berdasarkan bukti.

AI tidak boleh menganggap deployment berhasil hanya karena pemilik sudah menyimpan kode.

6. Standar perubahan GitHub

Setiap perubahan harus:

- Memiliki tujuan jelas.
- Tidak mengubah file yang tidak berkaitan.
- Mempertahankan riwayat perubahan.
- Menghindari penghapusan file tanpa alasan.
- Menghindari konflik dengan pekerjaan lain.
- Dapat ditelusuri melalui commit.

Untuk pekerjaan SPS saat ini, pemilik proyek menggunakan alur sederhana melalui branch "main".

AI tidak boleh memaksakan workflow branch dan Pull Request yang rumit tanpa persetujuan pemilik proyek.

Jika suatu perubahan berisiko besar, AI boleh menyarankan branch terpisah, tetapi harus menjelaskan manfaat dan langkahnya secara sederhana.

7. Standar pembaruan database

Pembaruan database harus dipisahkan dari pembaruan frontend.

Sebelum menjalankan SQL:

1. Periksa skema aktual.
2. Periksa ketergantungan objek.
3. Periksa data lama.
4. Periksa risiko perubahan.
5. Siapkan SQL lengkap.
6. Siapkan query verifikasi.

Pemilik proyek menjalankan SQL melalui Supabase SQL Editor.

Jangan menganggap database sudah diperbarui hanya karena file SQL sudah disediakan.

8. Pemeriksaan setelah deployment

Setelah perubahan dipublikasikan, periksa:

- [ ] URL aplikasi dapat dibuka.
- [ ] Halaman login tampil.
- [ ] Login setiap role yang terdampak berjalan.
- [ ] Navigasi berfungsi.
- [ ] Data dapat dimuat.
- [ ] Tidak ada error JavaScript yang mengganggu.
- [ ] Query Supabase berhasil.
- [ ] Hak akses tetap benar.
- [ ] Fitur yang diubah berfungsi.
- [ ] Fitur lama yang berkaitan tetap berfungsi.
- [ ] Tampilan HP tetap baik.

Pemeriksaan harus disesuaikan dengan jenis perubahan.

9. Penanganan deployment gagal

Jika aplikasi bermasalah setelah pembaruan:

1. Identifikasi perubahan terakhir.
2. Periksa file yang berubah.
3. Periksa error yang muncul.
4. Tentukan apakah masalah berasal dari frontend, database, autentikasi, atau deployment.
5. Pulihkan versi sebelumnya jika diperlukan.
6. Uji ulang fitur yang terdampak.
7. Catat penyebab dan solusi.

Jangan melakukan banyak perubahan sekaligus tanpa mengetahui penyebab masalah.

10. Strategi pemulihan

Jika perubahan menyebabkan regresi:

- Gunakan riwayat commit GitHub.
- Identifikasi versi terakhir yang diketahui berfungsi.
- Periksa migrasi database yang sudah dijalankan.
- Jangan melakukan rollback database secara sembarangan.
- Pastikan pemulihan tidak menghilangkan transaksi atau data baru.
- Lakukan verifikasi setelah pemulihan.

Rollback frontend tidak otomatis mengembalikan kondisi database.

11. Pengembangan untuk institusi baru

Target pengembangan SPS MASTER TEMPLATE adalah setiap institusi memiliki lingkungan sendiri.

Proses umum:

1. Siapkan repository khusus institusi.
2. Siapkan Supabase project khusus institusi.
3. Konfigurasikan frontend.
4. Terapkan skema dan migrasi yang diperlukan.
5. Konfigurasikan autentikasi dan keamanan.
6. Buat akun Admin awal melalui prosedur resmi.
7. Uji fitur dan hak akses.
8. Publikasikan aplikasi.
9. Serahkan akses dan dokumentasi kepada institusi.

Setiap tahap harus diverifikasi sebelum aplikasi diserahkan.

12. Larangan AI

AI dilarang:

- Mengubah repository tanpa persetujuan.
- Menghapus commit atau riwayat perubahan.
- Mengubah konfigurasi deployment tanpa persetujuan.
- Menjalankan migrasi tanpa persetujuan.
- Menganggap aplikasi sudah live tanpa pemeriksaan.
- Menyatakan deployment berhasil tanpa pengujian.
- Membocorkan rahasia konfigurasi.

13. Status deployment

Informasi repository, branch, URL, dan proyek Supabase di atas berasal dari konfigurasi yang telah digunakan sebelumnya.

Status deployment aktual tetap harus diperiksa jika dilakukan audit atau terjadi perubahan infrastruktur.

---

Dokumen ini menjadi pedoman deployment SPS. Pemilik proyek tetap memegang kendali atas seluruh perubahan dan publikasi aplikasi.
