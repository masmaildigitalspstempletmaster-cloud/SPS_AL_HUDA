SECURITY — SPS MASTER TEMPLATE

Produk: Sistem Pembayaran Santri (SPS)
Pengembang: Mas Mail Digital
Database: Supabase
Institusi saat ini: Al-Huda

---

1. Tujuan

Dokumen ini menjadi standar keamanan SPS bagi seluruh AI dan pengembang.

Keamanan harus dipertahankan dalam setiap pengembangan fitur. Perbaikan bug tidak boleh dilakukan dengan mengorbankan keamanan autentikasi, otorisasi, database, atau data pengguna.

2. Prinsip keamanan

1. Keamanan menjadi prioritas utama.
2. Akses pengguna harus mengikuti role dan izin.
3. Database harus dilindungi RLS.
4. Validasi penting dilakukan di backend.
5. Kredensial rahasia tidak boleh masuk ke frontend.
6. Data transaksi dan audit harus terlindungi.
7. Perubahan keamanan harus memiliki alasan dan bukti pengujian.
8. Tidak boleh menonaktifkan perlindungan hanya agar fitur terlihat berjalan.

3. Autentikasi

SPS menggunakan Supabase Auth dengan mekanisme login SPS.

Fitur autentikasi yang telah diterapkan berdasarkan riwayat pengembangan:

- Login menggunakan username dan password.
- Username bersifat case-sensitive.
- Pemulihan username menggunakan OTP.
- Pemulihan password menggunakan mekanisme recovery.
- Penggantian password memerlukan password lama.
- Perubahan email memerlukan proses konfirmasi.
- Pengelolaan profil melalui mekanisme backend.

Aturan username:

- "Ismail" diterima jika username yang terdaftar adalah "Ismail".
- "ismail" dan "ISMAIL" tidak boleh dianggap sama.

Jangan mengubah aturan ini tanpa persetujuan pemilik proyek.

4. Role dan otorisasi

Role utama:

- Admin.
- Pimpinan.
- Petugas.

Aturan:

- Admin mengelola data dan konfigurasi sesuai kewenangannya.
- Pimpinan melakukan pemantauan sesuai kewenangannya.
- Petugas menjalankan pelayanan pencatatan pembayaran sesuai kewenangannya.

Keamanan tidak boleh hanya bergantung pada tampilan menu.

Setiap operasi sensitif harus diperiksa pada backend atau database.

5. Row Level Security

RLS harus melindungi tabel yang berisi data SPS.

Sebelum mengubah policy:

1. Periksa policy yang aktif.
2. Periksa role yang menjalankan query.
3. Periksa relasi identitas pengguna dengan institusi.
4. Periksa operasi SELECT, INSERT, UPDATE, dan DELETE.
5. Uji akses yang seharusnya diizinkan.
6. Uji akses yang seharusnya ditolak.

Jangan menonaktifkan RLS sebagai solusi sementara tanpa persetujuan dan analisis risiko.

6. Edge Functions

Edge Functions yang pernah tercatat dalam proyek:

- "login-with-username"
- "admin-create-member"
- "admin-set-member-status"
- "profile-update"
- "sps-usage-metrics"

Konfigurasi dan versi harus diperiksa langsung sebelum perubahan.

Ketentuan:

- Fungsi sensitif harus memvalidasi autentikasi.
- Fungsi harus memeriksa otorisasi.
- Input harus divalidasi.
- Error tidak boleh membocorkan rahasia.
- CORS harus dibatasi sesuai kebutuhan.
- Hak akses service role tidak boleh digunakan sembarangan.

7. Kredensial dan rahasia

Dilarang menyimpan hal berikut di frontend atau repository publik:

- Supabase service role key.
- SMTP password.
- API secret.
- Token pribadi.
- Password pengguna.
- Kredensial database.
- Kunci rahasia lain.

Supabase anon/publishable key yang memang dirancang untuk frontend tetap harus dilindungi oleh RLS dan konfigurasi akses yang benar.

Jika rahasia terlanjur terunggah:

1. Identifikasi rahasia yang terpapar.
2. Cabut atau rotasi rahasia melalui prosedur resmi.
3. Periksa riwayat repository.
4. Periksa kemungkinan penyalahgunaan.
5. Jangan sekadar menghapus teks rahasia dari file terbaru dan menganggap masalah selesai.

8. Perlindungan password

Leaked Password Protection pernah diaktifkan oleh pemilik proyek pada Supabase Free.

Status tersebut perlu diperiksa ulang jika audit keamanan dilakukan.

AI tidak boleh menyatakan fitur ini aktif atau nonaktif tanpa bukti konfigurasi terbaru.

Password harus:

- Tidak disimpan sebagai teks biasa.
- Tidak ditampilkan di log.
- Tidak dikirim melalui pesan atau dokumentasi.
- Tidak dapat dibaca oleh pengguna lain.

9. SMTP dan email

Konfigurasi email SPS menggunakan layanan Brevo berdasarkan implementasi sebelumnya.

Identitas email:

- Domain: "masmaildigital.my.id"
- Subdomain email: "mail"
- Pengirim: "noreply@masmaildigital.my.id"
- Nama pengirim: Mas Mail Digital

Ketentuan:

- Password SMTP harus dirahasiakan.
- Template email harus mempertahankan mekanisme token atau confirmation URL yang sesuai.
- Token OTP dan recovery tidak boleh dicatat pada log publik.
- Pengiriman email harus menggunakan konfigurasi backend yang aman.

Detail konfigurasi dan status aktif wajib diverifikasi sebelum perubahan.

10. Keamanan data dan transaksi

Data yang harus dilindungi:

- Identitas santri.
- Informasi pengguna.
- Data tagihan.
- Data transaksi.
- Informasi keringanan.
- Riwayat audit.

Ketentuan:

- Jangan menghapus riwayat transaksi secara sembarangan.
- Koreksi transaksi harus dapat ditelusuri.
- Perubahan data sensitif harus memiliki otorisasi.
- Jangan menampilkan informasi pribadi yang tidak diperlukan.
- Jangan mengirim data sensitif ke layanan eksternal tanpa izin.

11. Keamanan Storage dan file

Sebelum mengubah Storage:

- Periksa bucket.
- Periksa status public/private.
- Periksa policy.
- Periksa jenis file yang diizinkan.
- Periksa batas ukuran.
- Periksa akses upload, download, dan delete.

Jangan mengubah bucket menjadi public hanya agar file mudah ditampilkan.

12. CORS dan URL

Ketentuan:

- Batasi origin sesuai kebutuhan.
- Validasi redirect URL.
- Hindari wildcard yang tidak diperlukan.
- Jangan mempercayai parameter URL sebagai bukti hak akses.
- Jangan menganggap akses halaman berarti pengguna berhak mengakses datanya.

"FRONTEND_ORIGIN" pernah dikonfigurasi pada implementasi sebelumnya. Nilai aktual harus diperiksa sebelum perubahan.

13. Penonaktifan dan penghapusan akun

Penonaktifan akun harus dibedakan dari penghapusan akun.

Ketentuan:

- Akun nonaktif tidak boleh digunakan untuk login sesuai mekanisme yang diterapkan.
- Riwayat transaksi tetap dipertahankan.
- Email akun yang dinonaktifkan tidak otomatis dianggap tersedia untuk akun baru.
- Penghapusan permanen memerlukan prosedur dan persetujuan khusus.
- Backup dan dampak relasi data harus diperiksa sebelum penghapusan.

14. Audit keamanan

Audit minimal meliputi:

- [ ] Konfigurasi autentikasi.
- [ ] Login username/password.
- [ ] Pemulihan username.
- [ ] Pemulihan password.
- [ ] Penggantian password.
- [ ] Pengelolaan email.
- [ ] Hak akses Admin.
- [ ] Hak akses Pimpinan.
- [ ] Hak akses Petugas.
- [ ] RLS seluruh tabel relevan.
- [ ] Edge Functions.
- [ ] Storage.
- [ ] CORS dan redirect URL.
- [ ] Kredensial repository.
- [ ] Perlindungan password bocor.
- [ ] Audit transaksi.
- [ ] Backup dan pemulihan.

Setiap item harus disertai bukti pemeriksaan.

15. Aturan AI

AI dilarang:

1. Menonaktifkan RLS untuk mengatasi error.
2. Menampilkan atau menyimpan service role key di frontend.
3. Menghapus policy tanpa analisis.
4. Mengubah autentikasi tanpa persetujuan.
5. Mengurangi hak akses agar fitur terlihat berjalan.
6. Menghapus data atau transaksi tanpa persetujuan.
7. Menganggap sistem aman hanya karena login berhasil.
8. Mengklaim audit selesai tanpa bukti.

AI wajib menjelaskan risiko keamanan sebelum menyarankan perubahan yang memengaruhi autentikasi, database, atau akses pengguna.

---

Dokumen ini menjadi standar keamanan SPS. Jika ada konflik antara kemudahan penggunaan dan keamanan, keamanan harus dipertahankan.
