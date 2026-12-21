DATABASE — SPS MASTER TEMPLATE

Produk: Sistem Pembayaran Santri (SPS)
Database: Supabase PostgreSQL
Institusi saat ini: Al-Huda
Supabase Project ID: "ctnoeyzthhemozomwimd"

---

1. Tujuan

Dokumen ini menjadi acuan AI dan pengembang dalam memahami struktur database SPS, hubungan data, aturan penyimpanan, dan standar perubahan database.

Database merupakan sumber utama data operasional SPS. Frontend tidak boleh membuat perhitungan sendiri yang bertentangan dengan aturan database.

2. Prinsip utama database

1. PostgreSQL menjadi sumber data utama.
2. Relasi antar tabel harus dipertahankan.
3. Setiap perubahan harus mempertimbangkan data historis.
4. RLS wajib digunakan sesuai hak akses.
5. Data transaksi tidak boleh hilang akibat perubahan fitur.
6. Constraint dan unique index penting tidak boleh dihapus sembarangan.
7. Migrasi harus dapat ditelusuri.
8. AI tidak boleh mengarang struktur tabel, kolom, atau fungsi database.

3. Kelompok data utama

Secara konseptual, database SPS mengelola beberapa kelompok data berikut:

Kelompok| Kegunaan
Institusi| Identitas dan pemisahan data lembaga
Pengguna| Akun, profil, dan role
Santri| Identitas dan status santri
Jenis pembayaran| Definisi kewajiban pembayaran
Tagihan| Kewajiban pembayaran santri
Keringanan| Aturan pengurangan atau pembebasan
Transaksi| Uang yang benar-benar diterima
Alokasi pembayaran| Hubungan pembayaran dengan tagihan
Audit| Jejak perubahan dan tindakan penting
Pengaturan| Konfigurasi operasional aplikasi

Nama tabel, nama kolom, dan hubungan aktual wajib diperiksa langsung dari Supabase.

4. Entitas tagihan

Tagihan menyimpan kewajiban pembayaran santri.

Informasi yang perlu dijaga sesuai skema aktual:

- Santri terkait.
- Jenis pembayaran.
- Periode tagihan.
- Nominal awal.
- Nilai keringanan.
- Nominal akhir.
- Tanggal wajib bayar.
- Status tagihan.
- Snapshot aturan yang digunakan.

Ketentuan:

- Tagihan tidak sama dengan transaksi.
- Tagihan lama harus mempertahankan snapshot nominal dan keringanan.
- Tidak boleh ada duplikasi untuk kombinasi santri, jenis pembayaran, dan periode yang sama.
- Tagihan masa depan tidak boleh dianggap sebagai tunggakan.
- Status tagihan harus konsisten dengan alokasi pembayaran dan keringanan.

5. Entitas transaksi dan alokasi

Transaksi mencatat uang yang diterima.

Alokasi menghubungkan transaksi dengan tagihan yang dibayar.

Ketentuan:

- Transaksi harus dapat ditelusuri.
- Satu transaksi dapat dialokasikan sesuai mekanisme pembayaran yang didukung.
- Pembayaran sebagian harus menghasilkan sisa kewajiban yang benar.
- Pembayaran beberapa tagihan harus mempertahankan rincian alokasi.
- Koreksi transaksi tidak boleh menghilangkan jejak historis.
- Transaksi batal tidak boleh dihitung sebagai penerimaan sah.

Jangan mengasumsikan struktur relasi transaksi dan alokasi sebelum memeriksa skema aktual.

6. Entitas keringanan

Tabel yang pernah digunakan dalam implementasi keringanan:

"student_payment_concessions"

Kolom yang pernah tercatat dalam pemeriksaan implementasi:

- "id"
- "student_id"
- "payment_type_id"
- "concession_type"
- "concession_value"
- "reason"
- "valid_from"
- "valid_until"
- "is_active"
- "created_at"
- "created_by"
- "approved_by"

Daftar kolom tersebut harus diverifikasi ulang sebelum digunakan untuk perubahan SQL.

Jenis keringanan yang pernah ditemukan:

- "special_amount"
- "discount"
- "scholarship"
- "exemption"
- "discount_percentage"
- "scholarship_percentage"

Makna dan implementasi setiap jenis harus diperiksa dari constraint, trigger, fungsi, dan kode aktual.

7. Implementasi prorata dan snapshot

Migrasi yang pernah diterapkan:

"sps_concession_prorata_and_bill_snapshots"

Objek database yang pernah tercatat:

- "validate_student_payment_concession()"
- "apply_student_payment_concession_to_bill()"
- "private.generate_monthly_bills_core()"

Aturan bisnis yang harus dipertahankan:

- Prorata tanggal mulai santri.
- Prorata keringanan menggunakan kalender inklusif sesuai aturan yang telah ditetapkan.
- Nilai keringanan dapat berupa Rupiah atau persentase.
- Keringanan tidak melebihi nilai tagihan.
- Pembulatan mengikuti implementasi database.
- Aturan yang bertumpang tindih harus dicegah.
- Snapshot tagihan lama dipertahankan.

Penting: keberadaan nama migrasi dan fungsi di dokumen ini bukan bukti bahwa implementasi saat ini masih sama. Periksa objek aktual sebelum mengubahnya.

8. Unique constraint dan indeks

Salah satu nama indeks yang pernah tercatat:

"bills_one_per_student_type_period_uidx"

Tujuannya mencegah tagihan ganda untuk santri, jenis pembayaran, dan periode yang sama.

Sebelum mengubah indeks:

1. Periksa definisi indeks.
2. Periksa constraint terkait.
3. Periksa data duplikat.
4. Periksa fungsi yang bergantung pada indeks.
5. Pastikan perubahan tidak membuka kemungkinan duplikasi.

Jangan menghapus unique index hanya untuk mengatasi error tanpa memahami penyebabnya.

9. Row Level Security

RLS merupakan bagian penting keamanan SPS.

Aturan:

- RLS harus aktif sesuai desain tabel.
- Kebijakan harus mempertimbangkan identitas, role, dan institusi.
- Frontend bukan batas keamanan.
- Jangan memberikan akses luas kepada "anon" tanpa alasan yang sah.
- Jangan mengubah policy hanya agar query frontend berhasil.
- Uji akses yang diizinkan dan ditolak.

Jika query gagal akibat RLS, periksa autentikasi dan policy terlebih dahulu. Jangan langsung menonaktifkan RLS.

10. Database functions, triggers, dan views

Sebelum mengubah fungsi database:

- Periksa definisi fungsi saat ini.
- Periksa parameter dan return type.
- Periksa seluruh pemanggil.
- Periksa hak akses "EXECUTE".
- Periksa efek samping.
- Periksa trigger yang memanggil fungsi.
- Periksa ketergantungan terhadap tabel dan kolom.

Perubahan fungsi yang berhubungan dengan pembayaran harus diuji dengan skenario penuh, sebagian, pembebasan, dan pembatalan sesuai relevansi.

11. Standar migrasi SQL

Setiap migrasi harus:

- Memiliki tujuan jelas.
- Tidak menghapus data tanpa persetujuan.
- Mempertimbangkan kompatibilitas dengan skema lama.
- Memiliki validasi sebelum perubahan.
- Menghindari perubahan berulang yang tidak diperlukan.
- Menyediakan cara verifikasi hasil.
- Mencatat objek database yang berubah.

AI wajib memberikan:

1. Penjelasan masalah.
2. Daftar objek terdampak.
3. SQL lengkap.
4. Risiko dan dampak.
5. Cara menjalankan.
6. Query verifikasi.
7. Cara pemulihan jika gagal, bila relevan.

Pemilik proyek yang menjalankan SQL di Supabase SQL Editor.

12. Performa database

Jika terjadi masalah loading atau query lambat:

1. Periksa query yang digunakan.
2. Periksa filter dan relasi.
3. Periksa indeks.
4. Periksa jumlah data yang dimuat.
5. Periksa request berulang.
6. Periksa RLS dan fungsi terkait.
7. Periksa error jaringan dan respons Supabase.

Jangan langsung mengubah database atau menambah indeks tanpa bukti penyebab masalah.

13. Backup dan pemulihan

Backup harus melindungi:

- Struktur database.
- Data operasional.
- Data transaksi.
- Riwayat audit.
- Konfigurasi penting yang dapat dipulihkan.

Jangan menyatakan proses restore berhasil sebelum benar-benar diuji.

Data sensitif dan kredensial tidak boleh dimasukkan ke dokumentasi publik.

14. Status verifikasi

Informasi dalam dokumen ini berasal dari riwayat implementasi dan pemeriksaan sebelumnya.

Hal berikut wajib diverifikasi ulang sebelum perubahan:

- Jumlah tabel aktual.
- Daftar kolom dan tipe data.
- Foreign key.
- Unique constraint dan indeks.
- RLS dan policy.
- Fungsi dan trigger.
- Views.
- Migrasi yang sudah diterapkan.
- Hak akses fungsi.
- Hubungan transaksi dan alokasi.

Status rinci dicatat pada "PROJECT_STATUS.md" dan "AUDIT_CHECKLIST.md".

15. Larangan AI

AI dilarang:

- Mengarang nama tabel atau kolom.
- Menghapus data historis tanpa persetujuan.
- Menonaktifkan RLS untuk mengatasi error.
- Menghapus constraint tanpa audit.
- Menjalankan SQL mutasi tanpa persetujuan.
- Menganggap SQL berhasil hanya karena kode sudah diberikan.
- Menyatakan database aman tanpa pemeriksaan.
- Mengubah perhitungan keuangan tanpa mengikuti "BUSINESS_RULES.md".

---

Dokumen ini menjadi acuan database SPS. Setiap perubahan database harus berdasarkan skema aktual dan mendapatkan persetujuan pemilik proyek.
