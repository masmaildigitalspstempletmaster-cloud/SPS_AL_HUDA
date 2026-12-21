HANDOVER — SPS MASTER TEMPLATE

1. Identitas Proyek

- Nama proyek: SPS MASTER TEMPLATE
- Nama aplikasi: Sistem Pembayaran Santri
- Pengembang: Mas Mail Digital
- Lembaga yang sedang menjadi konteks pengembangan: Al-Huda
- Repository: "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA"
- Branch utama: "main"
- Deployment: GitHub Pages
- Supabase project: "DATABASE_AL_HUDA"
- Supabase Project ID: "ctnoeyzthhemozomwimd"

2. Tujuan Dokumen

Dokumen ini digunakan sebagai titik serah terima pekerjaan untuk AI atau pengembang yang melanjutkan SPS.

AI yang baru bergabung wajib membaca dokumen ini bersama dokumentasi utama sebelum melakukan perubahan.

Jangan menganggap seluruh informasi historis di dokumen ini sebagai kondisi teknis terbaru. Kondisi repository dan database harus diperiksa jika pekerjaan membutuhkannya.

3. Dokumentasi Wajib Dibaca

Urutan awal membaca dokumentasi:

1. "AGENTS.md" — aturan utama bagi AI.
2. "README.md" — gambaran umum proyek.
3. "PROJECT_STATUS.md" — kondisi dan status proyek.
4. "docs/README.md" — indeks dokumentasi.
5. "docs/ARCHITECTURE.md" — arsitektur aplikasi.
6. "docs/BUSINESS_RULES.md" — aturan bisnis.
7. "docs/BILLING_PAYMENT_FLOW.md" — alur tagihan dan pembayaran.
8. "docs/DATABASE.md" — struktur dan hubungan database.
9. "docs/SECURITY.md" — keamanan dan hak akses.
10. "docs/UI_UX_GUIDELINES.md" — pedoman tampilan.
11. "docs/FEATURES.md" — daftar fitur.
12. "docs/DEPLOYMENT.md" — deployment.
13. "docs/OPERATIONS.md" — operasional.
14. "docs/MULTI_AI_WORKFLOW.md" — workflow lintas AI.
15. "AUDIT_CHECKLIST.md" — bukti pemeriksaan.
16. "DECISIONS.md" — keputusan resmi.
17. "TASKS.md" — pekerjaan yang direncanakan.
18. "CHANGELOG.md" — riwayat perubahan.

Baca dokumen tambahan yang berkaitan langsung dengan pekerjaan.

4. Kondisi Pekerjaan yang Pernah Dilakukan

Berikut konteks historis yang perlu diketahui:

4.1 Dokumentasi

Dokumentasi pengembangan multi-AI pernah digabungkan ke branch "main" melalui PR #1.

Merge commit yang pernah dilaporkan:

"c057e50d48c01de430d1fbd74e577b232cbdcf25"

Status commit dan isi repository harus diperiksa kembali jika diperlukan.

4.2 Autentikasi

Fitur yang pernah diuji dan dilaporkan berjalan:

- Login menggunakan username dan password.
- Username bersifat case-sensitive.
- Pemulihan username menggunakan OTP.
- Pemulihan password melalui email.
- Penggantian password dengan verifikasi password lama.
- Penggantian email dengan konfirmasi email.
- Pemilihan role saat login.
- Tombol untuk menampilkan atau menyembunyikan password.

4.3 Keamanan

Pernah dilakukan pemeriksaan terhadap:

- RLS.
- Hak akses Admin, Pimpinan, dan Petugas.
- Edge Function autentikasi.
- CORS dan origin frontend.
- Hak akses tabel.
- Perlindungan password bocor.

Informasi tersebut adalah riwayat pekerjaan, bukan pengganti verifikasi keamanan terbaru.

4.4 Tagihan dan Keringanan

Pernah dilakukan pengembangan terhadap:

- Keringanan nominal rupiah.
- Keringanan persentase.
- Pembebasan penuh.
- Perhitungan prorata.
- Snapshot tagihan.
- Pencegahan aturan keringanan tumpang tindih.
- Pencegahan tagihan ganda.

Migrasi yang pernah dilaporkan:

"sps_concession_prorata_and_bill_snapshots"

Fungsi yang pernah dilaporkan berkaitan dengan implementasi:

- "validate_student_payment_concession()"
- "apply_student_payment_concession_to_bill()"
- "private.generate_monthly_bills_core()"

Jangan menganggap seluruh implementasi tersebut masih sesuai atau bebas masalah tanpa pemeriksaan apabila pekerjaan menyentuh bagian ini.

5. Riwayat Masalah Daftar Santri

Pernah terjadi masalah ketika halaman Daftar Santri terus menampilkan:

Memuat data santri...

Masalah ditemukan berkaitan dengan proses inisialisasi JavaScript pada integrasi santri dan fungsi "announcePage(page)" di "assets/js/app.js".

Pemilik proyek kemudian melakukan perubahan pada:

- "assets/js/students-integration.js"
- "assets/js/app.js"

Setelah perubahan tersebut, pemilik proyek mengonfirmasi bahwa data santri kembali muncul.

Instruksi penting:

- Jangan membuka kembali perbaikan yang sudah berhasil tanpa alasan teknis.
- Jangan mengubah "app.js" secara sembarangan.
- Jika masalah serupa muncul, cari sumber error berdasarkan bukti terbaru.
- Jangan menganggap masalah lama masih aktif.

6. Cara Bekerja dengan Pemilik Proyek

Pemilik proyek menggunakan Android untuk mengelola GitHub dan Supabase.

Karena itu, instruksi harus praktis dan dapat dilakukan melalui perangkat mobile.

Ketentuan:

1. Berikan satu langkah kerja utama dalam satu balasan.
2. Hindari pemeriksaan yang tidak diperlukan.
3. Jangan meminta pemilik proyek mengulang informasi yang sudah tersedia.
4. Berikan lokasi file secara tepat.
5. Jika mengganti file, berikan kode lengkap.
6. Jika menjalankan SQL, berikan SQL lengkap dan jelaskan lokasi eksekusinya.
7. Jangan meminta penggunaan terminal atau komputer.
8. Jangan melakukan perubahan langsung ke GitHub atau Supabase tanpa izin eksplisit.
9. Jangan meminta screenshot jika informasi yang diperlukan dapat diperiksa melalui cara lain.
10. Setelah pemilik proyek melaporkan hasil, tentukan langkah berikutnya berdasarkan hasil tersebut.

7. Aturan Sebelum Melanjutkan Pekerjaan

Sebelum mengerjakan tugas:

1. Baca dokumentasi wajib.
2. Periksa status pekerjaan terbaru.
3. Periksa "AUDIT_CHECKLIST.md" untuk mengetahui bagian yang sudah dan belum diverifikasi.
4. Periksa "DECISIONS.md" untuk memastikan tidak melanggar keputusan.
5. Periksa kode atau database yang relevan jika diperlukan.
6. Tentukan sumber masalah atau tujuan perubahan.
7. Buat perubahan sekecil mungkin tanpa merusak fitur lain.
8. Berikan langkah pengujian yang jelas.
9. Perbarui dokumentasi setelah pekerjaan selesai.

8. Format Laporan Serah Terima

Setiap pekerjaan yang belum selesai harus dilaporkan dengan format:

Pekerjaan

Nama pekerjaan yang sedang dilakukan.

Kondisi Terakhir

Kondisi sistem berdasarkan hasil pemeriksaan atau pengujian terakhir.

File atau Database Terkait

Daftar lokasi file, tabel, fungsi, atau konfigurasi yang relevan.

Perubahan yang Sudah Dilakukan

Perubahan yang benar-benar sudah dilakukan.

Hasil Pengujian

Hasil pengujian beserta bukti yang tersedia.

Masalah yang Belum Selesai

Daftar masalah yang masih ditemukan.

Langkah Selanjutnya

Satu langkah lanjutan yang paling tepat.

Risiko

Dampak yang perlu diperhatikan sebelum melanjutkan.

9. Prinsip Serah Terima

AI yang mengambil alih pekerjaan tidak harus mengulang seluruh audit proyek.

AI harus memanfaatkan dokumentasi dan bukti pemeriksaan yang masih valid.

Pemeriksaan ulang hanya dilakukan pada bagian yang:

- Belum memiliki bukti.
- Memiliki informasi yang bertentangan.
- Mengalami perubahan sejak pemeriksaan terakhir.
- Berkaitan langsung dengan masalah yang sedang dikerjakan.
- Berisiko jika hanya mengandalkan informasi lama.

Tujuan utama: pekerjaan SPS harus dapat dilanjutkan secara konsisten, aman, terarah, dan efisien oleh AI atau pengembang berikutnya.
