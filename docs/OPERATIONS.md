OPERATIONS — SPS MASTER TEMPLATE

Produk: Sistem Pembayaran Santri (SPS)
Pengembang: Mas Mail Digital
Institusi saat ini: Al-Huda

---

1. Tujuan

Dokumen ini menjadi panduan operasional SPS untuk Admin, Pimpinan, Petugas, dan AI yang membantu pengembangan maupun pemeliharaan aplikasi.

Tujuannya adalah memastikan penggunaan sistem berjalan konsisten, aman, dan sesuai aturan bisnis.

2. Pengguna dan tanggung jawab

Admin

Bertanggung jawab atas:

- Pengelolaan data santri.
- Pengelolaan akun petugas.
- Pengelolaan jenis pembayaran.
- Pengelolaan keringanan.
- Pengaturan aplikasi.
- Pemantauan tagihan dan transaksi.
- Pemeriksaan laporan operasional.

Pimpinan

Bertanggung jawab atas:

- Pemantauan kondisi operasional.
- Pemantauan tagihan dan pembayaran.
- Pemeriksaan keringanan.
- Pemeriksaan transaksi.
- Evaluasi laporan.

Petugas

Bertanggung jawab atas:

- Pelayanan pembayaran.
- Memilih santri yang melakukan pembayaran.
- Memeriksa tagihan yang harus dibayar.
- Mencatat pembayaran.
- Memastikan transaksi berhasil dicatat.

3. Prosedur pengelolaan santri

Prosedur umum:

1. Admin membuka menu Data Santri.
2. Admin mencari santri untuk memastikan tidak ada data ganda.
3. Admin menambahkan atau memperbarui informasi santri.
4. Admin memeriksa kembali informasi yang dimasukkan.
5. Data disimpan melalui aplikasi.
6. Admin memastikan data tampil dengan benar.

Ketentuan:

- Jangan membuat data santri ganda.
- Perubahan identitas harus diperiksa.
- Santri tidak aktif, lulus, atau keluar tidak otomatis dihapus.
- Riwayat pembayaran harus tetap terjaga.

4. Prosedur pengelolaan jenis pembayaran

1. Admin membuka menu Jenis Pembayaran.
2. Admin membuat atau memilih jenis pembayaran.
3. Admin menentukan nominal dan aturan periodenya.
4. Admin memeriksa konfigurasi.
5. Admin menyimpan perubahan.
6. Admin memverifikasi hasilnya.

Perubahan nominal berlaku untuk tagihan baru. Tagihan lama harus mempertahankan snapshot nominal sebelumnya.

5. Prosedur pengelolaan keringanan

1. Admin membuka menu Daftar Keringanan.
2. Admin memilih santri.
3. Admin menentukan jenis keringanan.
4. Admin menentukan nilai keringanan.
5. Admin menentukan jenis pembayaran yang dicakup.
6. Admin menentukan masa berlaku.
7. Admin memasukkan alasan jika diperlukan.
8. Admin menyimpan aturan.
9. Admin memeriksa hasil penerapan pada tagihan yang sesuai.

Ketentuan:

- Keringanan hanya berlaku sesuai cakupan yang dipilih.
- Keringanan dapat berupa nominal Rupiah atau persentase sesuai dukungan sistem.
- Prorata mengikuti aturan bisnis SPS.
- Keringanan tidak boleh melebihi nominal tagihan.
- Perubahan aturan tidak otomatis mengubah snapshot tagihan lama.

Pimpinan dapat melihat informasi keringanan sesuai hak aksesnya.

6. Prosedur pengelolaan tagihan

1. Admin memastikan jenis pembayaran sudah benar.
2. Admin memastikan tanggal wajib bayar telah dikonfigurasi.
3. Sistem menghasilkan tagihan sesuai aturan.
4. Admin memeriksa hasil tagihan.
5. Admin memastikan tidak ada tagihan ganda.
6. Admin memeriksa nominal, periode, dan status.

Halaman Tagihan berfokus pada kewajiban yang telah jatuh tempo sampai hari ini.

Tagihan masa depan tidak boleh dianggap sebagai tunggakan.

7. Prosedur pencatatan pembayaran

1. Petugas membuka menu Kasir atau Catat Pembayaran.
2. Petugas mencari dan memilih santri.
3. Petugas memeriksa daftar tagihan yang perlu dibayar.
4. Petugas memilih tagihan yang akan dibayar.
5. Petugas memasukkan nominal pembayaran.
6. Petugas memeriksa kembali nominal dan alokasi.
7. Petugas menyimpan transaksi.
8. Petugas memastikan sistem menampilkan hasil pencatatan.
9. Petugas menyampaikan bukti atau informasi pembayaran sesuai fasilitas aplikasi.

Ketentuan:

- Pembayaran dapat dilakukan penuh maupun sebagian.
- Pembayaran dapat mencakup beberapa tagihan sesuai dukungan sistem.
- Jangan mengulangi penyimpanan jika proses pertama masih berjalan.
- Pastikan transaksi benar-benar berhasil sebelum menyatakan pembayaran selesai.

8. Prosedur pemeriksaan transaksi

Admin dan Pimpinan memeriksa transaksi sesuai kewenangan.

Informasi yang perlu diperhatikan:

- Santri.
- Nominal diterima.
- Tanggal transaksi.
- Petugas pencatat.
- Tagihan terkait.
- Alokasi pembayaran.
- Status transaksi.

Jika ditemukan ketidaksesuaian:

1. Jangan langsung menghapus data.
2. Periksa transaksi sumber.
3. Periksa alokasi pembayaran.
4. Periksa perubahan status tagihan.
5. Ikuti prosedur koreksi yang mempertahankan jejak audit.

9. Prosedur laporan

Laporan harus diperiksa berdasarkan:

- Periode.
- Jenis pembayaran.
- Santri.
- Status tagihan.
- Transaksi yang sah.
- Keringanan yang diterapkan.

Pastikan:

- Pembayaran yang dihitung benar-benar diterima.
- Tagihan belum lunas tidak dianggap sebagai penerimaan.
- Pembebasan tidak dihitung sebagai pendapatan.
- Transaksi batal tidak masuk perhitungan penerimaan sah.

10. Penanganan masalah operasional

A. Data santri tidak muncul

Periksa:

1. Koneksi internet.
2. Status login.
3. Hak akses pengguna.
4. Pesan error pada aplikasi.
5. Query Supabase.
6. RLS dan policy terkait.
7. Perubahan JavaScript terakhir.

Jangan langsung mengubah RLS untuk mengatasi masalah tampilan.

B. Tagihan tidak muncul

Periksa:

1. Data santri.
2. Jenis pembayaran.
3. Periode tagihan.
4. Tanggal wajib bayar.
5. Status tagihan.
6. Proses pembentukan tagihan.
7. Keringanan yang berlaku.

C. Pembayaran gagal

Periksa:

1. Identitas santri.
2. Tagihan yang dipilih.
3. Nominal pembayaran.
4. Status transaksi.
5. Alokasi pembayaran.
6. Respons backend.
7. Kemungkinan transaksi sudah berhasil sebelumnya.

Jangan mengulangi pembayaran sebelum memastikan transaksi sebelumnya tidak tercatat.

D. Aplikasi berhenti loading

Periksa:

1. Apakah proses pengambilan data berjalan.
2. Apakah fungsi pemuatan data tersedia.
3. Apakah query berhasil.
4. Apakah ada error JavaScript.
5. Apakah respons database terlambat.
6. Apakah perubahan terbaru menyebabkan regresi.

Loading tidak boleh dibiarkan tanpa penanganan.

11. Backup dan pemulihan

Backup harus mempertahankan:

- Data santri.
- Data akun dan konfigurasi penting.
- Jenis pembayaran.
- Tagihan.
- Keringanan.
- Transaksi.
- Alokasi pembayaran.
- Riwayat audit.

Prosedur backup dan restore harus mengikuti fasilitas dan konfigurasi Supabase yang tersedia.

Jangan menganggap file ekspor tertentu sudah merupakan backup lengkap sebelum memeriksa cakupannya.

Pemulihan harus diuji tanpa merusak data operasional aktif.

12. Pelaporan insiden

Jika terjadi masalah serius, catat:

- Tanggal dan waktu kejadian.
- Role pengguna yang terdampak.
- Menu atau fitur yang bermasalah.
- Pesan error.
- Perubahan terakhir sebelum masalah.
- Dampak terhadap data.
- Tindakan yang telah dilakukan.
- Hasil pemeriksaan.

Jangan mencantumkan password, token, atau kredensial rahasia dalam laporan insiden.

13. Standar operasional AI

AI yang membantu operasional SPS wajib:

1. Membaca dokumentasi yang relevan.
2. Memahami aturan bisnis sebelum memberi solusi.
3. Tidak mengubah data produksi tanpa persetujuan.
4. Tidak menjalankan SQL mutasi tanpa persetujuan.
5. Tidak menghapus transaksi untuk memperbaiki tampilan.
6. Memisahkan masalah frontend, database, dan autentikasi.
7. Memberikan langkah yang bisa dilakukan melalui HP.
8. Memberikan instruksi dengan lokasi file yang spesifik jika diperlukan perubahan kode.
9. Memastikan hasil berdasarkan pengujian, bukan asumsi.
10. Memperbarui catatan pekerjaan setelah penyelesaian.

---

Dokumen ini menjadi panduan operasional SPS. Seluruh prosedur harus mengikuti BUSINESS_RULES.md, BILLING_PAYMENT_FLOW.md, dan SECURITY.md.
