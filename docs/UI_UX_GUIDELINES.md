UI/UX GUIDELINES — SPS MASTER TEMPLATE

Produk: Sistem Pembayaran Santri (SPS)
Pengembang: Mas Mail Digital
Klien saat ini: Al-Huda
Status: Pedoman standar UI/UX

---

1. Tujuan

Dokumen ini menjadi pedoman seluruh AI dan pengembang dalam menjaga konsistensi tampilan, pengalaman pengguna, dan interaksi aplikasi SPS.

Setiap pengembangan UI wajib:

- Mempertahankan identitas visual SPS.
- Mudah digunakan oleh Admin, Pimpinan, dan Petugas.
- Nyaman digunakan melalui HP maupun desktop.
- Tidak merusak fitur yang sudah berjalan.
- Mengutamakan kejelasan informasi dan efisiensi pekerjaan.

2. Prinsip desain utama

1. Premium dan profesional: tampilan bersih, modern, rapi, dan tidak berlebihan.
2. Mudah dipahami: pengguna tidak perlu menebak fungsi tombol atau menu.
3. Efisien: kurangi langkah yang tidak diperlukan dan hindari scrolling berlebihan.
4. Konsisten: komponen, warna, ikon, jarak, dan pola interaksi harus seragam.
5. Responsif: seluruh halaman harus nyaman digunakan di layar HP.
6. Aman: tindakan penting harus memiliki konfirmasi dan informasi hasil yang jelas.

3. Identitas visual

- Nama aplikasi: SPS.
- Pengembang: Mas Mail Digital.
- Identitas lembaga dapat menyesuaikan institusi pengguna.
- Warna utama aplikasi harus mengikuti pengaturan tema yang tersedia di Admin Settings.
- Jangan membuat warna baru yang bertentangan dengan tema aktif.
- Gunakan warna status secara konsisten:
  - Hijau: berhasil, lunas, aktif.
  - Kuning/oranye: perhatian, sebagian, menunggu.
  - Merah: gagal, tidak aktif, atau tindakan berisiko.
  - Abu-abu: informasi netral.

Warna status tidak boleh menjadi satu-satunya penanda. Sertakan teks atau ikon agar mudah dipahami.

4. Struktur halaman

Setiap halaman harus memiliki:

- Judul halaman yang jelas.
- Keterangan singkat jika diperlukan.
- Area tindakan utama yang mudah ditemukan.
- Area pencarian atau filter jika relevan.
- Konten utama yang tersusun rapi.
- Tampilan kondisi kosong, memuat, berhasil, dan gagal.

Hindari menampilkan terlalu banyak informasi sekaligus tanpa pengelompokan.

5. Navigasi dan hak akses

Menu yang ditampilkan harus mengikuti hak akses pengguna.

Admin

Dapat mengakses fitur pengelolaan sesuai kewenangannya, termasuk:

- Dashboard.
- Data Santri.
- Data Petugas.
- Jenis Pembayaran.
- Daftar Keringanan.
- Tagihan.
- Transaksi dan laporan.
- Pengaturan aplikasi.

Pimpinan

Dapat mengakses informasi pemantauan sesuai kewenangannya, termasuk:

- Dashboard.
- Informasi santri.
- Informasi keringanan.
- Transaksi.
- Laporan.

Petugas

Berfokus pada pekerjaan pencatatan pembayaran, termasuk:

- Data santri yang diperlukan untuk pelayanan.
- Informasi tagihan.
- Catat Pembayaran.
- Informasi transaksi sesuai kewenangannya.

Catatan: Daftar di atas merupakan pedoman kebutuhan fitur. Hak akses final tetap harus mengikuti implementasi autentikasi, RLS, dan pemeriksaan izin di database.

6. Standar tabel dan daftar data

Tabel dan daftar data harus:

- Memiliki judul kolom yang jelas.
- Menampilkan informasi paling penting terlebih dahulu.
- Mendukung pencarian apabila jumlah data berpotensi besar.
- Memiliki filter yang relevan.
- Menampilkan status dengan jelas.
- Tidak memaksakan tabel lebar pada layar HP.

Pada layar kecil, gunakan penyesuaian responsif seperti kartu, tabel yang dapat digulir horizontal, atau susunan informasi vertikal.

Jangan menghilangkan informasi penting hanya demi menghemat ruang.

7. Standar formulir

Setiap formulir harus:

- Memiliki label yang jelas.
- Menggunakan placeholder sebagai petunjuk tambahan, bukan pengganti label.
- Menampilkan penanda kolom wajib.
- Melakukan validasi sebelum penyimpanan.
- Menampilkan pesan kesalahan yang mudah dipahami.
- Mencegah pengiriman berulang saat proses sedang berjalan.

Untuk nominal uang:

- Gunakan format Rupiah yang konsisten.
- Pastikan nilai yang dikirim ke database tetap berupa angka sesuai tipe kolom.
- Jangan sampai format tampilan mengubah nilai transaksi.

8. Standar halaman detail santri

Halaman detail santri menjadi salah satu bagian penting aplikasi.

Informasi yang perlu diperhatikan:

- Identitas santri.
- Nama dan NIK.
- Informasi status santri.
- Informasi pembayaran.
- Riwayat transaksi.
- Informasi keringanan yang masih berlaku.
- Kewajiban atau tagihan yang belum diselesaikan.

Gunakan tab atau kelompok informasi untuk mengurangi scrolling.

Tombol tindakan harus mengikuti hak akses pengguna. Contohnya:

- Admin dapat mengatur keringanan.
- Petugas dapat melakukan pencatatan pembayaran sesuai izin.
- Pimpinan dapat melihat informasi pemantauan.

Jangan menampilkan informasi kosong seolah-olah terjadi kesalahan. Gunakan empty state yang menjelaskan bahwa data memang belum tersedia.

9. Standar status dan empty state

Setiap komponen data harus menangani kondisi berikut:

Kondisi| Tampilan
Memuat| Indikator loading dan keterangan
Data tersedia| Tampilkan data
Data kosong| Pesan bahwa data belum tersedia
Gagal mengambil data| Pesan kesalahan dan opsi mencoba kembali
Berhasil menyimpan| Notifikasi keberhasilan
Gagal menyimpan| Pesan kegagalan yang jelas

Jangan membiarkan halaman berhenti pada tulisan loading tanpa batas waktu.

Jika pengambilan data gagal, tampilkan penyebab yang aman untuk diketahui pengguna dan sediakan mekanisme mencoba kembali jika memungkinkan.

10. Standar tombol dan tindakan

- Tombol utama harus mudah dibedakan dari tombol sekunder.
- Gunakan teks tindakan yang spesifik, seperti "Simpan Pembayaran", bukan hanya "OK".
- Tombol berbahaya seperti hapus atau pembatalan transaksi harus memiliki konfirmasi.
- Jangan membuat tombol yang terlihat aktif tetapi tidak memiliki fungsi.
- Berikan indikator saat proses sedang berjalan.
- Cegah klik berulang yang dapat menyebabkan transaksi ganda.

11. Standar tampilan keuangan

Informasi keuangan harus mudah dibaca dan tidak menimbulkan salah tafsir.

Gunakan istilah secara konsisten:

- Tagihan: kewajiban pembayaran.
- Pembayaran: uang yang diterima.
- Sisa tagihan: kewajiban yang belum dibayar.
- Lunas: kewajiban telah diselesaikan.
- Sebagian: pembayaran belum mencukupi.
- Dibebaskan: kewajiban mendapat pembebasan sesuai aturan keringanan.

Tagihan berstatus dibebaskan tidak boleh ditampilkan sebagai penerimaan uang.

Tampilan nominal, status, dan periode harus sesuai dengan perhitungan sumber data yang digunakan.

12. Standar responsif

Prioritaskan penggunaan melalui HP.

Periksa:

- Navigasi tidak bertabrakan dengan konten.
- Tombol mudah disentuh.
- Teks tidak terpotong.
- Modal atau panel detail tidak keluar dari layar.
- Formulir mudah diisi.
- Tabel dapat dibaca.
- Tidak ada scroll horizontal pada seluruh halaman tanpa alasan.

Tampilan desktop juga harus tetap rapi dan tidak sekadar memperbesar tampilan HP.

13. Standar teknis UI

Sebelum mengubah tampilan:

1. Periksa file CSS dan JavaScript yang berkaitan.
2. Periksa apakah komponen sudah digunakan oleh halaman lain.
3. Periksa urutan pemuatan CSS dan JavaScript.
4. Hindari selector CSS yang terlalu umum.
5. Hindari membuat event listener ganda.
6. Hindari menambahkan fungsi baru jika fungsi lama masih dapat digunakan.
7. Jangan menghapus fitur lama tanpa persetujuan.

Jika mengubah komponen bersama, periksa dampaknya pada semua halaman yang menggunakannya.

14. Pengujian UI wajib

Setelah perubahan, periksa:

- [ ] Tampilan HP.
- [ ] Tampilan desktop jika relevan.
- [ ] Navigasi setiap role yang terdampak.
- [ ] Tombol dan formulir.
- [ ] Kondisi loading.
- [ ] Kondisi data kosong.
- [ ] Kondisi gagal.
- [ ] Kondisi berhasil.
- [ ] Konsistensi warna tema.
- [ ] Tidak ada fitur lama yang rusak.

Status pengujian hanya boleh dinyatakan terverifikasi jika benar-benar sudah diperiksa.

15. Aturan AI

AI yang mengembangkan SPS wajib:

1. Membaca "AGENTS.md" dan dokumen terkait sebelum bekerja.
2. Mempertahankan desain dan pola UI yang sudah ada.
3. Tidak melakukan redesign besar tanpa persetujuan.
4. Tidak mengubah aturan bisnis demi menyesuaikan tampilan.
5. Tidak menganggap tampilan bagus berarti fungsi sudah benar.
6. Tidak menghapus komponen yang masih digunakan.
7. Memberikan lokasi file dan instruksi perubahan yang spesifik.
8. Mengutamakan kode lengkap yang siap ditempel oleh pemilik proyek.
9. Menjelaskan pengujian yang perlu dilakukan setelah perubahan.
10. Memperbarui dokumentasi apabila standar UI berubah.

16. Standar Dashboard Premium dan Responsif

Dashboard SPS harus dikembangkan dengan tampilan premium, profesional, informatif, dan responsif.

Referensi desain resmi:
"docs/dashboard-responsive-reference.jpg"

Referensi tersebut memperlihatkan konsep dashboard pada tiga perangkat:

- HP (smartphone).
- Tablet.
- Desktop.

Ketentuan desain:

A. Tampilan visual

- Gunakan tipografi modern, mudah dibaca, dan memiliki hierarki yang jelas.
- Gunakan kartu statistik dengan tata letak rapi.
- Gunakan ikon yang konsisten.
- Gunakan sudut kartu, bayangan, dan jarak antarelemen secara proporsional.
- Hindari tampilan terlalu padat dan dekorasi berlebihan.

B. Warna dan tema

- Seluruh warna dashboard wajib mengikuti pengaturan tema yang dipilih Admin.
- Jangan mengunci dashboard pada warna tertentu.
- Perubahan tema oleh Admin harus diterapkan secara konsisten pada komponen dashboard.
- Pastikan teks dan grafik tetap memiliki kontras yang baik.

C. Informasi dan visualisasi
Dashboard dapat menampilkan informasi yang relevan sesuai role, seperti:

- Total santri.
- Tagihan aktif.
- Total pembayaran.
- Tunggakan.
- Grafik pembayaran dan tagihan.
- Diagram status tagihan.
- Aktivitas terbaru.
- Informasi penting dan pengingat jatuh tempo.

Angka, grafik, dan persentase wajib berasal dari data aktual. Jangan menggunakan angka contoh sebagai data produksi.

D. Responsivitas

- Desktop: manfaatkan ruang layar untuk menampilkan statistik, grafik, dan aktivitas secara terstruktur.
- Tablet: sesuaikan jumlah kolom dan ukuran komponen agar tetap nyaman.
- HP: susun konten secara vertikal, prioritaskan informasi utama, dan gunakan navigasi yang mudah disentuh.
- Grafik harus tetap terbaca pada layar kecil.
- Tidak boleh ada elemen penting yang terpotong atau bertumpuk.

E. Ketentuan implementasi

- Referensi gambar adalah acuan visual, bukan gambar pengganti dashboard.
- Dashboard harus dibangun menggunakan komponen HTML, CSS, dan JavaScript yang berfungsi.
- Grafik harus menampilkan data aktual dari sumber yang benar.
- Setiap role hanya boleh melihat informasi sesuai hak aksesnya.
- Perubahan dashboard tidak boleh merusak menu, fitur, atau pengaturan tema yang sudah berjalan.
- Penyempurnaan dilakukan setelah memeriksa implementasi dashboard yang sekarang.

---

Dokumen ini menjadi acuan UI/UX SPS. Jika ada konflik antara tampilan dan aturan bisnis, aturan bisnis dalam "BUSINESS_RULES.md" harus tetap dipertahankan.
