SPS Al-Huda — Sistem Pembayaran Santri

Repository ini berisi aplikasi SPS (Sistem Pembayaran Santri) Al-Huda yang dikembangkan oleh Mas Mail Digital.

Dokumentasi repository menjadi pedoman utama bagi seluruh AI dan pengembang. Semua pekerjaan wajib mengikuti aturan pada "AGENTS.md", keputusan pada "DECISIONS.md", serta status dan bukti pemeriksaan terbaru.

1. Identitas dan Deployment

- Produk: SPS MASTER TEMPLATE — Sistem Pembayaran Santri.
- Pengembang: Mas Mail Digital.
- Lembaga saat ini: Al-Huda.
- Repository: "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA".
- Branch utama: "main".
- Hosting: GitHub Pages.
- Supabase project: "DATABASE_AL_HUDA".
- Supabase Project ID: "ctnoeyzthhemozomwimd".

URL aplikasi:
https://masmaildigitalspstempletmaster-cloud.github.io/SPS_AL_HUDA/

2. Teknologi

Teknologi utama yang digunakan:

- Frontend: HTML, CSS, dan JavaScript.
- Backend: Supabase.
- Database: PostgreSQL.
- Client SDK: Supabase JavaScript SDK v2.
- Server-side: Supabase Edge Functions.
- Hosting frontend: GitHub Pages.

Periksa implementasi aktual sebelum menambahkan teknologi, dependensi, atau sistem build baru.

3. Struktur Dokumentasi

Dokumentasi proyek dibagi berdasarkan tanggung jawab:

Dokumen utama di root repository

- "AGENTS.md" — instruksi wajib untuk semua AI dan pengembang.
- "README.md" — gambaran umum proyek.
- "PROJECT_STATUS.md" — kondisi dan status proyek.
- "TASKS.md" — daftar pekerjaan lanjutan.
- "DECISIONS.md" — keputusan resmi pemilik proyek.
- "HANDOVER.md" — panduan serah terima pekerjaan.
- "CHANGELOG.md" — riwayat perubahan.
- "AUDIT_CHECKLIST.md" — daftar pemeriksaan dan bukti verifikasi.
- "SPS_MASTER_WORKLOG.md" — catatan pekerjaan historis.
- "PANDUAN-PENGGUNA-FINAL-V1.md" — panduan penggunaan aplikasi.

Dokumentasi teknis di folder docs

- "docs/README.md" — indeks dokumentasi teknis.
- "docs/ARCHITECTURE.md" — arsitektur aplikasi.
- "docs/BUSINESS_RULES.md" — aturan bisnis SPS.
- "docs/BILLING_PAYMENT_FLOW.md" — alur tagihan dan pembayaran.
- "docs/DATABASE.md" — struktur dan aturan database.
- "docs/SECURITY.md" — keamanan dan hak akses.
- "docs/UI_UX_GUIDELINES.md" — pedoman tampilan.
- "docs/FEATURES.md" — inventaris fitur.
- "docs/DEPLOYMENT.md" — deployment dan konfigurasi.
- "docs/OPERATIONS.md" — operasional dan pemeliharaan.
- "docs/MULTI_AI_WORKFLOW.md" — workflow pengembangan lintas AI.

4. Urutan Wajib AI Sebelum Bekerja

Setiap AI yang melanjutkan proyek wajib:

1. Membaca "AGENTS.md" untuk memahami instruksi wajib.
2. Membaca "README.md" untuk memahami gambaran proyek.
3. Membaca "PROJECT_STATUS.md" untuk mengetahui kondisi terakhir.
4. Membaca "DECISIONS.md" untuk memahami keputusan resmi pemilik.
5. Membaca "TASKS.md" untuk mengetahui pekerjaan terbuka.
6. Membaca "HANDOVER.md" untuk memahami konteks serah terima.
7. Membaca "AUDIT_CHECKLIST.md" untuk memahami standar pemeriksaan.
8. Membaca "docs/README.md" sebagai indeks dokumentasi teknis.
9. Membaca dokumen teknis yang relevan dengan pekerjaan.
10. Membaca "CHANGELOG.md" untuk memahami riwayat perubahan.
11. Memeriksa kode atau database aktual apabila diperlukan.
12. Memastikan bukti terbaru sebelum menyatakan pekerjaan berhasil.

Jangan mengulang pemeriksaan yang masih valid tanpa alasan teknis.

Jangan mengulang pemeriksaan yang masih valid tanpa alasan teknis.

5. Gambaran Modul Aplikasi

Modul aplikasi mencakup:

- Autentikasi dan pengelolaan akses.
- Dashboard.
- Data santri.
- Pengelolaan petugas dan tim.
- Jenis pembayaran.
- Tagihan.
- Keringanan.
- Pencatatan transaksi.
- Pemasukan dan pengeluaran.
- Laporan.
- Pengaturan aplikasi.
- Riwayat aktivitas.
- Pemantauan kapasitas.
- Backup data.

Keberadaan modul atau file bukan bukti bahwa seluruh fitur telah lulus pengujian.

6. Aturan Bisnis Utama

Tagihan

- Tagihan adalah kewajiban pembayaran.
- Transaksi adalah uang yang benar-benar diterima.
- Tidak boleh ada tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.
- Perubahan nominal jenis pembayaran berlaku untuk tagihan baru.
- Tagihan lama mempertahankan snapshot nominalnya.
- Halaman Tagihan menampilkan kewajiban yang sudah jatuh tempo sampai hari ini.
- Tagihan masa depan tidak ditampilkan sebagai tunggakan.
- Tanggal wajib bayar bulanan ditentukan oleh Admin.

Keringanan

- Mendukung nominal rupiah dan persentase sesuai jenis yang didukung.
- Keringanan hanya berlaku pada jenis pembayaran yang dipilih.
- Mendukung prorata berdasarkan tanggal mulai santri.
- Prorata menggunakan hari kalender secara inklusif.
- Nilai keringanan tidak boleh melebihi nominal tagihan.
- Aturan keringanan yang bertumpang tindih harus dicegah.
- Perubahan aturan tidak otomatis mengubah snapshot tagihan lama.
- Pembebasan penuh bukan pendapatan pembayaran.

Pembayaran

- Mendukung pembayaran sebagian.
- Mendukung alokasi pembayaran ke beberapa tagihan.
- Koreksi dan pembatalan harus mempertahankan riwayat audit.
- Status tagihan harus konsisten dengan transaksi dan alokasinya.

Data Santri

- Data santri tidak dihapus hanya karena lulus, keluar, atau tidak aktif.
- Riwayat keuangan harus tetap dapat ditelusuri.

Rincian lengkap terdapat di "docs/BUSINESS_RULES.md" dan "docs/BILLING_PAYMENT_FLOW.md".

7. Hak Akses

- Admin: pengelolaan utama aplikasi sesuai kewenangannya.
- Pimpinan: pemantauan dashboard, transaksi, keringanan, dan laporan sesuai kewenangannya.
- Petugas: pencatatan pembayaran sesuai kewenangannya.

Hak akses wajib diterapkan pada frontend dan database. Menyembunyikan menu saja tidak cukup.

8. Aturan Keamanan

- Jangan menyimpan kredensial rahasia di repository.
- Jangan memasukkan Secret Key atau Service Role Key ke frontend.
- Pertahankan RLS sesuai kebutuhan setiap tabel.
- Jangan mengubah policy, privilege, atau konfigurasi keamanan tanpa pemeriksaan dan persetujuan.
- Backup yang berisi data santri atau transaksi harus diperlakukan sebagai data sensitif.
- Jangan mengklaim keamanan sudah terverifikasi tanpa bukti terbaru.

Rincian terdapat di "docs/SECURITY.md".

9. Aturan Pengembangan

1. Utamakan perubahan minimal.
2. Jangan membangun ulang aplikasi tanpa persetujuan.
3. Jangan menghapus fitur atau data hanya untuk menghilangkan error.
4. Jangan mengarang nama file, fungsi, tabel, atau kolom.
5. Untuk penggantian file, berikan kode lengkap yang siap ditempel.
6. Untuk perubahan database, berikan SQL lengkap untuk ditinjau.
7. Jangan melakukan perubahan langsung ke GitHub atau Supabase tanpa izin eksplisit pemilik.
8. Uji dampak perubahan pada Admin, Pimpinan, dan Petugas.
9. Jaga kompatibilitas penggunaan melalui perangkat mobile.
10. Perbarui dokumentasi setelah perubahan penting.

10. Status dan Bukti

Gunakan "PROJECT_STATUS.md", "TASKS.md", dan "AUDIT_CHECKLIST.md" sebagai rujukan status pekerjaan.

Bedakan dengan tegas:

- Kode tersedia.
- Kode sudah diterapkan.
- SQL sudah dijalankan.
- Fitur sudah diuji.
- Hasil sudah diverifikasi.

Jangan menyatakan fitur berhasil hanya karena kode atau SQL tersedia.

11. Prinsip Utama

SPS dikembangkan dengan menjaga:

- Keamanan data.
- Ketepatan perhitungan keuangan.
- Konsistensi database.
- Kejelasan hak akses.
- Stabilitas fitur yang sudah berjalan.
- Kenyamanan penggunaan mobile.
- Kemudahan pemeliharaan.
- Kemampuan digunakan kembali sebagai template untuk lembaga lain.

Dokumentasi ini harus selalu disesuaikan dengan kondisi aktual repository dan sistem.
