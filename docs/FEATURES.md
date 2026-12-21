FEATURES — SPS MASTER TEMPLATE

Produk: Sistem Pembayaran Santri (SPS)
Pengembang: Mas Mail Digital
Institusi saat ini: Al-Huda
Status dokumen: Katalog fitur dan hak akses

---

1. Tujuan

Dokumen ini menjadi daftar acuan fitur SPS untuk seluruh AI dan pengembang.

Dokumen ini menjelaskan:

- Modul dan fungsi aplikasi.
- Hak akses setiap role.
- Hubungan antarfitur.
- Perilaku yang diharapkan.
- Hal yang harus diuji sebelum fitur dinyatakan selesai.

Keberadaan suatu fitur dalam dokumen ini tidak otomatis membuktikan bahwa fitur sudah berjalan. Status implementasi harus dicatat di "PROJECT_STATUS.md" dan "AUDIT_CHECKLIST.md".

2. Role pengguna

SPS memiliki tiga role utama:

1. Admin: mengelola data dan konfigurasi operasional.
2. Pimpinan: memantau informasi, transaksi, dan laporan.
3. Petugas: melayani pencatatan pembayaran.

Hak akses aktual wajib mengikuti validasi backend dan kebijakan RLS Supabase, bukan hanya penyembunyian menu di frontend.

3. Dashboard

Admin

- Melihat ringkasan operasional.
- Memantau jumlah santri.
- Memantau informasi tagihan dan pembayaran.
- Mengakses menu pengelolaan.

Pimpinan

- Melihat ringkasan kondisi keuangan.
- Memantau transaksi.
- Melihat laporan sesuai kewenangan.

Petugas

- Melihat informasi yang diperlukan untuk pelayanan pembayaran.
- Mengakses proses pencatatan pembayaran.

Status implementasi: perlu diverifikasi berdasarkan aplikasi aktif.

4. Data Santri

Fungsi yang diharapkan:

- Menampilkan daftar santri.
- Mencari santri.
- Melihat detail santri.
- Menambah data santri.
- Mengubah data santri.
- Mengelola status santri.
- Melihat informasi pembayaran dan keringanan terkait santri.

Ketentuan:

- Data santri tidak boleh dihapus hanya karena santri tidak aktif, lulus, atau keluar.
- Perubahan status harus mempertahankan riwayat transaksi dan tagihan.
- Tanggal mulai santri menjadi dasar perhitungan prorata jika aturan pembayaran mensyaratkannya.

5. Data Petugas

Fungsi Admin:

- Menambah akun petugas.
- Mengelola informasi akun.
- Mengaktifkan atau menonaktifkan akun sesuai prosedur.
- Mengatur akses sesuai role yang diizinkan.

Ketentuan:

- Pengelolaan akun harus menggunakan mekanisme autentikasi yang aman.
- Penonaktifan akun tidak boleh menghapus riwayat transaksi.
- Pimpinan dan Petugas tidak boleh mengakses fungsi administrasi yang tidak menjadi kewenangannya.

6. Jenis Pembayaran

Fungsi Admin:

- Menambah jenis pembayaran.
- Mengubah informasi jenis pembayaran.
- Mengatur nominal.
- Mengatur jenis atau periode pembayaran sesuai dukungan sistem.
- Mengaktifkan atau menonaktifkan jenis pembayaran.

Ketentuan:

- Perubahan nominal berlaku untuk tagihan baru.
- Tagihan lama mempertahankan snapshot nominal yang sudah tersimpan.
- Perubahan jenis pembayaran tidak boleh mengubah transaksi historis secara otomatis.

7. Daftar Keringanan

Fungsi Admin:

- Membuat aturan keringanan santri.
- Mengatur jenis keringanan.
- Mengatur nominal Rupiah atau persentase sesuai dukungan sistem.
- Mengatur masa berlaku.
- Memilih jenis pembayaran yang mendapat keringanan.
- Mengubah atau menonaktifkan aturan sesuai prosedur.

Fungsi Pimpinan:

- Melihat informasi keringanan.

Informasi keringanan dapat mencakup:

- Nama santri.
- Jenis keringanan.
- Nilai keringanan.
- Jenis pembayaran yang dicakup.
- Alasan.
- Tanggal mulai dan akhir.
- Status aturan.

Ketentuan:

- Cakupan keringanan mengikuti pilihan jenis pembayaran.
- Keringanan tidak boleh melebihi nilai tagihan.
- Prorata mengikuti aturan bisnis SPS.
- Aturan keringanan yang tumpang tindih harus dicegah sesuai validasi sistem.
- Perubahan aturan tidak otomatis mengubah snapshot tagihan lama.

8. Tagihan

Fungsi yang diharapkan:

- Membuat tagihan sesuai jenis pembayaran.
- Menghasilkan tagihan bulanan sesuai konfigurasi.
- Menampilkan daftar tagihan.
- Menampilkan status tagihan.
- Menampilkan sisa kewajiban.
- Menangani tagihan yang memperoleh keringanan.

Ketentuan:

- Tagihan merupakan kewajiban, bukan transaksi penerimaan uang.
- Tidak boleh ada tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.
- Tanggal wajib bayar bulanan dapat diatur Admin.
- Halaman Tagihan menampilkan tunggakan yang sudah jatuh tempo sampai hari ini, bukan kewajiban masa depan.
- Tagihan masa depan tidak boleh dianggap sebagai tunggakan.
- Snapshot tagihan lama harus dipertahankan.

9. Kasir dan Catat Pembayaran

Fungsi Petugas:

- Mencari atau memilih santri.
- Melihat tagihan yang perlu dibayar.
- Memilih tagihan yang akan dibayar.
- Mencatat pembayaran.
- Melihat hasil pencatatan transaksi.

Fungsi Admin:

- Memiliki akses pengelolaan dan pemantauan sesuai kewenangannya.

Ketentuan:

- Pembayaran dapat dilakukan secara penuh maupun sebagian.
- Pembayaran dapat dialokasikan ke beberapa tagihan jika didukung sistem.
- Nominal yang diterima harus tercatat sebagai transaksi.
- Sisa tagihan harus dihitung berdasarkan alokasi pembayaran yang sah.
- Tagihan bebas tidak boleh dianggap sebagai penerimaan uang.
- Sistem harus mencegah pencatatan ganda akibat klik berulang atau proses yang terkirim lebih dari sekali.

10. Transaksi

Informasi transaksi dapat mencakup:

- Identitas santri.
- Nominal pembayaran.
- Tanggal transaksi.
- Petugas pencatat.
- Referensi tagihan.
- Alokasi pembayaran.
- Status transaksi.

Ketentuan:

- Riwayat transaksi harus dapat ditelusuri.
- Koreksi atau pembatalan transaksi harus mempertahankan jejak audit.
- Transaksi yang dibatalkan tidak boleh dihitung sebagai penerimaan sah.
- Perubahan transaksi harus mengikuti izin dan mekanisme backend.

11. Laporan

Laporan dapat mencakup:

- Ringkasan pembayaran.
- Rekap transaksi.
- Rekap tunggakan.
- Rekap tagihan.
- Informasi keringanan.
- Laporan berdasarkan periode.
- Laporan berdasarkan jenis pembayaran.
- Laporan berdasarkan santri.

Ketentuan:

- Laporan harus menggunakan sumber perhitungan yang konsisten.
- Tagihan, pembayaran, dan keringanan harus dibedakan.
- Nilai pembebasan tidak boleh dijumlahkan sebagai pendapatan.
- Angka laporan harus dapat ditelusuri ke data transaksi dan tagihan.

12. Pengaturan aplikasi

Fungsi yang diharapkan:

- Mengatur identitas institusi.
- Mengatur tema aplikasi.
- Mengatur konfigurasi operasional yang diizinkan.
- Mengatur tanggal wajib bayar bulanan sesuai ketentuan institusi.
- Mengelola pengaturan lain sesuai hak Admin.

Perubahan pengaturan harus divalidasi dan tidak boleh merusak data historis.

13. Autentikasi dan profil

Fitur autentikasi yang menjadi bagian SPS:

- Login menggunakan username dan password.
- Pemilihan akses/role sesuai akun.
- Pemulihan username melalui OTP.
- Pemulihan password.
- Pengelolaan profil.
- Penggantian password dengan verifikasi password lama.
- Perubahan email dengan proses konfirmasi yang sesuai.

Aturan username yang telah ditetapkan:

- Username bersifat case-sensitive.
- Contoh: "Ismail" berbeda dari "ismail" dan "ISMAIL".

Implementasi aktual tetap harus diperiksa sebelum perubahan autentikasi dilakukan.

14. Standar fitur lintas modul

Semua modul wajib:

- Mengikuti hak akses pengguna.
- Menggunakan data institusi yang benar.
- Menangani loading, data kosong, dan error.
- Mencegah duplikasi data.
- Mempertahankan riwayat penting.
- Menampilkan notifikasi hasil tindakan.
- Memiliki validasi input.
- Tidak membocorkan informasi sensitif.
- Tetap nyaman digunakan melalui HP.

15. Pengujian fitur

Sebelum fitur dinyatakan selesai, lakukan pengujian yang relevan:

- [ ] Admin dapat menjalankan fungsi yang menjadi kewenangannya.
- [ ] Pimpinan hanya dapat mengakses fungsi yang diizinkan.
- [ ] Petugas hanya dapat menjalankan fungsi pelayanan yang diizinkan.
- [ ] Validasi input bekerja.
- [ ] Data tersimpan dengan benar.
- [ ] Data yang ditampilkan sesuai database.
- [ ] Tidak ada duplikasi.
- [ ] Riwayat data tetap terjaga.
- [ ] Tampilan HP berfungsi.
- [ ] Tidak merusak modul lain.

16. Aturan AI

AI wajib:

1. Memeriksa implementasi sebelum menyatakan fitur tersedia.
2. Tidak menganggap nama menu sebagai bukti bahwa fungsi berjalan.
3. Tidak mengubah hak akses tanpa persetujuan.
4. Tidak membuat fitur yang bertentangan dengan "BUSINESS_RULES.md".
5. Memeriksa hubungan fitur dengan database dan RLS.
6. Memperbarui status implementasi hanya berdasarkan bukti.
7. Mencatat fitur yang belum tersedia atau belum diverifikasi.

---

Dokumen ini merupakan katalog fitur SPS. Aturan bisnis tetap mengacu pada "BUSINESS_RULES.md", sedangkan alur tagihan dan pembayaran mengacu pada "BILLING_PAYMENT_FLOW.md".
