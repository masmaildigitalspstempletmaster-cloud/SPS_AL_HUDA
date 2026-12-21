HANDOVER — SPS MASTER TEMPLATE

1. Identitas Proyek

- Nama proyek: SPS MASTER TEMPLATE.
- Nama aplikasi: Sistem Pembayaran Santri.
- Pengembang: Mas Mail Digital.
- Lembaga saat ini: Al-Huda.
- Repository: "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA".
- Branch utama: "main".
- Deployment: GitHub Pages.
- Supabase project: "DATABASE_AL_HUDA".
- Supabase Project ID: "ctnoeyzthhemozomwimd".

2. Tujuan Dokumen

Dokumen ini menjadi panduan serah terima pekerjaan bagi AI atau pengembang yang melanjutkan SPS.

AI yang baru bergabung wajib memahami aturan proyek, keputusan pemilik, kondisi terakhir, serta pekerjaan yang masih terbuka.

Informasi historis bukan bukti kondisi teknis terbaru. Periksa repository, database, dan hasil pengujian aktual jika pekerjaan membutuhkannya.

3. Urutan Wajib Membaca Dokumentasi

Semua AI dan pengembang wajib membaca dokumentasi dengan urutan berikut:

1. "AGENTS.md" — instruksi wajib dan batasan kerja.
2. "README.md" — gambaran umum proyek dan struktur dokumentasi.
3. "PROJECT_STATUS.md" — kondisi dan status proyek terakhir.
4. "DECISIONS.md" — keputusan resmi pemilik proyek.
5. "TASKS.md" — daftar pekerjaan terbuka dan prioritas.
6. "HANDOVER.md" — konteks serah terima pekerjaan.
7. "AUDIT_CHECKLIST.md" — standar pemeriksaan dan bukti verifikasi.
8. "docs/README.md" — indeks dokumentasi teknis.
9. Dokumen teknis yang relevan dengan pekerjaan.
10. "CHANGELOG.md" — riwayat perubahan.
11. "SPS_MASTER_WORKLOG.md" — catatan historis pekerjaan jika diperlukan.
12. "PANDUAN-PENGGUNA-FINAL-V1.md" — panduan penggunaan jika pekerjaan berkaitan dengan operasional pengguna.

Jangan membaca seluruh kode atau mengulang seluruh audit tanpa kebutuhan yang jelas.

4. Kondisi Proyek dan Sumber Kebenaran

Gunakan urutan sumber kebenaran berikut:

1. Kondisi aktual repository dan database yang dapat diakses secara sah.
2. Hasil pengujian terbaru yang memiliki bukti.
3. Keputusan resmi pemilik dalam "DECISIONS.md".
4. Dokumentasi proyek yang telah dicocokkan dengan implementasi.
5. Worklog dan percakapan lama sebagai konteks historis.

Jika menemukan pertentangan antara dokumentasi dan implementasi:

- Jangan menebak.
- Catat bagian yang bertentangan.
- Periksa bukti yang tersedia.
- Jangan mengubah aturan bisnis tanpa persetujuan pemilik.

5. Ringkasan Aturan Bisnis SPS

Tagihan

- Tagihan merupakan kewajiban pembayaran.
- Transaksi merupakan uang yang benar-benar diterima.
- Tidak boleh ada tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.
- Perubahan nominal jenis pembayaran berlaku untuk tagihan baru.
- Tagihan lama mempertahankan snapshot nominalnya.
- Halaman Tagihan menampilkan kewajiban yang sudah jatuh tempo sampai hari ini.
- Tagihan masa depan tidak ditampilkan sebagai tunggakan.
- Tanggal wajib bayar bulanan dapat ditentukan Admin.

Keringanan

- Mendukung nominal rupiah dan persentase sesuai jenis yang diterapkan.
- Keringanan hanya berlaku untuk jenis pembayaran yang dipilih.
- Prorata tanggal mulai santri diterapkan.
- Perhitungan prorata menggunakan hari kalender secara inklusif.
- Nilai keringanan tidak boleh melebihi nominal tagihan.
- Aturan keringanan yang bertumpang tindih harus dicegah.
- Perubahan aturan tidak otomatis mengubah snapshot tagihan lama.
- Pembebasan penuh bukan pendapatan pembayaran.

Pembayaran

- Mendukung pembayaran sebagian.
- Mendukung alokasi pembayaran ke beberapa tagihan.
- Koreksi dan pembatalan mempertahankan riwayat audit.
- Status tagihan harus konsisten dengan transaksi dan alokasinya.

Data Santri

- Data santri tidak dihapus hanya karena lulus, keluar, atau tidak aktif.
- Riwayat tagihan dan transaksi harus tetap dapat ditelusuri.

Rincian lengkap terdapat di "docs/BUSINESS_RULES.md" dan "docs/BILLING_PAYMENT_FLOW.md".

6. Ringkasan Implementasi Historis

Bagian ini merupakan konteks pekerjaan yang pernah dilaporkan, bukan pernyataan bahwa seluruh implementasi sudah diverifikasi ulang.

6.1 Autentikasi

Fitur yang pernah diuji dan dilaporkan berjalan:

- Login menggunakan username dan password.
- Username bersifat case-sensitive.
- Pemulihan username menggunakan OTP.
- Pemulihan password melalui email.
- Penggantian password membutuhkan verifikasi password lama.
- Penggantian email membutuhkan konfirmasi email.
- Pemilihan role saat login.
- Kontrol untuk menampilkan atau menyembunyikan password.

6.2 Email dan keamanan

- SMTP Supabase pernah dikonfigurasi menggunakan Brevo.
- Domain pengiriman: "masmaildigital.my.id".
- Pengirim: "noreply@masmaildigital.my.id".
- Leaked Password Protection dilaporkan telah diaktifkan oleh pemilik proyek.
- RLS dan hak akses ketiga role pernah diperiksa.

Verifikasi keamanan terbaru tetap mengacu pada "docs/SECURITY.md" dan "AUDIT_CHECKLIST.md".

6.3 Tagihan dan keringanan

Migrasi yang pernah dilaporkan diterapkan:

"sps_concession_prorata_and_bill_snapshots"

Fungsi yang pernah dilaporkan berkaitan dengan implementasi:

- "validate_student_payment_concession()"
- "apply_student_payment_concession_to_bill()"
- "private.generate_monthly_bills_core()"

Jangan menganggap fungsi dan migrasi tersebut masih sesuai tanpa pemeriksaan jika pekerjaan menyentuh bagian ini.

7. Riwayat Masalah Daftar Santri

Pernah terjadi masalah ketika halaman Daftar Santri terus menampilkan:

"Memuat data santri..."

Masalah berkaitan dengan inisialisasi JavaScript pada:

- "assets/js/students-integration.js"
- "assets/js/app.js"

Pemilik proyek melakukan perbaikan pada integrasi santri dan fungsi "announcePage(page)".

Hasil terakhir yang dilaporkan: data santri kembali muncul.

Instruksi:

1. Jangan menganggap masalah lama masih terjadi.
2. Jangan mengubah "app.js" tanpa alasan teknis.
3. Jika masalah serupa muncul, cari sumber error berdasarkan bukti terbaru.
4. Jangan mengulang perbaikan yang sudah berhasil tanpa kebutuhan.

8. Cara Bekerja dengan Pemilik Proyek

Pemilik proyek menggunakan Android dengan keyboard dan mouse Bluetooth untuk mengelola GitHub dan Supabase.

Instruksi pekerjaan harus praktis dan dapat dilakukan melalui perangkat mobile.

Ketentuan:

1. Gabungkan beberapa langkah yang saling berkaitan dalam satu balasan.
2. Berikan instruksi lengkap, jelas, dan berurutan.
3. Hindari konfirmasi berulang dan pemeriksaan yang tidak diperlukan.
4. Jangan meminta informasi yang sudah tersedia dalam dokumentasi.
5. Berikan lokasi file secara tepat.
6. Jika mengganti file, berikan isi lengkap yang siap ditempel.
7. Jika memberikan SQL, berikan SQL lengkap dan lokasi eksekusinya.
8. Jangan meminta penggunaan terminal, Python lokal, atau komputer.
9. Jangan melakukan perubahan langsung ke GitHub atau Supabase tanpa izin eksplisit.
10. Jangan meminta screenshot jika informasi dapat diperiksa melalui cara lain.
11. Setelah pemilik melaporkan hasil, lanjutkan ke tahap berikutnya berdasarkan hasil tersebut.
12. Pisahkan langkah hanya jika diperlukan untuk menjaga keamanan, menghindari konflik, atau memverifikasi hasil penting.

9. Prosedur Melanjutkan Pekerjaan

Sebelum mengerjakan tugas:

1. Pahami instruksi "AGENTS.md".
2. Periksa status dan pekerjaan terbuka.
3. Periksa keputusan terkait di "DECISIONS.md".
4. Periksa bukti pada "AUDIT_CHECKLIST.md".
5. Tentukan file, fungsi, tabel, atau konfigurasi yang relevan.
6. Periksa implementasi aktual jika diperlukan.
7. Tentukan penyebab masalah berdasarkan bukti.
8. Usulkan perubahan sekecil mungkin.
9. Jelaskan risiko dan dampak perubahan.
10. Berikan cara pengujian yang jelas.
11. Perbarui dokumentasi yang terdampak setelah pekerjaan selesai.

10. Format Laporan Serah Terima

Setiap pekerjaan yang belum selesai harus dilaporkan dengan format berikut:

Pekerjaan

Nama pekerjaan yang sedang dilakukan.

Kondisi Terakhir

Kondisi sistem berdasarkan pemeriksaan atau pengujian terakhir.

File atau Database Terkait

Lokasi file, tabel, fungsi, atau konfigurasi yang relevan.

Perubahan yang Sudah Dilakukan

Perubahan yang benar-benar sudah dilakukan.

Hasil Pengujian

Hasil pengujian dan bukti yang tersedia.

Masalah yang Belum Selesai

Daftar masalah yang masih ditemukan.

Langkah Selanjutnya

Satu langkah lanjutan yang paling tepat.

Risiko

Dampak yang perlu diperhatikan sebelum melanjutkan.

11. Prinsip Serah Terima

AI penerus tidak harus mengulang seluruh audit proyek.

Manfaatkan dokumentasi dan bukti yang masih valid.

Pemeriksaan ulang hanya dilakukan pada bagian yang:

- Belum memiliki bukti.
- Memiliki informasi yang bertentangan.
- Mengalami perubahan sejak pemeriksaan terakhir.
- Berkaitan langsung dengan masalah yang sedang dikerjakan.
- Berisiko jika hanya mengandalkan informasi lama.

Tujuan utama adalah memastikan pekerjaan SPS dapat dilanjutkan secara konsisten, aman, terarah, dan efisien oleh AI atau pengembang berikutnya.

---

Pemilik proyek: Mas Mail Digital
Proyek: SPS MASTER TEMPLATE — Al-Huda
Dokumen: Pedoman serah terima pekerjaan
