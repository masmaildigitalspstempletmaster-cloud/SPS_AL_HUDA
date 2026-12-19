# PROJECT STATUS — SPS Al-Huda

**Tanggal snapshot audit:** 19 Desember 2026  
**Repository:** `masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA`  
**Branch yang diperiksa:** `main`  
**Commit yang tercatat pada audit:** `e0afd2520f65747e61055e23b9f46a6be9c2bdde`

## Ringkasan
Aplikasi web SPS Al-Huda telah memiliki frontend HTML/CSS/JavaScript dan backend Supabase. Audit ini bersifat read-only. Tidak ada kode, database, konfigurasi, deployment, atau data yang diubah.

## Lingkup yang telah diperiksa
| Area | Status | Catatan |
|---|---|---|
| Identitas repository dan branch | TERVERIFIKASI | Repository public; branch utama `main`. |
| Pohon file | TERVERIFIKASI | 47 file terinventarisasi pada saat audit. |
| Referensi aset lokal dari `index.html` | TERVERIFIKASI | Referensi JS/CSS lokal yang diperiksa cocok dengan file repository. |
| Teknologi frontend | TERVERIFIKASI SEBAGIAN | Berdasarkan HTML dan file sumber. |
| Database public | TERVERIFIKASI | 11 tabel terinventarisasi. |
| RLS | TERVERIFIKASI SEBAGIAN | Semua 11 tabel public dilaporkan RLS aktif; audit perilaku semua policy belum lengkap. |
| Edge Functions | TERVERIFIKASI | Lima fungsi aktif; isi sumber cocok setelah normalisasi newline akhir. |
| Storage | TERVERIFIKASI SEBAGIAN | Dua bucket privat ditemukan; seluruh perilaku akses belum diuji. |
| Migration | TERVERIFIKASI SEBAGIAN | Dashboard mencatat empat migration; file SQL tidak ditemukan di repository. |
| Deployment GitHub Pages | BELUM DIVERIFIKASI | Metadata Pages aktif; akses live dan hasil deploy belum dibuktikan. |
| Pengujian end-to-end | BELUM DILAKUKAN | Tidak ada klaim bahwa alur operasional lulus. |
| Pemulihan backup | BELUM DILAKUKAN | Panduan pengguna menjelaskan backup, bukan bukti restore berhasil. |

## Teknologi teridentifikasi
- HTML5, CSS, JavaScript browser.
- Supabase JavaScript SDK v2 melalui CDN.
- PostgreSQL 17 pada Supabase, region Singapore.
- Supabase Edge Functions menggunakan TypeScript/Deno.
- CDN: JSZip 3.10.1, QRCode.js 1.0.0, html5-qrcode 2.3.8.

Tidak ditemukan `package.json`, lockfile, test runner, atau GitHub Actions workflow pada pohon repository yang diaudit. Ini tidak membuktikan tidak ada pengujian manual di luar repository.

## Inventaris database
Schema `public`:
1. `institutions`
2. `memberships`
3. `students`
4. `payment_types`
5. `bills`
6. `transactions`
7. `transaction_allocations`
8. `cash_movements`
9. `audit_logs`
10. `institution_settings`
11. `student_payment_concessions`

Tabel keringanan mencakup tipe `special_amount`, `discount`, `scholarship`, `exemption`, `discount_percentage`, dan `scholarship_percentage`. Tagihan menyimpan snapshot keringanan/periode. Detail kolom dan constraint harus dibaca dari database aktual; jangan menganggap dokumen ini sebagai schema dump.

## Edge Functions
- `login-with-username` — versi aktif yang teramati: 5.
- `admin-create-member` — versi aktif yang teramati: 4.
- `admin-set-member-status` — versi aktif yang teramati: 4.
- `profile-update` — versi aktif yang teramati: 1.
- `sps-usage-metrics` — versi aktif yang teramati: 4.

Isi sumber di repository dan sumber deployment cocok setelah mengabaikan newline akhir. Versi di atas adalah observasi saat audit, bukan janji bahwa versi tidak berubah setelah tanggal tersebut.

## Temuan yang perlu ditindaklanjuti
1. Arsip migration SQL belum ditemukan di repository.
2. Branch `main` belum memiliki branch protection saat diperiksa.
3. Pemeriksaan privilege database menemukan privilege tambahan pada role `anon`/`authenticated`, termasuk `TRUNCATE`, `REFERENCES`, dan `TRIGGER`; dampak API/eksploitabilitas belum dibuktikan. Perlu review aman sebelum perubahan.
4. Supabase Security Advisor melaporkan perlindungan password bocor belum aktif.
5. Advisor juga melaporkan beberapa foreign key tanpa indeks penutup dan indeks yang belum digunakan; perlu evaluasi, bukan perubahan otomatis.
6. Automated test/workflow tidak ditemukan dalam repository.
7. Deployment live, login, pembayaran, keringanan, dan restore belum diuji end-to-end dalam audit.

## Aturan status
Gunakan `TERVERIFIKASI`, `TERVERIFIKASI SEBAGIAN`, `BELUM DIVERIFIKASI`, `BELUM DILAKUKAN`, atau `GAGAL`. Setiap pembaruan status harus menyebut bukti, tanggal, dan cara verifikasi.
