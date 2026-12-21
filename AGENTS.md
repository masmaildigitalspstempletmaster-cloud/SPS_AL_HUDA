# AGENTS.md — Instruksi untuk Semua AI

Dokumen ini berlaku untuk ChatGPT, Claude, Gemini, Copilot, dan AI lain yang bekerja pada repository ini.

## 1. Identitas project
- Repository: `masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA`
- Branch utama yang diaudit: `main`
- Aplikasi: SPS (Sistem Pembayaran Santri) Al-Huda
- Backend: Supabase
- Bahasa dokumentasi dan komunikasi dengan pemilik: Bahasa Indonesia.

## 2. Aturan mutlak
1. Sebelum mengerjakan tugas, baca dokumentasi dengan urutan: "README.md", "PROJECT_STATUS.md", "DECISIONS.md", "TASKS.md", "HANDOVER.md", "AUDIT_CHECKLIST.md", "docs/README.md", lalu dokumen teknis yang relevan. Baca "CHANGELOG.md", "SPS_MASTER_WORKLOG.md", dan "PANDUAN-PENGGUNA-FINAL-V1.md" jika riwayat perubahan atau panduan pengguna diperlukan.
2. Jangan membangun ulang aplikasi atau mengganti arsitektur tanpa persetujuan tertulis pemilik.
3. Jangan mengubah kode, database, konfigurasi, deployment, atau data operasional kecuali tugas dan persetujuannya secara eksplisit mengizinkan.
4. Jangan melakukan operasi destruktif (DROP, DELETE massal, TRUNCATE, reset, force-push, penghapusan file) tanpa persetujuan eksplisit.
5. Jangan mengarang hasil pemeriksaan, pengujian, status fitur, atau detail skema.
6. Gunakan `BELUM DIVERIFIKASI` jika bukti belum tersedia.
7. Jangan menganggap keberadaan file/fungsi sebagai bukti bahwa fitur berjalan benar.
8. Jangan memasukkan password, token, API key rahasia, Secret Key, `service_role`, JWT secret, atau kredensial ke Git.
9. Jangan menampilkan data pribadi santri, bukti pembayaran, atau isi backup dalam dokumentasi.
10. Pertahankan keputusan teknis yang tercatat di `DECISIONS.md`. Jika ada alasan untuk mengubahnya, ajukan keputusan terlebih dahulu.

## 3. Prosedur awal setiap sesi
- Periksa branch dan commit aktif.
- Baca dokumen status dan handover.
- Periksa `git status`/perubahan yang belum disimpan jika alat tersedia.
- Cocokkan dokumen dengan kondisi repository aktual.
- Catat asumsi dan hal yang belum diverifikasi.
- Jangan mengulang pertanyaan yang jawabannya sudah tercatat.

## 4. Cara bekerja

- Gabungkan beberapa pekerjaan yang saling berkaitan dalam satu tahap apabila aman dan efisien.
- Berikan instruksi secara berurutan, lengkap, dan praktis.
- Utamakan perubahan minimal yang mudah ditinjau.
- Jangan memecah pekerjaan menjadi banyak balasan jika dapat diselesaikan dalam satu instruksi yang jelas.
- Untuk perubahan kode, jelaskan file yang diubah, alasan, dampak, dan cara verifikasi.
- Untuk perubahan database, tampilkan SQL lengkap untuk ditinjau dan tunggu persetujuan.
- Jangan menjalankan SQL mutasi saat tugas hanya audit.
- Jangan menandai pengujian berhasil kecuali benar-benar dijalankan dan hasilnya tersedia.
- Jangan mengulang pemeriksaan yang masih valid tanpa alasan teknis.
- Tetap pisahkan pekerjaan apabila perubahan berisiko saling bertabrakan atau membutuhkan hasil pengujian sebelumnya.

## 5. Git dan pergantian AI
- Jangan langsung bekerja di `main` untuk perubahan besar.
- Usulkan branch khusus dan Pull Request untuk perubahan berikutnya; tunggu persetujuan pemilik sebelum membuatnya.
- Jangan commit kode atau dokumentasi tanpa persetujuan yang sesuai.
- Sebelum serah terima, perbarui `PROJECT_STATUS.md`, `TASKS.md`, `CHANGELOG.md`, dan `HANDOVER.md`.
- Catat commit SHA, file yang berubah, pemeriksaan yang dijalankan, hasil, serta pekerjaan tersisa.
- AI penerus harus membaca dokumen repository; jangan mengandalkan percakapan AI sebelumnya.

## 6. Batasan pemilik
Pemilik mengerjakan project melalui HP Android dengan keyboard dan mouse Bluetooth. Berikan langkah sederhana, ringkas, dan bisa dilakukan melalui browser GitHub bila tindakan manual diperlukan. Jangan meminta terminal, Python lokal, atau komputer kecuali pemilik mengubah batasan ini.

## 7. Status bukti
Gunakan istilah:
- `TERVERIFIKASI`: didukung bukti langsung dan dapat ditunjukkan.
- `TERVERIFIKASI SEBAGIAN`: sebagian aspek telah diperiksa.
- `BELUM DIVERIFIKASI`: bukti belum cukup.
- `BELUM DILAKUKAN`: pemeriksaan/pengujian belum dijalankan.
- `GAGAL`: pengujian benar-benar dijalankan dan gagal.

## 8. Sumber kebenaran
Urutan prioritas:
1. Kondisi aktual repository dan database yang diakses secara sah.
2. Hasil pengujian terbaru yang dapat direproduksi.
3. Dokumen project yang sudah dicocokkan dengan kondisi aktual.
4. Worklog dan percakapan lama sebagai petunjuk, bukan bukti tunggal.

Jika dokumen bertentangan dengan kode atau database, jangan menebak. Laporkan konflik dan minta keputusan.
