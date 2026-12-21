TASKS — SPS MASTER TEMPLATE

Dokumen ini berisi daftar pekerjaan pengembangan, pemeriksaan, dan penyempurnaan SPS.

Status pekerjaan harus berdasarkan bukti aktual, bukan asumsi.

1. Status Pekerjaan

Gunakan status berikut:

- "OPEN" — belum dikerjakan.
- "IN_PROGRESS" — sedang dikerjakan.
- "OWNER_CONFIRMED" — sudah dikonfirmasi pemilik, tetapi belum diverifikasi secara independen.
- "VERIFIED" — sudah diperiksa dan memiliki bukti.
- "BLOCKED" — terhambat oleh masalah atau ketergantungan.
- "CLOSED" — selesai dan tidak membutuhkan tindak lanjut.

2. Prioritas Utama

A. Stabilitas aplikasi

- [ ] Audit ulang proses pemuatan Data Santri pada Admin, Pimpinan, dan Petugas.
- [ ] Pastikan tidak ada error JavaScript pada halaman utama.
- [ ] Pastikan seluruh modul tetap berfungsi setelah perubahan terbaru.
- [ ] Periksa performa query dan proses pemuatan data.
- [ ] Pastikan tampilan mobile tetap responsif.

B. Audit tagihan dan pembayaran

- [ ] Verifikasi generator tagihan bulanan.
- [ ] Verifikasi aturan tanggal wajib bayar yang dapat diatur Admin.
- [ ] Verifikasi pencegahan tagihan ganda.
- [ ] Verifikasi snapshot nominal tagihan lama.
- [ ] Verifikasi pembayaran sebagian.
- [ ] Verifikasi alokasi pembayaran ke beberapa tagihan.
- [ ] Verifikasi pembatalan dan koreksi transaksi.
- [ ] Pastikan dashboard dan laporan menggunakan perhitungan yang konsisten.

C. Audit keringanan

Keputusan bisnis yang sudah ditetapkan:

- Prorata tanggal mulai santri: prorata.
- Cakupan keringanan: jenis pembayaran yang dipilih.
- Snapshot tagihan lama: dipertahankan.
- Tanggal wajib bayar: ditentukan Admin.

Pekerjaan verifikasi:

- [ ] Verifikasi keringanan nominal rupiah.
- [ ] Verifikasi keringanan persentase.
- [ ] Verifikasi prorata kalender inklusif.
- [ ] Verifikasi pembatasan keringanan agar tidak melebihi tagihan.
- [ ] Verifikasi pencegahan aturan yang bertumpang tindih.
- [ ] Verifikasi status pembebasan penuh.
- [ ] Verifikasi tampilan keringanan pada detail santri.
- [ ] Verifikasi konsistensi daftar keringanan dan detail santri.

3. Audit Keamanan

- [x] SMTP Supabase menggunakan Brevo telah dikonfirmasi pemilik.
- [x] Fitur autentikasi username dan password telah diterapkan.
- [x] Leaked Password Protection telah diaktifkan menurut konfirmasi pemilik.
- [ ] Simpan bukti konfigurasi terbaru Leaked Password Protection.
- [ ] Audit ulang seluruh RLS dan hak akses tabel.
- [ ] Audit ulang Edge Functions dan verifikasi JWT.
- [ ] Audit ulang validasi akses berdasarkan role.
- [ ] Pastikan tidak ada Secret Key atau Service Role Key di frontend.
- [ ] Verifikasi konfigurasi CORS dan redirect autentikasi.

Catatan: tanda centang pada aktivasi Leaked Password Protection berarti pemilik telah mengonfirmasi pengaktifan. Pemeriksaan independen dan bukti konfigurasi tetap perlu dicatat dalam "AUDIT_CHECKLIST.md".

4. Dokumentasi

- [x] Dokumentasi aturan bisnis utama telah dibuat.
- [x] Dokumentasi alur tagihan dan pembayaran telah dibuat.
- [x] Dokumentasi arsitektur dan database telah dibuat.
- [x] Dokumentasi keamanan telah dibuat.
- [x] Dokumentasi UI/UX dan fitur telah dibuat.
- [x] Dokumentasi deployment dan operasional telah dibuat.
- [x] Dokumentasi workflow multi-AI telah dibuat.
- [x] Dokumen keputusan, handover, changelog, dan status proyek telah diperbarui.
- [x] Audit checklist telah dibuat.
- [ ] Selesaikan audit konsistensi seluruh dokumentasi.
- [ ] Pastikan seluruh tautan dan nama file dokumentasi sesuai repository.
- [ ] Pastikan panduan pengguna sesuai autentikasi dan fitur aktual.

5. Deployment dan Pemeliharaan

- [ ] Verifikasi deployment GitHub Pages dari branch "main".
- [ ] Verifikasi konfigurasi Supabase untuk lingkungan Al-Huda.
- [ ] Dokumentasikan prosedur backup dan pemulihan.
- [ ] Dokumentasikan prosedur pembaruan aplikasi.
- [ ] Verifikasi bahwa perubahan tidak merusak konfigurasi lembaga.

6. Pengembangan Berikutnya

Pekerjaan pengembangan tambahan hanya dilakukan setelah stabilitas dan audit inti selesai.

- [ ] Evaluasi kebutuhan fitur tambahan berdasarkan kebutuhan lembaga.
- [ ] Evaluasi peningkatan performa.
- [ ] Evaluasi peningkatan pengalaman pengguna.
- [ ] Evaluasi kesiapan template untuk lembaga lain.

7. Aturan Pembaruan TASKS

1. Jangan mencentang pekerjaan tanpa bukti.
2. Jangan menghapus pekerjaan yang belum selesai hanya untuk merapikan daftar.
3. Pekerjaan yang sudah dikonfirmasi pemilik tetapi belum diverifikasi harus diberi catatan yang jelas.
4. Setelah pekerjaan selesai, perbarui "PROJECT_STATUS.md" dan "CHANGELOG.md" jika relevan.
5. Pekerjaan baru harus memiliki tujuan dan hasil verifikasi yang jelas.

Pemilik proyek: Mas Mail Digital
Proyek: SPS MASTER TEMPLATE — Al-Huda
Branch utama: "main"
