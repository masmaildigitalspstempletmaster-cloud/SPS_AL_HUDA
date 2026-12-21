PANDUAN PENGGUNA SPS

Sistem Pembayaran Santri — Al-Huda

Pengembang: Mas Mail Digital

---

1. Pengenalan SPS

SPS (Sistem Pembayaran Santri) merupakan aplikasi pengelolaan administrasi pembayaran santri yang membantu lembaga dalam mengelola:

- Data santri.
- Jenis pembayaran.
- Tagihan santri.
- Keringanan pembayaran.
- Pencatatan transaksi.
- Riwayat pembayaran.
- Pemasukan dan pengeluaran.
- Dashboard dan laporan.

Aplikasi menyediakan tiga jenis akses utama:

1. Admin.
2. Pimpinan.
3. Petugas.

Setiap pengguna hanya dapat mengakses fitur sesuai kewenangannya.

2. Cara Login

Login menggunakan username dan password, bukan email.

Langkah login:

1. Buka halaman aplikasi SPS.
2. Masukkan username.
3. Masukkan password.
4. Pilih jenis akses sesuai akun.
5. Tekan tombol Login.

Ketentuan username

Username bersifat case-sensitive.

Contoh:

- "Ismail" adalah username yang berbeda dari "ismail".
- "ismail" berbeda dari "ISMAIL".

Masukkan username sesuai penulisan yang diberikan Admin.

Lupa username

Jika lupa username, gunakan fitur lupa username yang tersedia pada halaman login dan ikuti proses verifikasi OTP melalui email terdaftar.

Lupa password

Gunakan fitur lupa password pada halaman login.

Ikuti petunjuk pemulihan yang dikirim ke email terdaftar.

Jangan membagikan kode OTP atau tautan pemulihan kepada orang lain.

3. Hak Akses Pengguna

Admin

Admin memiliki kewenangan pengelolaan utama, meliputi:

- Mengelola data santri.
- Mengelola petugas dan akun pengguna.
- Mengelola jenis pembayaran.
- Mengelola tagihan.
- Mengatur keringanan.
- Mengelola pengaturan aplikasi.
- Memantau transaksi.
- Melihat laporan sesuai kewenangannya.

Pimpinan

Pimpinan memiliki akses pemantauan sesuai kewenangannya, antara lain:

- Melihat dashboard.
- Memantau data pembayaran.
- Melihat daftar keringanan.
- Melihat transaksi.
- Melihat laporan.

Petugas

Petugas bertugas melakukan pencatatan pembayaran sesuai kewenangannya.

Akses Petugas tidak boleh digunakan untuk mengelola konfigurasi utama aplikasi atau mengubah data yang hanya menjadi kewenangan Admin.

4. Pengelolaan Data Santri

Data santri merupakan data utama dalam SPS.

Informasi santri dapat mencakup:

- Identitas santri.
- Nomor identitas.
- Informasi kelas atau kelompok.
- Status keaktifan.
- Riwayat tagihan.
- Riwayat pembayaran.
- Informasi keringanan.

Ketentuan data santri

Santri yang lulus, keluar, atau tidak aktif tidak boleh langsung dihapus hanya karena statusnya berubah.

Riwayat tagihan dan pembayaran harus tetap dapat ditelusuri.

5. Pengelolaan Jenis Pembayaran

Jenis pembayaran merupakan dasar pembentukan kewajiban pembayaran santri.

Admin bertanggung jawab mengelola:

- Nama pembayaran.
- Nominal pembayaran.
- Jenis atau kategori pembayaran.
- Periode pembayaran.
- Ketentuan jatuh tempo sesuai konfigurasi sistem.

Perubahan nominal jenis pembayaran berlaku untuk tagihan baru.

Tagihan lama harus mempertahankan snapshot nominal saat tagihan tersebut dibuat.

6. Pengelolaan Tagihan

Tagihan merupakan kewajiban pembayaran santri kepada lembaga.

Halaman Tagihan digunakan untuk memantau kewajiban yang sudah jatuh tempo sampai hari ini.

Ketentuan:

- Tagihan masa depan tidak ditampilkan sebagai tunggakan.
- Tanggal wajib bayar bulanan ditentukan Admin.
- Tagihan tidak boleh dibuat ganda untuk santri, jenis pembayaran, dan periode yang sama.
- Tagihan lama mempertahankan nominal snapshot-nya.

Status tagihan dapat mencerminkan:

- Belum dibayar.
- Dibayar sebagian.
- Lunas.
- Dibebaskan sesuai ketentuan keringanan.

7. Pengelolaan Keringanan

Keringanan digunakan untuk mengurangi kewajiban pembayaran santri sesuai keputusan lembaga.

Jenis keringanan yang didukung sistem dapat mencakup:

- Pengurangan nominal rupiah.
- Pengurangan persentase.
- Beasiswa.
- Pembebasan penuh.

Ketersediaan jenis mengikuti implementasi aplikasi.

Aturan keringanan

1. Keringanan hanya berlaku pada jenis pembayaran yang dipilih.
2. Prorata tanggal mulai santri diterapkan sesuai aturan sistem.
3. Perhitungan prorata menggunakan hari kalender secara inklusif.
4. Nilai keringanan tidak boleh melebihi nominal tagihan.
5. Aturan keringanan yang bertumpang tindih harus dicegah.
6. Perubahan keringanan tidak otomatis mengubah snapshot tagihan lama.
7. Pembebasan penuh bukan pendapatan pembayaran.

Admin bertanggung jawab mengatur keringanan sesuai kebijakan lembaga.

Pimpinan dapat melihat informasi keringanan sesuai kewenangannya.

8. Pencatatan Pembayaran

Pembayaran merupakan uang yang benar-benar diterima oleh lembaga.

Petugas melakukan pencatatan pembayaran melalui fitur yang tersedia.

Alur umum:

1. Cari dan pilih santri.
2. Periksa kewajiban tagihan santri.
3. Pilih tagihan yang akan dibayar.
4. Masukkan nominal pembayaran sesuai uang yang diterima.
5. Periksa rincian transaksi.
6. Simpan transaksi.
7. Pastikan hasil pencatatan berhasil.

Sistem mendukung pembayaran sebagian dan alokasi pembayaran ke beberapa tagihan sesuai fitur yang tersedia.

Ketentuan penting

- Jangan mencatat pembayaran yang belum benar-benar diterima.
- Pastikan nominal sesuai uang yang diterima.
- Periksa kembali nama santri dan tagihan.
- Jangan mencatat transaksi yang sama berulang kali.
- Koreksi atau pembatalan transaksi harus mengikuti prosedur yang tersedia agar riwayat audit tetap terjaga.

9. Dashboard dan Laporan

Dashboard digunakan untuk memantau kondisi administrasi pembayaran.

Informasi dapat mencakup:

- Ringkasan tagihan.
- Pembayaran yang diterima.
- Tunggakan.
- Statistik pembayaran.
- Informasi keuangan lainnya.

Laporan digunakan untuk membantu Admin dan Pimpinan mengevaluasi administrasi pembayaran.

Pembebasan tagihan tidak boleh dihitung sebagai pendapatan pembayaran.

10. Keamanan Akun

Setiap pengguna wajib menjaga keamanan akun.

Ketentuan:

- Jangan membagikan username dan password.
- Jangan membagikan OTP.
- Gunakan password yang kuat.
- Logout setelah selesai menggunakan perangkat bersama.
- Segera laporkan aktivitas mencurigakan kepada Admin.

Perubahan password dilakukan melalui fitur pengaturan akun yang tersedia.

Proses perubahan password membutuhkan verifikasi password lama sesuai implementasi autentikasi.

11. Penggunaan Melalui Perangkat Mobile

SPS dirancang agar dapat digunakan melalui perangkat mobile.

Pengguna disarankan:

- Menggunakan browser yang diperbarui.
- Memastikan koneksi internet stabil.
- Tidak menutup halaman ketika transaksi sedang diproses.
- Memeriksa hasil transaksi sebelum meninggalkan halaman.

Jika halaman mengalami masalah, muat ulang aplikasi dan periksa apakah transaksi sebelumnya sudah tersimpan sebelum mencoba kembali.

12. Penanganan Masalah

Jika mengalami masalah:

1. Catat halaman dan fitur yang bermasalah.
2. Catat pesan error yang muncul.
3. Jangan mengulangi transaksi sebelum memastikan status transaksi sebelumnya.
4. Hubungi Admin atau pengelola aplikasi.
5. Jangan mencoba mengubah data database sendiri.

Masalah teknis harus diperiksa tanpa mengorbankan data dan riwayat keuangan.

13. Penutup

SPS membantu lembaga mengelola administrasi pembayaran santri secara lebih terstruktur.

Penggunaan aplikasi harus mengikuti aturan lembaga, hak akses pengguna, dan ketentuan bisnis SPS.

SPS — Sistem Pembayaran Santri

Dikembangkan oleh Mas Mail Digital.
