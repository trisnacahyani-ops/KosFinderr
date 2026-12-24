# AGENTS.md — Aturan Kerja AI Agent (KosFinder)

## 1. Identitas dan Tujuan Project
- **Nama Project:** KosFinder
- **Tujuan:** Aplikasi mobile Android untuk membantu pencari kos menemukan, mencari, memfilter, dan melihat detail kos di sekitar kampus tanpa login, serta membantu pemilik kos mengelola data kos miliknya setelah login.
- **Acuan Utama:** Seluruh pekerjaan harus mengikuti dokumen `docs/input/ide.md`, `docs/PRD.md`, `docs/ARCHITECTURE.md`, dan `docs/TASKS.md` sesuai Worksheet 11b.

## 2. Teknologi yang Digunakan
- **Framework:** Flutter (target Android)
- **Bahasa:** Dart
- **State Management:** Provider
- **Backend & Auth:** Supabase (Supabase Auth + PostgreSQL)

## 3. Struktur dan Tanggung Jawab Folder
- `lib/core/`: Konfigurasi inti, konstanta, inisialisasi Supabase, helper/utilitas bersama.
- `lib/models/`: Representasi data (model) dan serialisasi `fromJson` / `toJson`.
- `lib/repositories/`: Akses data langsung ke Supabase (Auth & PostgreSQL).
- `lib/providers/`: Pengelolaan state UI (`ChangeNotifier`), loading state, error state, dan pemanggilan repository.
- `lib/screens/`: Halaman/tampilan utama aplikasi.
- `lib/widgets/`: Komponen UI yang dapat digunakan ulang.
- `supabase/migrations/`: Skrip SQL skema database dan policy RLS.

## 4. Aturan Penulisan Kode Dart dan Flutter
- Gunakan penamaan yang jelas, konsisten, dan sesuai konvensi Dart (`camelCase` untuk variabel/fungsi, `PascalCase` untuk kelas, `snake_case` untuk nama file).
- Jaga agar widget tetap ringkas dan modular.
- Jangan menambahkan package baru di `pubspec.yaml` tanpa persetujuan pengguna.

## 5. Aturan Penggunaan Provider
- Gunakan `Provider` (`ChangeNotifier`) untuk mengelola state aplikasi.
- State `isLoading`, `errorMessage`, dan data list/detail dikelola di dalam Provider.
- Panggil `notifyListeners()` hanya ketika state berubah.

## 6. Aturan Pemisahan Screen, Provider, Repository, dan Model
- **Screen / Widget** tidak boleh memanggil Supabase client secara langsung; gunakan Provider.
- **Provider** tidak boleh melakukan query SQL/Supabase langsung; gunakan Repository.
- **Repository** bertugas berkomunikasi dengan Supabase dan mengembalikan Model atau melempar exception yang jelas.
- **Model** hanya berisi struktur data dan konversi JSON.

## 7. Aturan Komunikasi dengan Supabase
- Gunakan `Supabase.instance.client` melalui Repository.
- Tangani error jaringan, autentikasi, dan database dengan `try-catch` yang jelas.

## 8. Aturan Keamanan API Key dan Konfigurasi Rahasia
- **DILARANG** menaruh `service_role` key di dalam kode Flutter atau repositori.
- Gunakan hanya `SUPABASE_URL` dan `SUPABASE_ANON_KEY` pada sisi klien.
- Jangan pernah melakukan hardcode password, token, atau secret di dalam kode.
- Pastikan file `.env` (jika digunakan) selalu diabaikan oleh `.gitignore`.

## 9. Aturan Row Level Security (RLS)
- Setiap tabel di Supabase wajib mengaktifkan RLS (`ENABLE ROW LEVEL SECURITY`).
- Pencari kos hanya memiliki akses baca (`SELECT`) pada data kos publik.
- Pemilik kos hanya dapat membuat, mengubah, dan menghapus data kos yang memiliki `owner_id = auth.uid()`.
- Data profil (`profiles`) hanya dapat dibaca dan diubah oleh pemilik akun itu sendiri (`id = auth.uid()`).

## 10. Aturan Pengujian & Definition of Done
- Setiap fitur utama harus diuji sesuai Acceptance Criteria pada `docs/PRD.md`.
- **Definition of Done (DoD)** untuk setiap task:
  - `flutter analyze` bersih (tanpa error/warning baru).
  - `flutter test` lulus.
  - Aplikasi berhasil dijalankan pada perangkat/emulator Android.
  - Melaporkan secara jujur bagian yang belum diuji (jika ada).

## 11. Aturan Git dan Commit
- **DILARANG** melakukan `git commit` atau `git push` tanpa persetujuan eksplisit dari pengguna.
- Aturan commit: **satu task satu commit**, dan pesan commit wajib menyebut **ID task** (contoh: `feat(T01): inisialisasi konfigurasi supabase`).
- Pastikan tidak ada file sensitif atau secret yang ikut ter-commit.

## 12. Aturan Pengerjaan Task & Perubahan
- **Agent wajib bekerja satu task dalam satu waktu** sesuai urutan pada `docs/TASKS.md`.
- **Dilarang mengubah file di luar cakupan task yang sedang disetujui.**
- Perubahan besar harus direncanakan terlebih dahulu bersama pengguna.
- Selalu pilih solusi paling sederhana yang memenuhi kebutuhan tanpa over-engineering.
- **Wajib meminta persetujuan pengguna** sebelum melanjutkan ke task berikutnya.

## 13. Ketentuan Identitas Halaman About
- Jika aplikasi menyertakan halaman *About*, wajib menampilkan identitas resmi pembuat/kelompok dan informasi mata kuliah Pemrograman Mobile sesuai ketentuan Worksheet 11b.
