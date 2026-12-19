# Operasional dan Pemeliharaan

## Peran aplikasi
Panduan pengguna yang ada menyebut tiga kelompok peran:
- Admin: pengelolaan utama sesuai hak akses.
- Pimpinan: pemantauan dan laporan.
- Petugas: pencatatan pembayaran sesuai hak akses.

Rincian hak akses harus selalu dicocokkan dengan policy dan UI aktual.

## Alur operasional yang tercatat
- Login menggunakan akun yang disediakan.
- Cari/pilih santri.
- Pilih tagihan dan catat nominal/metode pembayaran.
- Periksa riwayat transaksi dan laporan.
- Gunakan audit aktivitas untuk peninjauan.
- Gunakan backup ZIP hanya oleh pihak berwenang.

Ini merangkum panduan pengguna yang tersedia; bukan hasil pengujian ulang.

## Backup
Panduan pengguna menyebut backup ZIP mencakup data database dan file bucket privat yang didukung, dengan batas 200 file dan total 50 MB. Backup bukan restore otomatis. Restore yang berhasil BELUM DIVERIFIKASI.

## Saat terjadi masalah
Catat:
- Menu dan langkah yang dilakukan.
- Waktu kejadian.
- Pesan error.
- Browser/perangkat.
- Screenshot yang telah disamarkan.

Jangan mengirim password, token, key, bukti pembayaran, atau data pribadi yang tidak diperlukan.

## Pemeriksaan berkala yang disarankan
- Pastikan login dan akses peran berjalan.
- Periksa transaksi dan rekonsiliasi.
- Periksa log/error Supabase.
- Pastikan backup dibuat dan disimpan aman.
- Uji restore pada lingkungan aman.
- Periksa perubahan deployment dan commit.
