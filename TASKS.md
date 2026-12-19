# TASKS — SPS Al-Huda

Daftar ini memisahkan pekerjaan yang diketahui dari pekerjaan yang masih memerlukan keputusan. Prioritas tidak berarti izin untuk langsung mengubah sistem.

## P0 — Keselamatan dan sumber kebenaran
- [ ] Simpan arsip migration SQL yang sah dan cocok dengan database aktual ke repository melalui proses terkontrol. Jangan membuat SQL berdasarkan tebakan.
- [ ] Review privilege `anon` dan `authenticated`, khususnya `TRUNCATE`, `REFERENCES`, dan `TRIGGER`; identifikasi asal grant dan kebutuhan aplikasi sebelum mengubahnya.
- [ ] Verifikasi deployment GitHub Pages dari URL live dan metadata deploy.
- [ ] Pastikan tidak ada kredensial rahasia di repository atau dokumentasi.

## P1 — Verifikasi fungsi bisnis
- [ ] Uji login untuk setiap peran pada akun/data uji.
- [ ] Uji isolasi data antar-lembaga.
- [ ] Uji pembuatan tagihan dan aturan tanggal mulai/due day.
- [ ] Uji pembayaran penuh, sebagian, alokasi, pembatalan/void bila tersedia, dan rekonsiliasi.
- [ ] Uji keringanan untuk periode lampau, periode berjalan, dan periode mendatang.
- [ ] Uji diskon nominal, persentase, beasiswa, pembebasan, dan prorata sesuai aturan yang disetujui.
- [ ] Uji backup ZIP dan prosedur restore pada lingkungan/data uji yang aman.
- [ ] Verifikasi audit log dan batas kewenangan per peran.

## P1 — Keamanan Supabase
- [ ] Tinjau seluruh RLS policy dengan skenario `anon`, `authenticated`, admin, pimpinan, petugas, dan lintas lembaga.
- [ ] Tinjau seluruh fungsi `SECURITY DEFINER`, hak EXECUTE, `search_path`, dan validasi identitas.
- [ ] Tinjau Storage policies dan akses object lintas lembaga.
- [ ] Aktifkan leaked password protection hanya setelah pemilik menyetujui dan dampaknya dipahami.
- [ ] Evaluasi saran indeks foreign key dan unused indexes berdasarkan query nyata.
- [ ] Jangan menjalankan perubahan privilege atau policy tanpa review dan persetujuan.

## P2 — Kualitas dan operasional
- [ ] Tambahkan strategi pengujian yang sesuai dengan arsitektur tanpa memaksa build system baru.
- [ ] Tentukan proses rilis dan rollback.
- [ ] Pertimbangkan branch protection dan Pull Request sebagai alur standar.
- [ ] Dokumentasikan backup, retensi, lokasi penyimpanan, dan uji restore.
- [ ] Dokumentasikan cara memantau log browser, Edge Functions, dan database tanpa membagikan rahasia.

## P3 — Penyempurnaan MULTI-AI
- [ ] Perbarui `PROJECT_STATUS.md`, `TASKS.md`, `CHANGELOG.md`, dan `HANDOVER.md` setiap sesi yang menghasilkan perubahan.
- [ ] Catat setiap keputusan arsitektur baru di `DECISIONS.md`.
- [ ] Jalankan simulasi AI baru dengan hanya membaca repository.
- [ ] Tinjau kembali kelengkapan dan konsistensi dokumen secara berkala.

## Aturan penyelesaian
Tugas hanya boleh dicentang jika:
1. Pekerjaan benar-benar dilakukan.
2. Bukti atau hasil verifikasi tersedia.
3. Dampak dan file/objek yang berubah dicatat.
4. Status dan tanggal diperbarui.
