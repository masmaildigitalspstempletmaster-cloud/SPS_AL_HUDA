BUSINESS RULES — ATURAN BISNIS SPS

Produk: SPS MASTER TEMPLATE — Sistem Pembayaran Santri
Institusi saat ini: Al-Huda
Pemilik dan pengembang: Mas Mail Digital
Status dokumen: DRAFT TERKONTROL — perlu pencocokan dengan implementasi aktual
Tujuan: Menjadi sumber acuan utama seluruh AI dalam memahami dan mengembangkan aturan bisnis SPS.

---

1. Prinsip Utama Sistem

SPS merupakan aplikasi pengelolaan administrasi pembayaran santri.

Sistem harus menjaga ketepatan data santri, kewajiban pembayaran, keringanan, penerimaan uang, dan laporan keuangan.

Prinsip wajib:

1. Tagihan adalah kewajiban pembayaran, bukan uang yang sudah diterima.
2. Transaksi adalah uang yang benar-benar diterima.
3. Keringanan mengurangi kewajiban sesuai aturan yang berlaku, bukan dicatat sebagai pendapatan.
4. Perubahan aturan pembayaran tidak boleh sembarangan mengubah tagihan lama.
5. Data historis harus tetap dapat ditelusuri.
6. Tidak boleh ada tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.
7. Setiap peran hanya boleh menjalankan tindakan sesuai kewenangannya.
8. Data santri tidak boleh dihapus hanya karena santri tidak aktif, lulus, atau keluar.

2. Data Santri

2.1 Pengelolaan data

- Admin bertanggung jawab mengelola data santri sesuai kewenangannya.
- Data santri menjadi dasar pembuatan tagihan dan pencatatan pembayaran.
- Data historis santri harus tetap dipertahankan.
- Status santri tidak aktif, lulus, atau keluar tidak boleh menyebabkan penghapusan riwayat pembayaran dan tagihan.

2.2 Tanggal mulai santri

- Tanggal mulai santri menjadi salah satu dasar perhitungan tagihan.
- Untuk pembayaran bulanan, periode awal santri menggunakan perhitungan prorata berdasarkan tanggal mulai.
- Perhitungan prorata menggunakan jumlah hari kalender dalam periode yang relevan, dengan tanggal awal dan akhir dihitung secara inklusif.
- Detail implementasi harus dicocokkan dengan fungsi database aktual.

3. Jenis Pembayaran

3.1 Pengelolaan

- Admin memiliki kewenangan mengelola jenis pembayaran.
- Jenis pembayaran menjadi dasar pembentukan tagihan.
- Jenis pembayaran dapat memiliki aturan pembayaran berkala maupun satu kali sesuai dukungan implementasi.

3.2 Perubahan nominal

- Perubahan nominal jenis pembayaran berlaku untuk tagihan yang dibuat setelah perubahan.
- Tagihan lama harus mempertahankan nominal snapshot saat tagihan tersebut dibuat.
- Mengubah nominal jenis pembayaran tidak boleh otomatis mengubah kewajiban historis.

3.3 Hal yang perlu diverifikasi

- Daftar lengkap jenis pembayaran yang didukung.
- Perbedaan jenis pembayaran bulanan dan satu kali pada implementasi aktual.
- Pengaturan nominal, periode, tanggal wajib bayar, serta status aktif.
- Apakah terdapat pengaturan nominal khusus per santri di luar mekanisme keringanan.

AI tidak boleh mengarang kemampuan yang belum dibuktikan dari kode dan database.

4. Aturan Tagihan

4.1 Pengertian

Tagihan merupakan catatan kewajiban pembayaran santri kepada lembaga.

Tagihan bukan bukti bahwa uang sudah diterima.

4.2 Pembentukan tagihan

- Tagihan dibuat berdasarkan jenis pembayaran dan data santri.
- Tagihan bulanan mengikuti periode pembayaran yang berlaku.
- Tanggal wajib bayar bulanan ditentukan melalui pengaturan Admin.
- Tanggal wajib bayar tidak boleh dianggap selalu tanggal yang sama untuk seluruh lembaga.
- Tagihan periode awal santri mengikuti aturan prorata.
- Sistem harus mencegah tagihan ganda untuk kombinasi santri, jenis pembayaran, dan periode yang sama.

4.3 Tampilan tagihan

- Menu Tagihan diarahkan untuk menampilkan kewajiban yang sudah jatuh tempo atau menjadi tunggakan sampai tanggal hari ini.
- Tagihan periode mendatang tidak boleh ditampilkan sebagai tunggakan.
- Riwayat tagihan lama tetap dapat ditelusuri sesuai kebutuhan.
- Status tagihan harus konsisten dengan nominal kewajiban dan alokasi transaksi.

4.4 Snapshot tagihan

Setiap tagihan harus mempertahankan informasi penting pada saat tagihan dibuat.

Perubahan berikut tidak boleh otomatis mengubah snapshot tagihan lama:

- Nominal jenis pembayaran.
- Aturan keringanan.
- Periode atau masa berlaku keringanan.
- Aturan lain yang memengaruhi nominal tagihan.

Jika koreksi tagihan lama diperlukan, koreksi harus mengikuti mekanisme yang menjaga riwayat dan audit.

4.5 Status tagihan

Status bisnis yang digunakan meliputi:

- "unpaid": belum dibayar.
- "partial": baru dibayar sebagian.
- "paid": kewajiban telah dibayar lunas.
- "exempt": kewajiban dibebaskan sesuai aturan keringanan.

Tagihan "exempt" bukan pendapatan dan tidak boleh dihitung sebagai penerimaan kas.

5. Aturan Keringanan

5.1 Pengelolaan

- Admin dapat mengatur keringanan santri.
- Pimpinan dapat melihat informasi keringanan sesuai kewenangannya.
- Petugas tidak boleh memperoleh kewenangan pengelolaan keringanan hanya karena memiliki akses pencatatan pembayaran.
- Detail santri harus dapat menampilkan informasi keringanan yang sedang aktif dan berlaku.
- Admin memiliki akses tindakan untuk mengatur keringanan dari halaman terkait.

5.2 Cakupan keringanan

Keputusan resmi:

Cakupan keringanan adalah selected (dipilih secara khusus).

Artinya, keringanan hanya berlaku untuk jenis pembayaran yang dipilih dalam aturan keringanan. Keringanan tidak otomatis diterapkan ke seluruh jenis pembayaran santri.

5.3 Masa berlaku

- Keringanan memiliki periode berlaku.
- Tanggal mulai dan tanggal akhir harus diperhatikan.
- Keringanan yang belum berlaku atau sudah berakhir tidak boleh dianggap sebagai keringanan aktif untuk tanggal berjalan.
- Aturan periode harus diperiksa ketika tagihan dibuat atau dihitung.

5.4 Bentuk keringanan

Jenis yang tercatat dalam struktur database/dokumentasi meliputi:

- "special_amount"
- "discount"
- "scholarship"
- "exemption"
- "discount_percentage"
- "scholarship_percentage"

Makna dan perhitungan setiap jenis wajib dicocokkan dengan validasi serta fungsi database aktual sebelum dinyatakan sebagai spesifikasi final.

5.5 Perhitungan

Ketentuan yang telah disepakati:

1. Keringanan dapat berbentuk nominal rupiah atau persentase sesuai jenisnya.
2. Perhitungan prorata menggunakan hari kalender.
3. Tanggal awal dan akhir periode perhitungan bersifat inklusif.
4. Nilai keringanan tidak boleh melebihi nominal tagihan.
5. Pembulatan harus mengikuti aturan fungsi database aktual.
6. Aturan keringanan yang bertabrakan pada cakupan dan periode yang sama harus dicegah sesuai validasi sistem.

5.6 Snapshot keringanan

Keputusan resmi:

Snapshot lama harus dipertahankan (preserve).

Perubahan keringanan tidak boleh diam-diam menghitung ulang seluruh tagihan lama.

Informasi keringanan yang diterapkan pada tagihan harus dapat ditelusuri melalui snapshot tagihan.

5.7 Contoh kasus yang pernah diuji

Contoh berikut merupakan catatan pengujian historis, bukan pengganti pengujian ulang:

- Santri Akrom: nominal SPP Rp350.000 dengan keringanan Rp100.000 menghasilkan kewajiban Rp250.000.
- Santri Sahal: pembebasan penuh menghasilkan status "exempt"; Kasir tidak menampilkan tagihan tersebut sebagai kewajiban yang perlu dibayar.

6. Aturan Pembayaran dan Transaksi

6.1 Pengertian

Transaksi merupakan catatan penerimaan uang yang benar-benar dilakukan.

Transaksi harus dibedakan dari tagihan.

6.2 Pencatatan pembayaran

- Petugas memiliki akses untuk mencatat pembayaran sesuai kewenangannya.
- Pembayaran harus dikaitkan dengan kewajiban/tagihan yang relevan.
- Sistem mendukung pembayaran penuh dan pembayaran sebagian sesuai kemampuan implementasi.
- Sistem mendukung alokasi pembayaran ke tagihan sesuai mekanisme yang tersedia.
- Nominal yang dicatat sebagai penerimaan harus mencerminkan uang yang benar-benar diterima.

6.3 Alokasi pembayaran

- Satu pembayaran dapat dialokasikan sesuai aturan alokasi yang berlaku.
- Sisa kewajiban harus dihitung berdasarkan nominal tagihan dikurangi alokasi pembayaran yang sah.
- Pembayaran sebagian tidak boleh membuat tagihan dianggap lunas sebelum seluruh kewajiban terpenuhi.
- Alokasi harus dapat ditelusuri ke transaksi asalnya.

6.4 Koreksi dan pembatalan

- Koreksi atau pembatalan transaksi harus mempertahankan riwayat.
- Jangan menghapus transaksi historis secara sembarangan.
- Dampak koreksi terhadap status tagihan dan laporan harus konsisten.
- Mekanisme void, reversal, atau pembatalan harus diperiksa pada implementasi aktual sebelum digunakan.

7. Laporan dan Keuangan

Laporan harus menggunakan sumber perhitungan yang konsisten dengan tagihan, transaksi, dan alokasi pembayaran.

Ketentuan:

1. Pendapatan berasal dari penerimaan transaksi yang sah.
2. Tagihan yang belum dibayar bukan pendapatan.
3. Pembayaran sebagian dihitung sebesar uang yang benar-benar diterima.
4. Keringanan bukan pendapatan.
5. Tagihan "exempt" tidak boleh dihitung sebagai pembayaran lunas yang menghasilkan penerimaan.
6. Dashboard, laporan, detail santri, dan informasi tagihan harus konsisten.
7. Koreksi transaksi harus tercermin pada laporan sesuai mekanisme audit yang berlaku.

8. Hak Akses Berdasarkan Peran

Admin

Secara umum bertanggung jawab atas pengelolaan sistem sesuai hak akses yang tersedia, termasuk:

- Data santri.
- Petugas dan anggota.
- Jenis pembayaran.
- Pengaturan tagihan.
- Keringanan.
- Pengaturan lembaga dan aplikasi.
- Pemantauan transaksi serta laporan.

Pimpinan

Secara umum berfungsi untuk pemantauan:

- Dashboard.
- Data dan informasi santri sesuai izin.
- Tagihan.
- Keringanan.
- Transaksi.
- Laporan dan informasi keuangan.

Petugas

Secara umum berfungsi untuk operasional pembayaran:

- Melihat informasi santri sesuai izin.
- Melihat kewajiban pembayaran yang perlu ditangani.
- Mencatat pembayaran.
- Melihat informasi transaksi sesuai kewenangan.

Catatan: daftar di atas merupakan gambaran kewenangan bisnis. Daftar menu dan izin aktual harus dicocokkan dengan frontend, Edge Functions, dan RLS. Tampilan menu saja bukan bukti keamanan akses.

9. Ketentuan Data dan Audit

- Data historis harus dipertahankan.
- Jangan melakukan penghapusan massal untuk menyelesaikan masalah tampilan atau perhitungan.
- Perubahan penting harus dapat ditelusuri.
- Tindakan yang memengaruhi tagihan, transaksi, keringanan, atau hak akses harus ditinjau dampaknya.
- Data pribadi santri dan bukti pembayaran tidak boleh dimasukkan ke dokumentasi publik.
- Backup harus diperlakukan sebagai data sensitif.

10. Keputusan Bisnis yang Sudah Disetujui

Kode| Topik| Keputusan
BR-001| Prorata tanggal mulai santri| Menggunakan prorata
BR-002| Cakupan keringanan| Selected / jenis pembayaran yang dipilih
BR-003| Snapshot tagihan lama| Preserve / dipertahankan
BR-004| Tanggal wajib bayar bulanan| Dapat diatur Admin sesuai aturan lembaga
BR-005| Tagihan dan transaksi| Tagihan adalah kewajiban; transaksi adalah penerimaan uang
BR-006| Tagihan periode mendatang| Tidak ditampilkan sebagai tunggakan
BR-007| Duplikasi tagihan| Tidak boleh ada duplikasi santri + jenis pembayaran + periode
BR-008| Data santri| Tidak dihapus hanya karena tidak aktif, lulus, atau keluar
BR-009| Keringanan penuh| Bukan penerimaan kas dan bukan pendapatan

11. Hal yang Belum Boleh Dianggap Final

AI wajib memberi label "BELUM DIVERIFIKASI" untuk hal berikut sampai bukti aktual diperiksa:

- Seluruh arti dan rumus masing-masing jenis keringanan.
- Seluruh variasi jenis pembayaran yang didukung.
- Detail algoritma pembentukan tagihan bulanan.
- Detail pembulatan prorata dan nominal.
- Mekanisme pembatalan transaksi.
- Seluruh kemungkinan alokasi pembayaran.
- Perhitungan dashboard dan laporan secara menyeluruh.
- Seluruh hak akses aktual per menu dan operasi database.

Jangan mengisi bagian yang belum diketahui dengan asumsi.

12. Aturan bagi AI

Sebelum mengubah kode atau database:

1. Baca "AGENTS.md".
2. Baca dokumen status dan keputusan.
3. Gunakan dokumen ini sebagai acuan aturan bisnis.
4. Periksa implementasi aktual sebelum menyimpulkan ada bug.
5. Jika kode/database bertentangan dengan keputusan bisnis, jelaskan konflik terlebih dahulu.
6. Jangan mengubah aturan bisnis tanpa persetujuan pemilik.
7. Jangan menjalankan perubahan database atau tindakan destruktif tanpa persetujuan eksplisit.
8. Berikan kode atau SQL lengkap yang siap disalin pemilik.
9. Catat hasil pemeriksaan dan bukti di "AUDIT_CHECKLIST.md".
10. Jangan mencentang pekerjaan hanya karena kode terlihat sudah tersedia.

---

Prinsip penutup: SPS harus menjaga agar kewajiban, keringanan, penerimaan uang, dan laporan keuangan selalu dapat dibedakan, ditelusuri, dan dipertanggungjawabkan.
