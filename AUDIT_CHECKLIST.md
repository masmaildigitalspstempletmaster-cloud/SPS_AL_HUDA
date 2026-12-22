AUDIT CHECKLIST — SPS MASTER TEMPLATE

1. Tujuan

Dokumen ini menjadi daftar pemeriksaan resmi untuk memastikan kondisi SPS berdasarkan bukti nyata.

Checklist digunakan oleh semua AI dan pengembang agar:

- Pemeriksaan tidak dilakukan berulang tanpa alasan.
- Status pekerjaan dapat diketahui dengan jelas.
- Tidak ada klaim keberhasilan tanpa bukti.
- Perubahan tidak merusak fitur yang sudah berjalan.
- Pemilik proyek dapat mengetahui bagian yang sudah dan belum diperiksa.

Penting: checklist bukan bukti bahwa sistem sudah aman atau sempurna. Checklist hanya menunjukkan ruang lingkup yang benar-benar sudah diperiksa.

2. Status Pemeriksaan

Gunakan status berikut:

- "BELUM DILAKUKAN"
- "SEDANG DIPERIKSA"
- "TERVERIFIKASI"
- "TERVERIFIKASI SEBAGIAN"
- "GAGAL"
- "MENUNGGU KONFIRMASI PEMILIK"

Jangan mengubah status menjadi TERVERIFIKASI tanpa bukti yang sesuai.

3. Aturan Pengisian

Setiap pemeriksaan harus mencatat:

Kolom| Keterangan
ID| Nomor pemeriksaan
Area| Bagian sistem yang diperiksa
Item| Hal yang harus dipastikan
Status| Hasil pemeriksaan
Bukti| File, fungsi, query, hasil pengujian, atau referensi
Tanggal| Tanggal pemeriksaan
Pemeriksa| Nama AI atau pengembang
Konfirmasi pemilik| Ya / Tidak / Belum diperlukan
Catatan| Temuan atau tindak lanjut

AI wajib membedakan:

1. Kode tersedia.
2. Kode sudah ditempel.
3. SQL sudah dijalankan.
4. Fitur sudah diuji.
5. Hasil sudah diverifikasi.

Kelima kondisi tersebut bukan hal yang sama.

4. Checklist Utama

Seluruh item dimulai dengan status "BELUM DILAKUKAN". Riwayat pengujian sebelumnya harus diperiksa kembali sebelum status diubah.

A. Dokumentasi dan Tata Kelola

ID| Item pemeriksaan| Status| Bukti / Catatan
DOC-01| AGENTS.md sesuai workflow terbaru| BELUM DILAKUKAN| 
DOC-02| README.md sesuai kondisi proyek| BELUM DILAKUKAN| 
DOC-03| PROJECT_STATUS.md sesuai kondisi proyek| BELUM DILAKUKAN| 
DOC-04| TASKS.md tidak memuat pekerjaan yang sudah selesai sebagai pekerjaan terbuka| BELUM DILAKUKAN| 
DOC-05| DECISIONS.md sesuai keputusan pemilik| BELUM DILAKUKAN| 
DOC-06| HANDOVER.md memiliki referensi file yang benar| BELUM DILAKUKAN| 
DOC-07| CHANGELOG.md mencatat perubahan faktual| BELUM DILAKUKAN| 
DOC-08| Seluruh tautan dan referensi dokumentasi valid| BELUM DILAKUKAN| 

B. Repository dan Arsitektur

ID| Item pemeriksaan| Status| Bukti / Catatan
REP-01| Branch utama adalah main| BELUM DILAKUKAN| 
REP-02| Struktur folder sesuai dokumentasi| BELUM DILAKUKAN| 
REP-03| Semua file yang dirujuk benar-benar tersedia| BELUM DILAKUKAN| 
REP-04| Tidak ada referensi file JavaScript atau CSS yang rusak| BELUM DILAKUKAN| 
REP-05| Urutan pemuatan script sesuai dependensi| BELUM DILAKUKAN| 
REP-06| Perubahan tidak menimbulkan konflik antar modul| BELUM DILAKUKAN| 

C. Deployment

ID| Item pemeriksaan| Status| Bukti / Catatan
DEP-01| GitHub Pages berhasil memuat aplikasi| BELUM DILAKUKAN| 
DEP-02| Deployment menggunakan branch dan folder yang benar| BELUM DILAKUKAN| 
DEP-03| Aplikasi dapat diakses melalui URL produksi| BELUM DILAKUKAN| 
DEP-04| Perubahan terbaru tampil setelah deployment| BELUM DILAKUKAN| 
DEP-05| Tidak ada error pemuatan aset penting| BELUM DILAKUKAN| 

D. Autentikasi dan Akun

ID| Item pemeriksaan| Status| Bukti / Catatan
AUTH-01| Login username dan password berjalan| BELUM DILAKUKAN| 
AUTH-02| Username case-sensitive| BELUM DILAKUKAN| 
AUTH-03| Pemilihan role berjalan benar| BELUM DILAKUKAN| 
AUTH-04| Pemulihan username melalui OTP berjalan| BELUM DILAKUKAN| 
AUTH-05| Pemulihan password berjalan| BELUM DILAKUKAN| 
AUTH-06| Penggantian password memvalidasi password lama| BELUM DILAKUKAN| 
AUTH-07| Penggantian email membutuhkan konfirmasi| BELUM DILAKUKAN| 
AUTH-08| Sesi login dan logout berjalan benar| BELUM DILAKUKAN| 
AUTH-09| Refresh tidak merusak halaman atau role aktif| BELUM DILAKUKAN| 

E. Hak Akses dan Keamanan

ID| Item pemeriksaan| Status| Bukti / Catatan
SEC-01| RLS aktif pada tabel yang membutuhkan perlindungan| BELUM DILAKUKAN| 
SEC-02| Policy SELECT sesuai role| BELUM DILAKUKAN| 
SEC-03| Policy INSERT sesuai role| BELUM DILAKUKAN| 
SEC-04| Policy UPDATE sesuai role| BELUM DILAKUKAN| 
SEC-05| Policy DELETE sesuai kebutuhan dan keputusan bisnis| BELUM DILAKUKAN| 
SEC-06| Petugas tidak dapat melakukan tindakan Admin| BELUM DILAKUKAN| 
SEC-07| Pimpinan hanya memperoleh akses sesuai kewenangan| BELUM DILAKUKAN| 
SEC-08| Edge Function memvalidasi autentikasi dan kewenangan| BELUM DILAKUKAN| 
SEC-09| CORS dan FRONTEND_ORIGIN sesuai deployment| BELUM DILAKUKAN| 
SEC-10| Kredensial rahasia tidak tertanam di frontend| BELUM DILAKUKAN| 
SEC-11| Storage memiliki policy akses yang sesuai| BELUM DILAKUKAN| 
SEC-12| Leaked Password Protection aktif| BELUM DILAKUKAN| Perlu bukti konfigurasi terbaru
SEC-13| Tidak ada kebocoran data lintas role| BELUM DILAKUKAN| 

F. Database dan Integritas Data

ID| Item pemeriksaan| Status| Bukti / Catatan
DB-01| Tabel sesuai kebutuhan aplikasi| BELUM DILAKUKAN| 
DB-02| Relasi foreign key sesuai| BELUM DILAKUKAN| 
DB-03| Constraint dan unique index sesuai aturan bisnis| BELUM DILAKUKAN| 
DB-04| Migration penting sudah diterapkan| BELUM DILAKUKAN| 
DB-05| Fungsi database tidak memiliki konflik| BELUM DILAKUKAN| 
DB-06| Trigger berjalan sesuai tujuan| BELUM DILAKUKAN| 
DB-07| Tidak terdapat data yatim yang tidak semestinya| BELUM DILAKUKAN| 
DB-08| Perubahan skema tidak merusak data lama| BELUM DILAKUKAN| 

G. Data Santri

ID| Item pemeriksaan| Status| Bukti / Catatan
STD-01| Daftar santri berhasil dimuat| BELUM DILAKUKAN| 
STD-02| Detail santri dapat dibuka| BELUM DILAKUKAN| 
STD-03| Pencarian dan filter berjalan| BELUM DILAKUKAN| 
STD-04| Tambah dan edit santri berjalan sesuai role| BELUM DILAKUKAN| 
STD-05| Status santri tidak menghapus riwayat keuangan| BELUM DILAKUKAN| 
STD-06| Performa daftar santri dapat diterima| BELUM DILAKUKAN| 
STD-07| Informasi keringanan pada detail santri sesuai data| BELUM DILAKUKAN| 

H. Jenis Pembayaran dan Tagihan

ID| Item pemeriksaan| Status| Bukti / Catatan
BILL-01| Jenis pembayaran dapat dikelola Admin| BELUM DILAKUKAN| 
BILL-02| Jenis pembayaran berkala mengikuti periode yang benar| BELUM DILAKUKAN| 
BILL-03| Jenis pembayaran satu kali mengikuti aturan yang benar| BELUM DILAKUKAN| 
BILL-04| Perubahan nominal hanya berlaku untuk tagihan baru| BELUM DILAKUKAN| 
BILL-05| Snapshot nominal tagihan lama tetap dipertahankan| BELUM DILAKUKAN| 
BILL-06| Tidak ada tagihan ganda| BELUM DILAKUKAN| 
BILL-07| Tanggal jatuh tempo mengikuti pengaturan Admin| BELUM DILAKUKAN| 
BILL-08| Tagihan masa depan tidak dianggap tunggakan| BELUM DILAKUKAN| 
BILL-09| Tagihan yang jatuh tempo ditampilkan dengan benar| BELUM DILAKUKAN| 
BILL-10| Status unpaid, partial, paid, dan exempt konsisten| BELUM DILAKUKAN| 

I. Keringanan dan Prorata

ID| Item pemeriksaan| Status| Bukti / Catatan
CON-01| Admin dapat membuat keringanan| BELUM DILAKUKAN| 
CON-02| Pimpinan dapat melihat keringanan sesuai hak akses| BELUM DILAKUKAN| 
CON-03| Cakupan keringanan hanya jenis pembayaran terpilih| BELUM DILAKUKAN| 
CON-04| Keringanan nominal rupiah dihitung benar| BELUM DILAKUKAN| 
CON-05| Keringanan persentase dihitung benar| BELUM DILAKUKAN| 
CON-06| Pembebasan penuh menghasilkan status exempt| BELUM DILAKUKAN| 
CON-07| Prorata tanggal mulai santri dihitung benar| BELUM DILAKUKAN| 
CON-08| Perhitungan prorata inklusif hari kalender| BELUM DILAKUKAN| 
CON-09| Nilai keringanan tidak melebihi tagihan| BELUM DILAKUKAN| 
CON-10| Aturan keringanan tumpang tindih dicegah| BELUM DILAKUKAN| 
CON-11| Snapshot keringanan tagihan lama dipertahankan| BELUM DILAKUKAN| 
CON-12| Keringanan tidak dihitung sebagai pendapatan| BELUM DILAKUKAN| 

J. Kasir dan Transaksi

ID| Item pemeriksaan| Status| Bukti / Catatan
PAY-01| Petugas dapat mencatat pembayaran| BELUM DILAKUKAN| 
PAY-02| Pembayaran penuh mengubah status tagihan dengan benar| BELUM DILAKUKAN| 
PAY-03| Pembayaran sebagian menghasilkan status partial| BELUM DILAKUKAN| 
PAY-04| Alokasi pembayaran sesuai tagihan| BELUM DILAKUKAN| 
PAY-05| Pembayaran tidak melebihi kewajiban tanpa aturan yang sah| BELUM DILAKUKAN| 
PAY-06| Riwayat transaksi dapat ditelusuri| BELUM DILAKUKAN| 
PAY-07| Pembatalan dan koreksi mempertahankan audit| BELUM DILAKUKAN| 
PAY-08| Tagihan exempt tidak masuk daftar pembayaran| BELUM DILAKUKAN| 
PAY-09 | Petugas dapat memilih tampilan tunggakan atau semua tagihan | BELUM DILAKUKAN
PAY-10 | Database menolak pembayaran tagihan exempt | BELUM DILAKUKAN
PAY-11 | Pembatalan mempertahankan status exempt | BELUM DILAKUKAN
PAY-12 | Laporan tunggakan hanya menampilkan tagihan jatuh tempo | BELUM DILAKUKAN
PAY-13 | Dashboard memisahkan tunggakan dan tagihan mendatang | BELUM DILAKUKAN
PAY-14 | Laporan pemasukan mengecualikan transaksi void | TERVERIFIKASI SEBAGIAN
PAY-15 | Riwayat pembatalan mempertahankan alokasi | TERVERIFIKASI SEBAGIAN

K. Dashboard dan Laporan

ID| Item pemeriksaan| Status| Bukti / Catatan
DASH-01| Dashboard menggunakan perhitungan yang benar| BELUM DILAKUKAN|
DASH-02| Laporan penerimaan sesuai transaksi sah| BELUM DILAKUKAN|
DASH-03| Tagihan belum dibayar tidak dianggap pendapatan| BELUM DILAKUKAN|
DASH-04| Pembayaran sebagian dihitung sesuai uang diterima| BELUM DILAKUKAN|
DASH-05| Keringanan dan exempt tidak dianggap penerimaan| BELUM DILAKUKAN|
DASH-06| Detail santri dan laporan konsisten| BELUM DILAKUKAN|

L. UI/UX dan Mobile

ID| Item pemeriksaan| Status| Bukti / Catatan
UI-01| Tampilan nyaman di layar Android| BELUM DILAKUKAN| 
UI-02| Navigasi role berjalan benar| BELUM DILAKUKAN| 
UI-03| Dialog dan detail tidak terpotong| BELUM DILAKUKAN| 
UI-04| Warna mengikuti pengaturan tema| BELUM DILAKUKAN| 
UI-05| Status loading dan empty state jelas| BELUM DILAKUKAN| 
UI-06| Form mudah digunakan| BELUM DILAKUKAN| 
UI-07| Tidak ada elemen penting yang saling menutupi| BELUM DILAKUKAN| 

M. Backup, Pemulihan, dan Multi-Institusi

ID| Item pemeriksaan| Status| Bukti / Catatan
OPS-01| Prosedur backup tersedia| BELUM DILAKUKAN| 
OPS-02| Backup dapat dipulihkan melalui prosedur aman| BELUM DILAKUKAN| 
OPS-03| Rahasia dan backup terlindungi| BELUM DILAKUKAN| 
MULTI-01| Setiap lembaga memiliki repository terpisah| BELUM DILAKUKAN| 
MULTI-02| Setiap lembaga memiliki project Supabase terpisah| BELUM DILAKUKAN| 
MULTI-03| Tidak ada kebocoran data lintas lembaga| BELUM DILAKUKAN| 
MULTI-04| Proses inisialisasi lembaga baru terdokumentasi| BELUM DILAKUKAN| 

5. Log Bukti Pemeriksaan

Gunakan format berikut untuk setiap pemeriksaan:

Catatan Pemeriksaan

- ID:
- Tanggal:
- Pemeriksa:
- Bagian yang diperiksa:
- Metode:
- Bukti:
- Hasil:
- Status:
- Konfirmasi pemilik:
- Tindak lanjut:

Bukti dapat berupa:

- Referensi file dan baris kode.
- Hasil query database.
- Hasil pengujian aplikasi.
- Hasil pemeriksaan konfigurasi.
- Commit GitHub.
- Konfirmasi pemilik proyek.

Jangan memasukkan password, token, secret key, data pribadi santri, atau informasi sensitif lainnya.

6. Ringkasan Temuan

Temuan yang Menghambat

ID| Masalah| Dampak| Prioritas| Status
-| Belum ada temuan yang dicatat dalam dokumen ini.| -| -| BELUM DIPERIKSA

Prioritas Berikutnya

Tuliskan pekerjaan paling penting berdasarkan bukti pemeriksaan terbaru.

1. - 
2. - 
3. - 

7. Aturan Keamanan Pemeriksaan

1. Pemeriksaan harus mengutamakan metode read-only.
2. Jangan menghapus data untuk keperluan pengujian.
3. Jangan menjalankan SQL destruktif.
4. Jangan mengubah RLS atau hak akses hanya untuk membuat pengujian berhasil.
5. Pengujian yang membutuhkan perubahan data hanya boleh dilakukan pada data uji dengan persetujuan pemilik.
6. Jangan mengubah konfigurasi produksi tanpa persetujuan eksplisit.
7. Jangan menampilkan data sensitif dalam laporan.
8. Jika menemukan masalah keamanan, dokumentasikan dampak dan rekomendasi tanpa mengeksploitasi sistem.

8. Aturan Pemeliharaan Checklist

- Perbarui hanya item yang benar-benar diperiksa.
- Pertahankan bukti pemeriksaan sebelumnya selama masih valid.
- Jika implementasi berubah dan bukti lama tidak lagi relevan, tandai untuk pemeriksaan ulang.
- Jangan mengubah status menjadi terverifikasi hanya karena kode sudah tersedia.
- Pisahkan hasil pemeriksaan AI dari konfirmasi pemilik proyek.
- Catat temuan yang gagal dan langkah tindak lanjutnya.
- Jangan menghapus item yang belum selesai.

9. Prinsip Akhir

Checklist ini digunakan untuk menjaga kualitas dan konsistensi pengembangan SPS.

Tidak ada fitur yang boleh dinyatakan aman, benar, dan selesai hanya berdasarkan asumsi. Setiap klaim harus didukung bukti pemeriksaan yang dapat ditelusuri.
