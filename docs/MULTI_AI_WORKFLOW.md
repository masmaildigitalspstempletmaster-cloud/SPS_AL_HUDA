# Workflow MULTI-AI

## Tujuan
Memungkinkan AI berbeda melanjutkan project melalui satu repository tanpa mengandalkan percakapan AI sebelumnya.

## Awal sesi
1. Baca `AGENTS.md`.
2. Baca `PROJECT_STATUS.md`, `TASKS.md`, `DECISIONS.md`, `HANDOVER.md`.
3. Baca dokumen teknis yang relevan.
4. Periksa branch, commit, dan perubahan aktual.
5. Nyatakan apa yang dipahami, apa yang belum pasti, dan rencana aman.

## Selama bekerja
- Satu task terukur pada satu waktu.
- Jangan mengubah scope diam-diam.
- Minta persetujuan sebelum perubahan kode/database/config/deployment.
- Buat perubahan sekecil mungkin.
- Jangan menyimpan rahasia atau data pribadi.
- Catat pengujian yang benar-benar dilakukan, termasuk kegagalan.

## Saat AI utama mendekati limit
1. Hentikan perubahan pada titik aman.
2. Pastikan semua perubahan tersimpan atau jelaskan yang belum tersimpan.
3. Catat branch dan commit SHA aktual.
4. Perbarui `PROJECT_STATUS.md` dan `TASKS.md`.
5. Tambahkan entri `CHANGELOG.md` untuk perubahan yang sudah masuk repository.
6. Perbarui `DECISIONS.md` jika ada keputusan baru yang disetujui.
7. Tulis `HANDOVER.md` berisi tujuan, status, file berubah, pemeriksaan, risiko, dan langkah berikutnya.
8. Jangan menyatakan commit berhasil jika belum ada SHA/tautan commit.

## Saat AI penerus mulai
AI penerus wajib membaca dokumen repository terlebih dahulu dan mengonfirmasi:
- Branch/commit yang menjadi dasar.
- Task aktif.
- File yang telah berubah.
- Pengujian yang telah dijalankan.
- Hal yang belum diverifikasi.
- Persetujuan yang masih diperlukan.

## Git workflow
- Usulkan branch khusus untuk perubahan besar.
- Jangan force-push.
- Jangan mengubah `main` secara langsung untuk pekerjaan berisiko.
- Gunakan Pull Request bila tersedia dan disetujui.
- Jangan membuat branch/PR/commit tanpa izin yang sesuai.

## Uji simulasi AI baru
AI dianggap berhasil memahami project jika tanpa membaca percakapan lama ia dapat:
1. Menyebut repository dan teknologi utama.
2. Menyebut tabel inti dan fungsi backend yang relevan.
3. Menjelaskan status keringanan tanpa mengklaim fitur sudah lulus tes.
4. Menemukan pekerjaan tertunda.
5. Menjelaskan batasan keamanan dan proses persetujuan.
6. Menentukan langkah berikutnya dari `TASKS.md` dan `HANDOVER.md`.
