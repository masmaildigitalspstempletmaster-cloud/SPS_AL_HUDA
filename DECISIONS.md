# DECISIONS — Keputusan dan Fakta Teknis SPS

Dokumen ini hanya mencatat keputusan yang didukung bukti atau konteks project yang sudah disepakati. Bagian yang belum dapat dipastikan ditandai.

## D-001 — Repository utama
- **Keputusan:** gunakan repository yang sudah ada, bukan membuat repository baru.
- **Repository:** `masmaildigitalspstempletmaster-cloud/SPS_AL_HUDA`
- **Branch audit:** `main`
- **Status:** DIKONFIRMASI.

## D-002 — Backend
- **Fakta:** project menggunakan Supabase dengan PostgreSQL.
- **Project ID:** `ctnoeyzthhemozomwimd`.
- **Status:** TERVERIFIKASI saat audit.

## D-003 — Frontend
- **Fakta:** aplikasi berupa HTML, CSS, dan JavaScript browser; tidak terdeteksi framework bundler pada struktur yang diaudit.
- **Status:** TERVERIFIKASI SEBAGIAN. Jangan melakukan migrasi framework tanpa keputusan baru.

## D-004 — Keringanan harus memiliki cakupan periode
- **Prinsip bisnis:** keringanan untuk periode tertentu tidak boleh otomatis mengubah periode lain yang tidak termasuk masa berlaku.
- **Bukti teknis:** tabel `student_payment_concessions`, snapshot pada tagihan, dan fungsi validasi/penerapan keringanan ditemukan.
- **Status:** prinsip bisnis dipertahankan; seluruh skenario operasional BELUM DIVERIFIKASI.

## D-005 — Snapshot tagihan
- **Fakta:** struktur tagihan menyimpan snapshot keringanan/periode sehingga penerapan keringanan dapat direkam pada tagihan.
- **Batas:** jangan menyimpulkan semua kasus perubahan/retroaktif telah benar sebelum diuji.
- **Status:** struktur terverifikasi; perilaku lengkap BELUM DIVERIFIKASI.

## D-006 — Keamanan kredensial
- **Keputusan:** kredensial rahasia tidak boleh disimpan di repository atau dokumentasi.
- **Fakta:** frontend menggunakan Supabase publishable/anon-style public client key; jangan pernah menaruh Secret Key atau `service_role` di frontend.
- **Status:** aturan wajib.

## D-007 — Proses perubahan
- **Keputusan kerja:** audit dan dokumentasi dilakukan tanpa mengubah kode atau database. Perubahan fungsional memerlukan persetujuan pemilik.
- **Status:** DIKONFIRMASI.

## D-008 — Cara kerja pemilik
- **Keputusan operasional:** instruksi harus praktis untuk HP Android; jangan mewajibkan terminal/Python lokal.
- **Status:** DIKONFIRMASI.

## Belum diputuskan
- Strategi branch protection dan kewajiban Pull Request.
- Framework atau bundler (tidak ada keputusan migrasi).
- Test runner/CI.
- Kebijakan retensi backup dan prosedur restore.
- Penanganan migration historis yang belum ada di repository.
- Perubahan privilege database hasil security review.
