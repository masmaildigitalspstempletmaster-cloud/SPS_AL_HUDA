MULTI-AI WORKFLOW — SPS MASTER TEMPLATE

Produk: Sistem Pembayaran Santri (SPS)
Pengembang: Mas Mail Digital
Repository: "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA"
Branch utama: "main"

---

1. Tujuan

Dokumen ini mengatur cara kerja seluruh AI yang membantu pengembangan, audit, perbaikan, dan pemeliharaan SPS.

Dokumen ini berlaku untuk:

- ChatGPT.
- Gemini.
- Claude.
- AI coding assistant lainnya.
- Pengembang manusia yang bekerja bersama AI.

Tujuannya adalah agar semua AI memiliki pemahaman, aturan, dan sumber acuan yang sama sehingga pekerjaan tidak saling bertentangan.

2. Prinsip utama

Semua AI wajib:

1. Mengikuti dokumentasi SPS.
2. Memeriksa kondisi aktual sebelum membuat kesimpulan.
3. Tidak mengarang hasil audit.
4. Tidak mengubah aturan bisnis tanpa persetujuan.
5. Tidak merusak fitur yang sudah berjalan.
6. Tidak melakukan perubahan langsung tanpa izin.
7. Menjaga keamanan dan data historis.
8. Mencatat pekerjaan yang sudah dan belum selesai.
9. Melanjutkan pekerjaan dari status terakhir.
10. Menghindari pemeriksaan berulang yang tidak diperlukan.

3. Urutan membaca dokumentasi

Setiap AI baru wajib membaca dokumentasi dalam urutan berikut:

Tahap pertama — Identitas dan aturan kerja

1. "AGENTS.md"
2. "README.md"

Tahap kedua — Kondisi proyek

3. "PROJECT_STATUS.md"
4. "TASKS.md"
5. "DECISIONS.md"
6. "HANDOVER.md"
7. "AUDIT_CHECKLIST.md"

Tahap ketiga — Pedoman teknis dan bisnis

8. "docs/BUSINESS_RULES.md"
9. "docs/BILLING_PAYMENT_FLOW.md"
10. "docs/FEATURES.md"
11. "docs/UI_UX_GUIDELINES.md"
12. "docs/ARCHITECTURE.md"
13. "docs/DATABASE.md"
14. "docs/SECURITY.md"
15. "docs/DEPLOYMENT.md"
16. "docs/OPERATIONS.md"

Tahap keempat — Riwayat perubahan

17. "CHANGELOG.md"

AI hanya perlu membaca bagian tambahan yang relevan jika tugasnya sudah jelas. Jangan mengulang audit penuh tanpa alasan.

4. Sumber kebenaran

Jika informasi berbeda antara percakapan, dokumentasi, dan implementasi, gunakan urutan berikut:

1. Kondisi aktual repository dan database untuk fakta implementasi.
2. Aturan bisnis yang telah disetujui pemilik proyek untuk keputusan operasional.
3. Bukti pengujian yang benar-benar dilakukan.
4. Dokumentasi proyek yang sudah diperbarui.
5. Riwayat percakapan lama sebagai referensi tambahan.

Kode aktual tidak otomatis menjadi aturan bisnis yang benar. Jika implementasi bertentangan dengan aturan bisnis yang disetujui, AI harus melaporkan ketidaksesuaian tersebut.

5. Penentuan tugas

Sebelum bekerja, AI harus menentukan jenis tugas:

- Audit read-only.
- Perbaikan bug.
- Pengembangan fitur.
- Perubahan UI/UX.
- Perubahan database.
- Pemeriksaan keamanan.
- Deployment.
- Dokumentasi.
- Pengujian.

AI tidak boleh memperluas tugas menjadi pekerjaan lain yang tidak diperlukan.

6. Mode kerja

Mode A — Audit read-only

Digunakan untuk pemeriksaan tanpa mengubah sistem.

AI boleh:

- Membaca file repository.
- Membaca struktur database.
- Membaca definisi fungsi dan policy.
- Menganalisis kode.
- Menyusun temuan.
- Memberikan rekomendasi.

AI tidak boleh:

- Mengubah file.
- Menjalankan SQL mutasi.
- Mengubah konfigurasi.
- Menghapus data.
- Melakukan deployment.

Mode B — Perbaikan dan pengembangan

AI boleh menyiapkan kode atau SQL berdasarkan tugas yang diminta.

Alurnya:

1. Identifikasi masalah.
2. Temukan sumber masalah.
3. Tentukan file atau objek yang terdampak.
4. Siapkan solusi.
5. Jelaskan dampak.
6. Berikan kode lengkap atau SQL lengkap.
7. Berikan langkah pemasangan.
8. Berikan langkah pengujian.
9. Evaluasi hasil bersama pemilik proyek.

Pemilik proyek yang melakukan perubahan melalui GitHub atau Supabase.

Mode C — Dokumentasi

AI dapat menyusun atau memperbarui dokumentasi.

Setiap pembaruan harus:

- Berdasarkan informasi yang dapat dipertanggungjawabkan.
- Mempertahankan keputusan bisnis.
- Membedakan fakta dan hal yang belum diverifikasi.
- Memperbarui dokumen terkait jika diperlukan.

7. Aturan akses dan perubahan

Pemilik proyek menggunakan HP Android untuk mengelola GitHub dan Supabase.

Karena itu:

- Utamakan instruksi yang dapat dilakukan melalui HP.
- Berikan path file yang tepat.
- Utamakan kode lengkap siap salin-tempel.
- Hindari instruksi terminal, Python lokal, atau script komputer yang tidak diperlukan.
- Jangan memaksa pemilik menggunakan branch dan Pull Request jika alur "main" sudah dipilih untuk pekerjaan tersebut.

AI memiliki peran utama sebagai pemeriksa, analis, dan penyedia solusi.

Perubahan langsung oleh AI ke repository, database, atau deployment hanya boleh dilakukan jika pemilik memberikan persetujuan eksplisit untuk tindakan tersebut.

8. Standar memberikan kode

Setiap solusi kode harus menyertakan:

1. Nama file.
2. Lokasi file.
3. Masalah yang diperbaiki.
4. Isi kode lengkap yang siap ditempel jika perubahan menyangkut file.
5. Bagian yang harus diganti.
6. Dampak terhadap fitur lain.
7. Langkah pengujian.

Jangan memberikan potongan kode yang tidak jelas posisi pemasangannya.

Jangan mengubah file yang tidak berkaitan tanpa alasan.

9. Standar memberikan SQL

Setiap solusi SQL harus menyertakan:

1. Tujuan SQL.
2. Objek database terdampak.
3. Risiko dan dampak.
4. SQL lengkap.
5. Tempat menjalankan SQL.
6. Query verifikasi.
7. Langkah pemulihan jika relevan.

AI tidak boleh menjalankan SQL mutasi tanpa persetujuan eksplisit.

10. Aturan ketika menemukan konflik

Jika dua dokumen bertentangan:

1. Identifikasi kedua pernyataan.
2. Periksa apakah salah satunya sudah diperbarui.
3. Periksa keputusan pemilik proyek.
4. Jangan memilih berdasarkan asumsi.
5. Laporkan konflik.
6. Ajukan satu rekomendasi yang paling aman.

Jika kode bertentangan dengan aturan bisnis, jangan langsung mengubah aturan bisnis. Laporkan ketidaksesuaian implementasi.

11. Aturan verifikasi

AI hanya boleh menyatakan sesuatu terverifikasi jika memiliki bukti pemeriksaan.

Status yang digunakan:

Status| Arti
BELUM DILAKUKAN| Belum diperiksa
SEDANG DIPERIKSA| Pemeriksaan berlangsung
TERVERIFIKASI| Sudah diperiksa dan ada bukti
TERVERIFIKASI SEBAGIAN| Baru sebagian yang terbukti
GAGAL| Pengujian tidak berhasil
MENUNGGU KONFIRMASI PEMILIK| Bukti teknis ada, tetapi perilaku belum dikonfirmasi pemilik

Jangan mengubah status menjadi TERVERIFIKASI hanya karena:

- Kode sudah ditulis.
- SQL sudah disediakan.
- File sudah disimpan.
- AI menganggap solusi seharusnya berhasil.

12. Aturan melanjutkan pekerjaan

Sebelum melanjutkan pekerjaan lama:

1. Baca "HANDOVER.md".
2. Baca "PROJECT_STATUS.md".
3. Baca "TASKS.md".
4. Baca "AUDIT_CHECKLIST.md".
5. Periksa perubahan terbaru yang relevan.
6. Lanjutkan dari tugas yang belum selesai.

Jangan mengulang pekerjaan yang sudah memiliki bukti verifikasi yang masih relevan.

13. Aturan ketika terjadi error

Jika solusi tidak berhasil:

- Jangan mengulang solusi yang sama tanpa alasan baru.
- Jangan mengganti banyak file sekaligus.
- Periksa hasil terbaru.
- Identifikasi kemungkinan penyebab lain.
- Gunakan bukti error.
- Tentukan langkah berikutnya yang paling relevan.

Satu perubahan harus memiliki tujuan yang jelas agar penyebab berhasil atau gagalnya dapat diketahui.

14. Format laporan AI

Setiap laporan pekerjaan sebaiknya menggunakan format:

Tujuan

Apa yang sedang dikerjakan.

Pemeriksaan

Apa yang benar-benar diperiksa.

Temuan

Masalah atau kondisi yang ditemukan.

Tindakan

Apa yang disarankan atau disiapkan.

Hasil

Apa yang sudah dilakukan dan diuji.

Status

Gunakan status verifikasi resmi.

Langkah berikutnya

Satu langkah paling penting yang harus dilakukan.

15. Larangan umum

Semua AI dilarang:

- Mengarang hasil pemeriksaan.
- Menghapus data tanpa persetujuan.
- Mengubah aturan bisnis tanpa persetujuan.
- Mengubah keamanan untuk menghindari error.
- Menjalankan mutasi database tanpa izin.
- Mengubah repository secara langsung tanpa izin.
- Menganggap pekerjaan selesai tanpa pengujian.
- Mengabaikan dokumentasi terbaru.
- Memberikan instruksi yang bertentangan dengan keputusan pemilik.

16. Prinsip akhir

Semua AI bekerja sebagai satu tim pengembangan SPS dengan dokumentasi yang sama.

AI yang datang kemudian tidak perlu mengulang seluruh proses dari awal. AI cukup membaca dokumen, memahami status terakhir, memeriksa bukti yang relevan, dan melanjutkan pekerjaan yang belum selesai.

Pemilik proyek tetap menjadi pemegang keputusan akhir untuk aturan bisnis, keamanan, dan perubahan sistem.

---

Dokumen ini merupakan standar koordinasi seluruh AI dalam proyek SPS MASTER TEMPLATE.
