# HANDOVER — Serah Terima Pekerjaan SPS

## Identitas
- Project: SPS Al-Huda / SPS MASTER TEMPLATE
- Repository: `masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA`
- Branch yang diaudit: `main`
- Backend: Supabase
- Bahasa kerja: Indonesia
- Pemilik bekerja melalui HP Android; instruksi harus ramah perangkat mobile.

## Status terakhir yang diketahui
Snapshot audit read-only tanggal 19 Desember 2026:
- Repository berisi 47 file.
- Frontend HTML/CSS/JavaScript.
- Supabase PostgreSQL 17, project ID `ctnoeyzthhemozomwimd`.
- 11 tabel public; semua dilaporkan RLS aktif.
- Lima Edge Functions aktif dan sumbernya cocok dengan repository setelah normalisasi newline.
- Dua bucket Storage privat.
- Empat migration tercatat pada Supabase, tetapi arsip SQL tidak ditemukan dalam repository.
- Langkah integrasi inti keringanan dan tagihan dinyatakan BELUM SELESAI dalam `SPS_MASTER_WORKLOG.md`.
- Pengujian aplikasi langsung belum dilakukan dalam audit yang dirangkum.

## Pekerjaan yang sedang berlangsung
Penyusunan dokumentasi MULTI-AI READY. Paket dokumentasi ini masih draft sampai disetujui pemilik dan diunggah melalui proses GitHub yang disepakati.

## Wajib dibaca penerus
1. `AGENTS.md`
2. `README.md`
3. `PROJECT_STATUS.md`
4. `TASKS.md`
5. `DECISIONS.md`
6. `docs/ARCHITECTURE.md`
7. `docs/DATABASE.md`
8. `docs/SECURITY.md`
9. `docs/DEPLOYMENT.md`
10. `HANDOVER.md`

## Batasan penting
- Jangan menganggap dokumentasi draft sebagai bukti deployment atau pengujian.
- Jangan mengubah kode, database, konfigurasi, atau deployment tanpa persetujuan.
- Jangan membuat migration SQL dari tebakan.
- Jangan menyalin rahasia ke dokumentasi.
- Jangan mengubah status Langkah 1 keringanan menjadi selesai tanpa bukti dan persetujuan.

## Prosedur pergantian AI
1. AI saat ini berhenti pada batas tugas yang aman.
2. Perbarui status, task, changelog, decisions (jika ada keputusan baru), dan handover.
3. Catat commit SHA terakhir yang sudah benar-benar ada di GitHub.
4. Catat file berubah dan status commit/pull request.
5. AI penerus membaca seluruh dokumen wajib.
6. AI penerus memeriksa kondisi repository terkini sebelum bekerja.
7. AI penerus menyatakan pemahaman dan daftar ketidakpastian sebelum melakukan perubahan.

## Format catatan sesi
- Tanggal:
- AI/agen:
- Tujuan:
- Branch dan commit awal:
- File/objek yang diperiksa:
- File/objek yang diubah:
- Pengujian/pemeriksaan:
- Hasil:
- Risiko/ketidakpastian:
- Persetujuan yang diperlukan:
- Langkah berikutnya:
