DECISIONS — SPS MASTER TEMPLATE

Dokumen ini mencatat keputusan resmi terkait bisnis, arsitektur, keamanan, pengembangan, dan operasional SPS.

Semua AI dan pengembang wajib membaca dokumen ini sebelum mengusulkan perubahan yang dapat memengaruhi keputusan yang sudah ditetapkan.

1. Status Keputusan

Gunakan status berikut:

- "DISETUJUI": keputusan sudah ditetapkan pemilik proyek.
- "MENUNGGU": masih membutuhkan keputusan pemilik proyek.
- "DIEVALUASI": keputusan sedang ditinjau ulang.
- "DIGANTI": keputusan lama sudah digantikan keputusan baru.

AI tidak boleh mengubah keputusan "DISETUJUI" tanpa persetujuan pemilik proyek.

2. Keputusan Identitas dan Arsitektur

ID| Keputusan| Status
DEC-001| Produk bernama SPS MASTER TEMPLATE — Sistem Pembayaran Santri.| DISETUJUI
DEC-002| Identitas pengembang adalah Mas Mail Digital.| DISETUJUI
DEC-003| Repository aktif klien Al-Huda adalah "SPS_AL_HUDA".| DISETUJUI
DEC-004| Branch utama pengembangan dan deployment adalah "main".| DISETUJUI
DEC-005| Setiap lembaga pelanggan nantinya menggunakan repository GitHub dan project Supabase terpisah.| DISETUJUI
DEC-006| Pengembangan SPS harus mempertimbangkan penggunaan ulang template untuk lembaga lain.| DISETUJUI

3. Keputusan Aturan Bisnis Keuangan

ID| Keputusan| Status
DEC-007| Tagihan merupakan kewajiban pembayaran santri, sedangkan transaksi merupakan uang yang benar-benar diterima.| DISETUJUI
DEC-008| Perubahan nominal jenis pembayaran hanya berlaku untuk tagihan baru. Tagihan lama mempertahankan snapshot nominalnya.| DISETUJUI
DEC-009| Tidak boleh ada tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.| DISETUJUI
DEC-010| Halaman Tagihan menampilkan kewajiban yang sudah jatuh tempo sampai tanggal hari ini, bukan tagihan masa depan.| DISETUJUI
DEC-011| Tanggal wajib bayar bulanan dapat ditentukan dan diubah oleh Admin sesuai kebijakan lembaga.| DISETUJUI
DEC-012| Perhitungan prorata santri baru mengikuti tanggal mulai santri.| DISETUJUI
DEC-013| Perhitungan prorata menggunakan jumlah hari kalender secara inklusif sesuai implementasi database.| DISETUJUI
DEC-014| Keringanan hanya berlaku untuk jenis pembayaran yang dipilih dalam aturan keringanan.| DISETUJUI
DEC-015| Keringanan dapat menggunakan nominal rupiah atau persentase sesuai jenis yang didukung sistem.| DISETUJUI
DEC-016| Nilai keringanan tidak boleh melebihi nominal tagihan.| DISETUJUI
DEC-017| Tagihan lama tidak boleh dihitung ulang otomatis ketika aturan keringanan berubah.| DISETUJUI
DEC-018| Sistem mendukung pembayaran sebagian dan alokasi pembayaran ke beberapa tagihan.| DISETUJUI
DEC-019| Pembatalan atau koreksi transaksi harus mempertahankan riwayat audit.| DISETUJUI
DEC-020| Tagihan yang dibebaskan sepenuhnya tidak boleh dihitung sebagai pendapatan pembayaran.| DISETUJUI

4. Keputusan Data Santri

ID| Keputusan| Status
DEC-021| Data santri tidak dihapus hanya karena santri tidak aktif, lulus, atau keluar.| DISETUJUI
DEC-022| Status santri harus dipertahankan agar riwayat tagihan dan transaksi tetap dapat ditelusuri.| DISETUJUI
DEC-023| Riwayat keuangan santri harus tetap dapat diperiksa sesuai hak akses pengguna.| DISETUJUI

5. Keputusan Hak Akses

ID| Keputusan| Status
DEC-024| Admin mengelola pengguna, santri, jenis pembayaran, keringanan, dan pengaturan sistem.| DISETUJUI
DEC-025| Pimpinan memiliki akses pemantauan dashboard, transaksi, keringanan, dan laporan sesuai hak aksesnya.| DISETUJUI
DEC-026| Petugas berfokus pada pencatatan pembayaran sesuai hak aksesnya.| DISETUJUI
DEC-027| Hak akses harus diterapkan di frontend dan database, bukan hanya dengan menyembunyikan menu.| DISETUJUI

6. Keputusan Keamanan

ID| Keputusan| Status
DEC-028| Row Level Security (RLS) wajib diterapkan sesuai kebutuhan setiap tabel.| DISETUJUI
DEC-029| Kredensial rahasia tidak boleh ditanamkan dalam kode frontend.| DISETUJUI
DEC-030| Perubahan data sensitif harus mengikuti validasi hak akses dan aturan keamanan.| DISETUJUI
DEC-031| Perubahan keamanan tidak boleh dilakukan dengan menonaktifkan perlindungan yang sudah berjalan tanpa alasan dan persetujuan.| DISETUJUI
DEC-032| Penghapusan data penting harus didahului pemeriksaan dampak dan persetujuan pemilik proyek.| DISETUJUI

7. Keputusan Workflow Pengembangan

ID| Keputusan| Status
DEC-033| Dokumentasi proyek menjadi pedoman utama bagi semua AI dan pengembang.| DISETUJUI
DEC-034| AI wajib membaca "AGENTS.md", "PROJECT_STATUS.md", dan dokumentasi relevan sebelum bekerja.| DISETUJUI
DEC-035| Audit dilakukan sebelum perubahan kode atau database jika diperlukan untuk memastikan sumber masalah.| DISETUJUI
DEC-036| AI tidak boleh mengklaim perubahan berhasil sebelum tersedia bukti pengujian.| DISETUJUI
DEC-037| Perubahan harus menjaga fitur yang sudah berjalan dan menghindari regresi.| DISETUJUI
DEC-038| Perubahan database harus mempertimbangkan data lama, relasi, RLS, dan fungsi terkait.| DISETUJUI
DEC-039| Perubahan berisiko atau destruktif membutuhkan persetujuan eksplisit pemilik proyek.| DISETUJUI
DEC-040| Dokumentasi harus diperbarui ketika keputusan atau implementasi penting berubah.| DISETUJUI

8. Keputusan Cara Kerja AI

1. AI harus bekerja berdasarkan kondisi repository dan database terbaru, bukan asumsi.
2. AI tidak boleh mengarang nama file, fungsi, tabel, kolom, atau struktur database.
3. AI harus membedakan fakta yang sudah diverifikasi, informasi dari dokumentasi, dan dugaan.
4. AI harus memberikan lokasi file dan bagian kode yang jelas ketika memberikan instruksi perubahan.
5. Jika perlu mengganti file, AI harus memberikan isi lengkap file yang siap ditempel.
6. AI tidak boleh melakukan perubahan langsung ke GitHub atau Supabase tanpa izin eksplisit pemilik proyek.
7. AI harus mengikuti aturan satu langkah kerja yang jelas dan mudah dilakukan pemilik proyek.
8. AI wajib memeriksa dampak perubahan terhadap role Admin, Pimpinan, dan Petugas.
9. AI harus mempertahankan kompatibilitas mobile.
10. AI tidak boleh menghapus fitur atau data hanya untuk menghilangkan error tanpa pemeriksaan dampak.

9. Riwayat Perubahan Keputusan

Setiap keputusan baru atau perubahan keputusan harus dicatat di sini.

Tanggal| ID Keputusan| Perubahan| Alasan| Persetujuan
22-12-2026| DEC-001 s.d. DEC-040| Konsolidasi keputusan bisnis dan pengembangan SPS.| Menyatukan pedoman resmi untuk semua AI dan pengembang.| Pemilik proyek

10. Aturan Penambahan Keputusan

Ketika keputusan baru dibuat:

1. Berikan ID berikutnya secara berurutan.
2. Tuliskan keputusan secara jelas dan tidak ambigu.
3. Catat alasan dan dampaknya jika diperlukan.
4. Pastikan keputusan mendapat persetujuan pemilik proyek.
5. Perbarui dokumen lain yang terdampak.
6. Jangan menghapus riwayat keputusan sebelumnya.

Prinsip utama: keputusan yang sudah disetujui menjadi pedoman resmi sampai pemilik proyek menyetujui perubahan baru.
