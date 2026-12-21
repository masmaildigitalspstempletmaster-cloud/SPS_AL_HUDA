BILLING & PAYMENT FLOW — ALUR TAGIHAN DAN PEMBAYARAN SPS

Project: SPS Al-Huda
Modul: Jenis Pembayaran, Tagihan, Keringanan, Kasir, Transaksi, dan Laporan
Status: DRAFT TERKONTROL — alur bisnis telah disepakati; detail teknis perlu dicocokkan dengan implementasi aktual.

---

1. Gambaran Umum

Alur utama SPS:

DATA SANTRI
    |
    v
JENIS PEMBAYARAN
    |
    v
PENGATURAN KERINGANAN
    |
    v
PEMBENTUKAN TAGIHAN
    |
    v
PERHITUNGAN KEWAJIBAN
    |
    v
KASIR / PENCATATAN PEMBAYARAN
    |
    v
TRANSAKSI DAN ALOKASI
    |
    v
PEMBARUAN STATUS TAGIHAN
    |
    v
DASHBOARD DAN LAPORAN

Catatan: keringanan merupakan aturan yang dapat diterapkan pada tagihan sesuai cakupan dan masa berlakunya. Keringanan tidak selalu harus dibuat sebelum semua tagihan terbentuk.

2. Tahap A — Data Santri

Data santri menjadi dasar pembentukan kewajiban pembayaran.

Informasi yang relevan antara lain:

- Identitas santri.
- Status santri.
- Tanggal mulai.
- Institusi pemilik data.

Ketentuan:

1. Santri harus terdaftar pada institusi yang benar.
2. Tanggal mulai menjadi dasar perhitungan prorata jika berlaku.
3. Santri tidak aktif, lulus, atau keluar tidak boleh menyebabkan penghapusan riwayat historis.
4. Tagihan dan transaksi lama tetap harus dapat ditelusuri.

Pemeriksaan AI: pastikan data santri dan tanggal mulai berasal dari sumber database yang benar.

3. Tahap B — Jenis Pembayaran

Admin mengelola jenis pembayaran sebagai dasar kewajiban.

Jenis pembayaran dapat memiliki karakteristik berkala atau satu kali sesuai fitur yang benar-benar didukung sistem.

Informasi yang perlu diperiksa:

- Nama jenis pembayaran.
- Nominal.
- Status aktif.
- Aturan periode.
- Pengaturan tanggal wajib bayar jika relevan.

Ketentuan nominal:

- Nominal baru digunakan untuk tagihan yang dibuat setelah perubahan.
- Tagihan lama tetap menggunakan snapshot nominalnya.
- Perubahan jenis pembayaran tidak boleh otomatis menulis ulang kewajiban historis.

Pemeriksaan AI: jangan menganggap perubahan nominal jenis pembayaran otomatis memperbarui seluruh tagihan yang telah terbentuk.

4. Tahap C — Pengaturan Keringanan

Admin mengatur keringanan untuk santri tertentu.

Aturan yang telah disetujui:

- Cakupan keringanan adalah "selected".
- Keringanan hanya berlaku untuk jenis pembayaran yang dipilih.
- Masa berlaku harus diperiksa.
- Perhitungan prorata mengikuti aturan hari kalender yang disepakati.
- Keringanan dibatasi agar tidak melebihi nominal tagihan.
- Snapshot lama harus dipertahankan.

Keringanan dapat berbentuk nominal, persentase, beasiswa, atau pembebasan sesuai jenis yang tersedia dan terverifikasi pada implementasi.

Pemeriksaan sebelum penerapan:

1. Apakah santri benar?
2. Apakah jenis pembayaran termasuk cakupan?
3. Apakah tanggal tagihan masuk masa berlaku?
4. Apakah aturan keringanan aktif?
5. Apakah terdapat aturan lain yang bertabrakan?

Jangan menerapkan keringanan ke jenis pembayaran yang tidak dipilih.

5. Tahap D — Pembentukan Tagihan

Tagihan merupakan kewajiban pembayaran.

5.1 Tagihan berkala

Untuk tagihan bulanan:

1. Sistem menentukan santri yang memenuhi syarat.
2. Sistem menentukan jenis pembayaran yang aktif.
3. Sistem menentukan periode tagihan.
4. Sistem memeriksa tanggal mulai santri.
5. Sistem menerapkan prorata jika periode awal memerlukan prorata.
6. Sistem menentukan tanggal wajib bayar berdasarkan pengaturan Admin.
7. Sistem memeriksa kemungkinan tagihan ganda.
8. Sistem menyimpan tagihan beserta informasi snapshot.

Tanggal wajib bayar dapat berbeda antar lembaga dan harus mengikuti pengaturan Admin, bukan angka tetap yang ditanamkan secara sembarangan pada kode.

5.2 Pencegahan duplikasi

Sistem tidak boleh membuat dua tagihan untuk kombinasi:

- Santri yang sama.
- Jenis pembayaran yang sama.
- Periode yang sama.

Pemeriksaan harus mempertimbangkan constraint database, bukan hanya validasi frontend.

5.3 Tagihan mendatang

Tagihan periode mendatang tidak boleh dianggap sebagai tunggakan yang sudah jatuh tempo.

Menu tunggakan menampilkan kewajiban yang sudah jatuh tempo sampai tanggal hari ini.

Riwayat atau daftar seluruh tagihan dapat memiliki kebutuhan tampilan tersendiri, tetapi tidak boleh mencampur tagihan mendatang dengan tunggakan.

6. Tahap E — Perhitungan Nominal Tagihan

Secara konseptual:

Nominal dasar
      |
      v
Perhitungan prorata (jika berlaku)
      |
      v
Pemeriksaan keringanan
      |
      v
Perhitungan keringanan
      |
      v
Pembatasan dan pembulatan
      |
      v
Nominal kewajiban akhir

Rumus konseptual:

Kewajiban akhir =
Nominal dasar setelah prorata
- Keringanan yang sah

Batas:

- Kewajiban akhir tidak boleh negatif.
- Keringanan tidak boleh melebihi kewajiban dasar.
- Pembulatan mengikuti aturan implementasi database.
- Nilai yang disimpan harus konsisten dengan snapshot tagihan.

Rumus konseptual ini bukan pengganti fungsi database aktual. AI harus memeriksa fungsi dan constraint sebelum mengubah perhitungan.

7. Tahap F — Status Tagihan

Status tagihan harus menggambarkan kondisi kewajiban.

Status| Arti
"unpaid"| Belum ada pembayaran yang memenuhi kewajiban
"partial"| Sudah ada pembayaran tetapi belum lunas
"paid"| Seluruh kewajiban telah dibayar
"exempt"| Kewajiban dibebaskan sesuai aturan

Status "exempt" tidak boleh diperlakukan sebagai penerimaan uang.

Status tagihan harus konsisten dengan nominal kewajiban dan alokasi transaksi yang sah.

8. Tahap G — Kasir dan Pencatatan Pembayaran

Petugas menggunakan fitur pencatatan pembayaran sesuai hak akses.

Alur konseptual:

PILIH SANTRI
    |
    v
LIHAT TAGIHAN YANG PERLU DIBAYAR
    |
    v
PILIH TAGIHAN
    |
    v
MASUKKAN NOMINAL PEMBAYARAN
    |
    v
PILIH METODE PEMBAYARAN
    |
    v
PERIKSA DATA
    |
    v
SIMPAN TRANSAKSI

Ketentuan:

1. Pembayaran harus berhubungan dengan tagihan yang benar.
2. Nominal transaksi adalah uang yang benar-benar diterima.
3. Pembayaran sebagian harus didukung sesuai mekanisme sistem.
4. Pembayaran tidak boleh mengubah nominal snapshot tagihan.
5. Tagihan "exempt" tidak ditampilkan sebagai kewajiban yang perlu dibayar.
6. Transaksi yang tersimpan harus dapat ditelusuri.

Detail pilihan metode pembayaran, validasi nominal, dan perilaku tombol harus dicocokkan dengan frontend serta database aktual.

9. Tahap H — Alokasi Pembayaran

Transaksi dan alokasi merupakan dua hal yang saling berhubungan tetapi berbeda.

- Transaksi mencatat uang yang diterima.
- Alokasi menunjukkan tagihan mana yang dibayar menggunakan transaksi tersebut.

Secara konseptual:

TRANSAKSI
    |
    +----> ALOKASI KE TAGIHAN A
    |
    +----> ALOKASI KE TAGIHAN B
    |
    +----> ALOKASI KE TAGIHAN C

Ketentuan:

- Alokasi harus dapat ditelusuri ke transaksi asal.
- Jumlah alokasi harus mengikuti batas dan validasi database.
- Sisa kewajiban dihitung dari kewajiban dikurangi alokasi pembayaran yang sah.
- Pembayaran sebagian tidak boleh dianggap lunas.
- Jika pembayaran dialokasikan ke beberapa tagihan, status setiap tagihan harus diperbarui secara konsisten.

Detail apakah semua bentuk alokasi di atas didukung perlu diverifikasi pada implementasi aktual.

10. Tahap I — Koreksi dan Pembatalan

Jika terjadi kesalahan pembayaran, sistem harus menjaga riwayat perubahan.

Prinsip:

1. Jangan menghapus transaksi historis sembarangan.
2. Jangan mengubah nominal tagihan lama tanpa mekanisme koreksi yang sah.
3. Perubahan harus dapat ditelusuri.
4. Status tagihan harus dihitung ulang berdasarkan transaksi dan alokasi yang masih sah.
5. Dashboard dan laporan harus mencerminkan hasil koreksi.

Nama mekanisme teknis seperti void, reversal, atau pembatalan harus diverifikasi terlebih dahulu.

11. Tahap J — Dashboard dan Laporan

Dashboard dan laporan harus menggunakan sumber perhitungan yang konsisten.

Hubungan data:

TAGIHAN
  = KEWAJIBAN

TRANSAKSI
  = UANG DITERIMA

ALOKASI
  = PENGHUBUNG TRANSAKSI DAN TAGIHAN

KERINGANAN
  = PENGURANG KEWAJIBAN SESUAI ATURAN

Ketentuan laporan:

- Tunggakan berasal dari kewajiban yang belum lunas dan telah jatuh tempo.
- Penerimaan berasal dari transaksi sah.
- Keringanan tidak dihitung sebagai penerimaan.
- Pembayaran sebagian dihitung sebesar uang yang benar-benar diterima.
- Tagihan bebas ("exempt") tidak dihitung sebagai penerimaan.
- Perhitungan dashboard, laporan, dan detail santri tidak boleh saling bertentangan.

12. Pemeriksaan Konsistensi Antarfitur

Setiap pengembangan terkait tagihan dan pembayaran harus memeriksa:

- [ ] Nominal tagihan sama dengan snapshot yang berlaku.
- [ ] Keringanan hanya diterapkan pada cakupan yang dipilih.
- [ ] Masa berlaku keringanan dihormati.
- [ ] Tagihan lama tidak berubah tanpa mekanisme koreksi.
- [ ] Tidak ada tagihan ganda.
- [ ] Status tagihan sesuai jumlah alokasi sah.
- [ ] Transaksi mencatat uang yang benar-benar diterima.
- [ ] Tagihan exempt bukan pendapatan.
- [ ] Tunggakan tidak memasukkan periode mendatang.
- [ ] Dashboard dan laporan konsisten.
- [ ] Hak akses sesuai peran.

Checklist ini baru boleh dicentang setelah pemeriksaan dan bukti tersedia.

13. Panduan AI Ketika Menemukan Ketidaksesuaian

Jika tampilan, kode, dan database tidak sesuai:

1. Identifikasi titik ketidaksesuaian.
2. Tentukan apakah masalah berasal dari frontend, query, fungsi database, trigger, constraint, atau data.
3. Periksa dampak terhadap data historis.
4. Jelaskan akar masalah berdasarkan bukti.
5. Siapkan perubahan minimal dalam bentuk teks lengkap yang dapat disalin pemilik.
6. Sertakan langkah verifikasi setelah perubahan.
7. Catat hasilnya di "AUDIT_CHECKLIST.md".
8. Jangan menandai selesai sebelum hasil pengujian dikonfirmasi.

14. Referensi Wajib

AI harus membaca:

- "AGENTS.md"
- "docs/BUSINESS_RULES.md"
- "PROJECT_STATUS.md"
- "DECISIONS.md"
- "TASKS.md"
- "docs/DATABASE.md"
- "docs/ARCHITECTURE.md"
- "AUDIT_CHECKLIST.md"

---

Prinsip akhir: Tagihan menjelaskan kewajiban, transaksi menjelaskan penerimaan uang, dan alokasi menjelaskan pembayaran terhadap kewajiban. Ketiganya harus selalu konsisten dan dapat diaudit.
