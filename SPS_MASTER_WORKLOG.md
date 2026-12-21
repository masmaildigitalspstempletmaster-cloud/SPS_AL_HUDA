SPS MASTER WORKLOG

1. Identitas Proyek

- Produk: SPS MASTER TEMPLATE.
- Nama aplikasi: Sistem Pembayaran Santri.
- Pengembang: Mas Mail Digital.
- Lembaga saat ini: Al-Huda.
- Repository: "masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA".
- Branch utama: "main".
- Backend: Supabase.
- Hosting: GitHub Pages.

2. Tujuan Worklog

Dokumen ini merupakan catatan historis pekerjaan SPS.

Worklog digunakan untuk:

- Mengetahui perubahan yang pernah dilakukan.
- Menelusuri masalah dan penyelesaiannya.
- Memahami alasan perubahan.
- Menghindari pengulangan pekerjaan yang sudah selesai.
- Memberikan konteks kepada AI atau pengembang berikutnya.

Worklog bukan pengganti status terbaru di "PROJECT_STATUS.md", daftar pekerjaan di "TASKS.md", atau keputusan resmi di "DECISIONS.md".

3. Keputusan Bisnis yang Telah Ditetapkan

Keputusan berikut sudah ditetapkan pemilik proyek dan menjadi pedoman pengembangan:

Tagihan

1. Tagihan merupakan kewajiban pembayaran.
2. Transaksi merupakan uang yang benar-benar diterima.
3. Tidak boleh ada tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.
4. Perubahan nominal jenis pembayaran berlaku untuk tagihan baru.
5. Snapshot tagihan lama harus dipertahankan.
6. Halaman Tagihan menampilkan tunggakan yang sudah jatuh tempo sampai hari ini.
7. Tagihan masa depan tidak ditampilkan sebagai tunggakan.
8. Tanggal wajib bayar bulanan ditentukan oleh Admin sesuai kebijakan lembaga.

Keringanan

1. Mendukung keringanan nominal rupiah.
2. Mendukung keringanan persentase sesuai jenis yang diterapkan.
3. Keringanan hanya berlaku pada jenis pembayaran yang dipilih.
4. Prorata tanggal mulai santri diterapkan.
5. Perhitungan prorata menggunakan hari kalender secara inklusif.
6. Nilai keringanan tidak boleh melebihi nominal tagihan.
7. Aturan keringanan yang bertumpang tindih harus dicegah.
8. Perubahan aturan tidak otomatis mengubah snapshot tagihan lama.
9. Pembebasan penuh bukan pendapatan pembayaran.

Pembayaran

1. Mendukung pembayaran sebagian.
2. Mendukung alokasi pembayaran ke beberapa tagihan.
3. Koreksi dan pembatalan harus mempertahankan riwayat audit.
4. Status tagihan harus konsisten dengan transaksi dan alokasinya.

Data Santri

1. Data santri tidak dihapus hanya karena lulus, keluar, atau tidak aktif.
2. Riwayat keuangan tetap harus dapat ditelusuri.

4. Riwayat Implementasi

Autentikasi dan Email

- SMTP Supabase telah dikonfigurasi menggunakan Brevo.
- Domain pengiriman menggunakan "masmaildigital.my.id".
- Pengirim menggunakan "noreply@masmaildigital.my.id".
- Login menggunakan username dan password.
- Aturan username bersifat case-sensitive.
- Fitur lupa username menggunakan OTP.
- Fitur pemulihan password menggunakan alur recovery.
- Perubahan password membutuhkan password lama.
- Perubahan email membutuhkan konfirmasi email lama dan baru.

Keamanan

- RLS telah diterapkan pada tabel yang memerlukan perlindungan.
- Hak akses Admin, Pimpinan, dan Petugas telah dikembangkan.
- Leaked Password Protection telah diaktifkan menurut konfirmasi pemilik proyek.
- Audit konfigurasi keamanan lanjutan tetap mengacu pada "docs/SECURITY.md" dan "AUDIT_CHECKLIST.md".

Tagihan dan Keringanan

- Migrasi "sps_concession_prorata_and_bill_snapshots" pernah diterapkan.
- Fungsi terkait yang pernah dibuat:
  - "validate_student_payment_concession()"
  - "apply_student_payment_concession_to_bill()"
  - "private.generate_monthly_bills_core()"
- Sistem keringanan dirancang untuk mendukung nominal rupiah dan persentase.
- Sistem prorata menggunakan tanggal kalender inklusif.
- Snapshot tagihan lama dipertahankan.
- Pencegahan aturan keringanan bertumpang tindih diterapkan.

Catatan: riwayat implementasi ini tidak otomatis membuktikan kondisi database saat ini. Verifikasi ulang sebelum melakukan perubahan.

5. Riwayat Masalah Data Santri

Pernah terjadi masalah ketika halaman Data Santri hanya menampilkan:

"Memuat data santri..."

Pemeriksaan sebelumnya menemukan masalah integrasi JavaScript dan proses inisialisasi pemuatan data.

Perbaikan yang telah dilakukan:

- Memperbaiki bagian "students-integration.js".
- Memperbaiki struktur fungsi "announcePage(page)" pada "app.js".
- Memperbaiki struktur komentar JavaScript yang menyebabkan gangguan parsing.
- Memastikan registrasi fungsi pemuatan Data Santri berjalan kembali.

Pemilik proyek kemudian mengonfirmasi bahwa Data Santri sudah dapat muncul kembali.

Penting: jangan menganggap masalah ini masih terjadi. Periksa kondisi aktual sebelum mengubah file terkait.

6. Prinsip Pemeliharaan

- Jangan menghapus data santri atau transaksi untuk mengatasi error.
- Jangan mengubah aturan keuangan tanpa persetujuan pemilik.
- Jangan mengubah snapshot tagihan lama secara otomatis.
- Jangan mengubah konfigurasi keamanan tanpa audit.
- Utamakan perubahan minimal dan terukur.
- Periksa dampak perubahan terhadap seluruh role.
- Pertahankan kompatibilitas mobile.
- Dokumentasikan perubahan penting.

7. Hubungan dengan Dokumen Lain

Untuk pekerjaan berikutnya, gunakan:

- "AGENTS.md" — instruksi wajib pengembangan.
- "PROJECT_STATUS.md" — status terkini proyek.
- "TASKS.md" — daftar pekerjaan.
- "DECISIONS.md" — keputusan resmi.
- "HANDOVER.md" — konteks serah terima.
- "AUDIT_CHECKLIST.md" — standar audit.
- "docs/BUSINESS_RULES.md" — aturan bisnis.
- "docs/BILLING_PAYMENT_FLOW.md" — alur tagihan dan pembayaran.
- "docs/DATABASE.md" — struktur database.
- "docs/SECURITY.md" — keamanan sistem.

8. Aturan Pemeliharaan Worklog

1. Tambahkan catatan baru berdasarkan pekerjaan yang benar-benar dilakukan.
2. Cantumkan tanggal jika diketahui.
3. Pisahkan fakta, keputusan, dugaan, dan hasil pengujian.
4. Jangan mengubah riwayat menjadi klaim verifikasi terbaru.
5. Jika catatan historis bertentangan dengan keputusan terbaru, keputusan resmi di "DECISIONS.md" yang menjadi acuan.

---

Pemilik proyek: Mas Mail Digital
Proyek: SPS MASTER TEMPLATE — Al-Huda
Dokumen: Riwayat pekerjaan dan konteks pengembangan
