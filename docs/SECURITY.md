# Keamanan SPS

## Prinsip
- Jangan commit password, token, API secret, Supabase Secret Key, `service_role`, JWT secret, atau kredensial.
- Public/publishable key yang digunakan browser bukan pengganti kontrol akses. Keamanan data tetap bergantung pada RLS, policy, dan validasi backend.
- Data santri, transaksi, foto, bukti pembayaran, dan backup merupakan data sensitif.
- Jangan menyalin data pribadi ke issue, log publik, atau dokumentasi.

## Temuan audit
1. Semua 11 tabel public terinventarisasi dengan RLS aktif.
2. Dua bucket Storage ditemukan privat.
3. Kebijakan Storage mengatur akses berdasarkan role/lembaga.
4. Pemeriksaan privilege database menemukan privilege tambahan untuk role `anon`/`authenticated`, termasuk `TRUNCATE`, `REFERENCES`, dan `TRIGGER`. Dampak dan jalur eksploitasi BELUM DIVERIFIKASI.
5. Supabase Advisor melaporkan leaked password protection belum aktif.
6. Advisor melaporkan beberapa foreign key tanpa indeks penutup dan indeks yang belum digunakan. Jangan membuat/menghapus indeks otomatis tanpa evaluasi workload.

## Pemeriksaan wajib sebelum perubahan
- Review policy SELECT/INSERT/UPDATE/DELETE per tabel.
- Review `USING` dan `WITH CHECK`, terutama perubahan pemilik/lembaga.
- Review fungsi `SECURITY DEFINER`, hak EXECUTE, `search_path`, dan validasi `auth.uid()`/role.
- Review view yang mungkin melewati RLS.
- Review Storage object path dan isolasi lembaga.
- Review CORS dan validasi input Edge Functions.
- Pastikan Secret Key/Service Role hanya berada pada lingkungan server yang aman.
- Uji akses negatif dengan akun uji terpisah.

## Backup
ZIP backup dapat berisi data santri dan transaksi. Simpan secara privat, batasi penerima, dan jangan mengunggahnya ke repository publik. Batas yang tertulis di panduan pengguna adalah maksimal 200 file dan 50 MB; detail implementasi dan keberhasilan restore tetap perlu verifikasi.

## Tindakan yang tidak boleh dilakukan tanpa persetujuan
- Mengubah RLS atau Storage policies.
- Mengubah grant/privilege.
- Mengaktifkan pengaturan Auth yang berdampak ke pengguna.
- Menghapus data, bucket, file, atau akun.
- Mengubah fungsi privileged atau secrets.
