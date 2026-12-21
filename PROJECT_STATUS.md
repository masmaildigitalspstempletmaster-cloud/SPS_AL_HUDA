PROJECT STATUS — SPS MASTER TEMPLATE

Tanggal pembaruan dokumentasi: 22 Desember 2026
Produk: SPS MASTER TEMPLATE — Sistem Pembayaran Santri
Pengembang: Mas Mail Digital
Konteks implementasi: Al-Huda

---

1. Identitas Repository dan Infrastruktur

Komponen| Informasi
Repository GitHub| "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA"
Branch utama| "main"
Deployment| GitHub Pages
URL aplikasi| https://masmaildigitalspstempletmaster-cloud.github.io/SPS_AL_HUDA/
Supabase Project| "DATABASE_AL_HUDA"
Supabase Project ID| "ctnoeyzthhemozomwimd"

Informasi di atas merupakan identitas proyek yang digunakan dalam pengembangan. Kondisi deployment dan koneksi terbaru harus diperiksa jika pekerjaan berkaitan dengannya.

2. Tujuan Sistem

SPS merupakan aplikasi pengelolaan pembayaran santri yang mencakup:

- Manajemen data santri.
- Manajemen pengguna dan hak akses.
- Pengaturan jenis pembayaran.
- Pembuatan dan pengelolaan tagihan.
- Pengelolaan keringanan.
- Pencatatan transaksi pembayaran.
- Pengelolaan kas.
- Dashboard dan laporan keuangan.
- Riwayat pembayaran dan kewajiban santri.

Sistem harus menjaga konsistensi antara tagihan, transaksi, keringanan, dan laporan.

3. Role Pengguna

Admin

Memiliki kewenangan pengelolaan sistem sesuai hak akses:

- Mengelola santri.
- Mengelola petugas.
- Mengelola jenis pembayaran.
- Mengelola keringanan.
- Mengelola pengaturan sistem.
- Mengakses laporan dan informasi administrasi.

Pimpinan

Memiliki akses pemantauan sesuai hak akses:

- Dashboard.
- Data dan informasi santri.
- Informasi keringanan.
- Transaksi.
- Laporan keuangan.

Petugas

Berfokus pada operasional pembayaran:

- Melihat data santri sesuai kewenangan.
- Melihat tagihan yang perlu dibayar.
- Mencatat pembayaran.
- Melihat informasi transaksi sesuai hak akses.

Hak akses wajib dilindungi melalui frontend dan database.

4. Kondisi Fitur Berdasarkan Riwayat Pekerjaan

Bagian ini mencatat kondisi yang pernah dilaporkan. Status teknis terbaru tetap harus mengacu pada bukti pemeriksaan.

Area| Kondisi terakhir yang dilaporkan
Login username/password| Pernah berhasil diuji
Pemulihan username OTP| Pernah berhasil diuji
Pemulihan password| Pernah berhasil diuji
Penggantian password| Pernah berhasil diuji
Penggantian email| Pernah berhasil diuji
Pemilihan role login| Pernah diterapkan dan diuji
Kontrol password| Pernah diterapkan
RLS dan pembatasan akses| Pernah diperiksa
SMTP Brevo| Pernah berhasil dikonfigurasi
Perlindungan password bocor| Pemilik proyek melaporkan sudah diaktifkan
Data Santri| Pemilik proyek mengonfirmasi kembali muncul setelah perbaikan
Tagihan dan keringanan| Pernah dikembangkan dan diuji pada beberapa kasus
Dashboard dan laporan| Perlu mengikuti pemeriksaan implementasi terbaru

Penting: riwayat pengujian bukan jaminan bahwa semua fitur masih berjalan sempurna setelah perubahan berikutnya.

5. Aturan Bisnis yang Telah Disepakati

Tagihan

- Tagihan adalah kewajiban pembayaran.
- Transaksi adalah uang yang diterima.
- Tidak boleh ada tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.
- Tagihan lama mempertahankan snapshot nominalnya.
- Perubahan nominal jenis pembayaran berlaku untuk tagihan baru.
- Halaman Tagihan menampilkan kewajiban yang sudah jatuh tempo sampai hari ini.
- Tagihan masa depan tidak ditampilkan sebagai tunggakan.
- Tanggal wajib bayar bulanan ditentukan oleh Admin.

Keringanan

- Mendukung nominal rupiah dan persentase sesuai jenis yang tersedia.
- Keringanan hanya berlaku pada jenis pembayaran yang dipilih.
- Mendukung prorata berdasarkan tanggal mulai santri.
- Prorata menggunakan hari kalender secara inklusif.
- Nilai keringanan dibatasi sebesar nominal tagihan.
- Aturan keringanan yang bertumpang tindih harus dicegah.
- Perubahan aturan tidak otomatis mengubah snapshot tagihan lama.
- Pembebasan penuh bukan pendapatan pembayaran.

Pembayaran

- Mendukung pembayaran sebagian.
- Mendukung alokasi pembayaran ke beberapa tagihan.
- Koreksi dan pembatalan harus mempertahankan riwayat audit.
- Status tagihan harus konsisten dengan transaksi dan alokasinya.

Data Santri

- Santri tidak dihapus hanya karena lulus, keluar, atau tidak aktif.
- Riwayat keuangan harus tetap dapat ditelusuri.

6. Riwayat Masalah Penting

6.1 Masalah Daftar Santri

Pernah terjadi kondisi halaman Daftar Santri terus menampilkan:

"Memuat data santri..."

Masalah berkaitan dengan inisialisasi JavaScript pada integrasi santri dan fungsi "announcePage(page)" di "assets/js/app.js".

Pemilik proyek melakukan perubahan pada:

- "assets/js/students-integration.js"
- "assets/js/app.js"

Hasil terakhir yang dilaporkan: data santri kembali muncul.

Status: DILAPORKAN SELESAI OLEH PEMILIK PROYEK.

Jangan mengulang perbaikan tersebut tanpa bukti bahwa masalah muncul kembali.

7. Status Dokumentasi

Dokumen berikut telah disusun atau diperbarui dalam rangka konsolidasi dokumentasi:

- "AGENTS.md"
- "README.md"
- "PROJECT_STATUS.md"
- "TASKS.md"
- "DECISIONS.md"
- "HANDOVER.md"
- "CHANGELOG.md"
- "AUDIT_CHECKLIST.md"
- "SPS_MASTER_WORKLOG.md"
- "PANDUAN-PENGGUNA-FINAL-V1.md"
- "docs/README.md"
- "docs/BUSINESS_RULES.md"
- "docs/BILLING_PAYMENT_FLOW.md"
- "docs/UI_UX_GUIDELINES.md"
- "docs/FEATURES.md"
- "docs/ARCHITECTURE.md"
- "docs/DATABASE.md"
- "docs/SECURITY.md"
- "docs/DEPLOYMENT.md"
- "docs/OPERATIONS.md"
- "docs/MULTI_AI_WORKFLOW.md"

Dokumen di atas telah disusun atau diperbarui sebagai bagian dari konsolidasi dokumentasi. Penyebutan dalam daftar ini tidak berarti seluruh implementasinya telah diverifikasi.

Status konsolidasi dokumentasi:

- Penyusunan dan pembaruan dokumen: telah dilakukan.
- Pemeriksaan konsistensi: masih berlangsung.
- Verifikasi kesesuaian dengan implementasi aktual: dilakukan melalui audit teknis berikutnya.

Pemeriksaan akhir konsistensi seluruh dokumen masih harus dilakukan.

8. Pekerjaan yang Masih Perlu Dilakukan

Daftar berikut adalah ruang lingkup pekerjaan lanjutan, bukan klaim bahwa seluruh item sedang mengalami masalah.

1. Melakukan pemeriksaan konsistensi seluruh dokumentasi.
2. Memastikan struktur repository sesuai dokumentasi arsitektur.
3. Memeriksa kembali struktur tabel, relasi, dan fungsi database.
4. Memeriksa penerapan RLS untuk setiap tabel yang relevan.
5. Memastikan hak akses ketiga role sesuai aturan bisnis.
6. Memastikan proses pembuatan tagihan berjalan sesuai periode dan tanggal jatuh tempo.
7. Memastikan prorata dan keringanan diterapkan dengan benar.
8. Memastikan snapshot tagihan lama tidak berubah.
9. Memastikan pembayaran sebagian dan alokasi transaksi konsisten.
10. Memastikan pembatalan dan koreksi transaksi mempertahankan audit.
11. Memastikan laporan menggunakan perhitungan yang sama dengan sumber transaksi.
12. Memeriksa performa halaman Data Santri.
13. Menguji tampilan dan operasional melalui perangkat mobile.
14. Memeriksa backup dan prosedur pemulihan.
15. Mempersiapkan arsitektur template untuk lembaga pelanggan berikutnya.

9. Aturan Penentuan Status Pekerjaan

Gunakan status berikut:

- "BELUM DIPERIKSA"
- "SEDANG DIPERIKSA"
- "TERVERIFIKASI"
- "TERVERIFIKASI SEBAGIAN"
- "GAGAL"
- "MENUNGGU KONFIRMASI PEMILIK"

AI wajib membedakan:

- Kode sudah tersedia.
- Kode sudah ditempel oleh pemilik proyek.
- SQL sudah dijalankan.
- Fitur sudah diuji.
- Hasil sudah diverifikasi.
- Pemilik proyek sudah mengonfirmasi hasil.

Semua hal tersebut merupakan tingkat bukti yang berbeda.

Jangan menandai fitur sebagai terverifikasi hanya karena kode atau SQL sudah tersedia.

10. Instruksi untuk AI Berikutnya

Sebelum memulai pekerjaan:

1. Baca "AGENTS.md".
2. Baca dokumentasi yang relevan.
3. Baca "DECISIONS.md".
4. Baca "AUDIT_CHECKLIST.md".
5. Periksa status dan bukti pekerjaan terakhir.
6. Tentukan masalah yang benar-benar perlu ditangani.
7. Jangan mengulang audit yang masih valid.
8. Jangan mengubah fitur yang sudah berjalan tanpa alasan teknis.
9. Berikan instruksi praktis yang bisa dilakukan melalui Android.
10. Setelah pekerjaan selesai, perbarui status dan dokumentasi terkait.

11. Prinsip Utama Proyek

SPS harus dikembangkan dengan menjaga:

- Keamanan data.
- Ketepatan perhitungan keuangan.
- Konsistensi database.
- Kejelasan hak akses.
- Stabilitas fitur yang sudah berjalan.
- Kenyamanan penggunaan melalui mobile.
- Kemudahan pemeliharaan.
- Kemampuan digunakan kembali untuk lembaga lain.

Status proyek tidak ditentukan berdasarkan banyaknya fitur atau dokumentasi, tetapi berdasarkan implementasi nyata dan hasil verifikasi yang dapat dipertanggungjawabkan.
