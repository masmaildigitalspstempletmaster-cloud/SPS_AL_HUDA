# Database dan Supabase

## Identitas layanan
- Provider: Supabase.
- Project ID: `ctnoeyzthhemozomwimd`.
- Database: PostgreSQL 17.
- Region: Singapore.
- Schema aplikasi yang diinventarisasi: `public`.

## Tabel public
| Tabel | Peran umum berdasarkan nama |
|---|---|
| `institutions` | Data lembaga |
| `memberships` | Keanggotaan/pengguna lembaga |
| `students` | Data santri |
| `payment_types` | Jenis pembayaran |
| `bills` | Tagihan |
| `transactions` | Transaksi pembayaran |
| `transaction_allocations` | Alokasi transaksi ke tagihan |
| `cash_movements` | Pergerakan kas |
| `audit_logs` | Catatan aktivitas |
| `institution_settings` | Pengaturan lembaga |
| `student_payment_concessions` | Aturan keringanan santri |

Keterangan fungsi tabel adalah interpretasi dari nama dan konteks aplikasi, bukan pengganti definisi kolom/constraint resmi.

## Keringanan dan tagihan
Tipe keringanan yang ditemukan pada struktur database:
- `special_amount`
- `discount`
- `scholarship`
- `exemption`
- `discount_percentage`
- `scholarship_percentage`

Struktur tagihan memiliki snapshot keringanan/periode. Fungsi yang diperiksa:
- `validate_student_payment_concession`
- `apply_student_payment_concession_to_bill`
- `generate_monthly_bills`
- `private.generate_monthly_bills_core`

Audit kode SQL menemukan validasi lembaga/kewenangan, tanggal berlaku, pemeriksaan overlap, penguncian transaksi, snapshot, prorata, dan penolakan kondisi lebih dari satu aturan yang berlaku pada periode tagihan. Simulasi bisnis end-to-end BELUM DILAKUKAN.

Prinsip bisnis: keringanan hanya berlaku pada cakupan periode yang ditentukan; jangan menerapkannya otomatis ke periode lain di luar masa berlaku. Perubahan retroaktif harus mengikuti keputusan pemilik dan diuji.

## Migration
Dashboard Supabase mencatat empat migration:
- `sps_concession_prorata_and_bill_snapshots`
- `paket1_billing_start_date_and_due_day`
- `sps_billing_start_and_due_day`
- `package_1_billing_start_and_due_day`

Arsip SQL migration tidak ditemukan pada pohon repository yang diaudit. Jangan membuat ulang file migration berdasarkan nama saja. Ambil definisi dari sumber historis yang sah dan cocokkan dengan skema aktual sebelum mengarsipkannya.

## RLS dan Storage
- 11 tabel public dilaporkan mengaktifkan RLS.
- Dua bucket Storage ditemukan privat: `foto-santri` dan `bukti-pembayaran`.
- Kebijakan Storage ditemukan untuk upload/read berdasarkan peran dan lembaga.
- Pengujian negatif lintas lembaga dan seluruh kombinasi role BELUM DILAKUKAN.

## Edge Functions
Lihat `docs/ARCHITECTURE.md`. Lima fungsi aktif dan sumbernya cocok dengan repository setelah normalisasi newline akhir.

## Aturan operasi database
- Audit menggunakan query SELECT/read-only.
- Jangan menjalankan `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE`, `ALTER`, `DROP`, atau migration tanpa persetujuan eksplisit.
- Jangan melakukan perubahan schema langsung tanpa migration yang direview.
- Backup dan restore harus diuji pada lingkungan aman; jangan bereksperimen pada data operasional.
