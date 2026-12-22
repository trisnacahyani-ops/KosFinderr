# ARCHITECTURE – KOSFINDER

## 1. System Overview
- **Gambaran Umum Sistem:** KosFinder adalah aplikasi mobile Android berbasis Flutter yang terhubung ke backend Supabase (PostgreSQL dan Supabase Auth). Aplikasi ini menyediakan akses publik (tanpa login) bagi pencari kos untuk menelusuri data kos, serta akses terautentikasi bagi pemilik kos untuk mengelola data kos miliknya.
- **Tujuan Arsitektur:** Menciptakan struktur kode yang terpisah dengan jelas antar-layer (UI, State Management, Data Access, dan Model) sehingga mudah dirawat, diuji, dan dikembangkan sesuai batasan Versi 1.
- **Jenis Pengguna:**
  1. **Pencari Kos:** Mengakses daftar kos, pencarian area, filter harga/fasilitas, dan detail kos tanpa login.
  2. **Pemilik Kos:** Melakukan registrasi, login, logout, serta CRUD data kos miliknya sendiri.

---

## 2. Technology Stack
- **Flutter:** Framework UI lintas platform dengan target utama Android.
- **Dart:** Bahasa pemrograman utama aplikasi Flutter.
- **Provider:** State management berbasis `ChangeNotifier` untuk menghubungkan UI dengan data.
- **Supabase Auth:** Layanan autentikasi email dan password untuk pemilik kos.
- **Supabase PostgreSQL:** Database relasional untuk menyimpan data `profiles` dan `kos` beserta perlindungan Row Level Security (RLS).

---

## 3. System Architecture
Aplikasi menggunakan arsitektur berlapis (*Layered Architecture*):

1. **Presentation Layer (`screens/` dan `widgets/`):**
   - Menampilkan antarmuka pengguna, menangkap input, dan mendengarkan perubahan state dari Provider.
   - Tidak berkomunikasi langsung dengan Supabase.
2. **State Management Layer (`providers/`):**
   - Mengelola state aplikasi (`isLoading`, `errorMessage`, daftar kos, filter aktif, status autentikasi).
   - Memanggil Repository untuk mengambil atau memodifikasi data, lalu memanggil `notifyListeners()`.
3. **Data Layer (`repositories/`):**
   - Menjadi satu-satunya layer yang berkomunikasi langsung dengan Supabase (`SupabaseClient`).
   - Melakukan query ke tabel PostgreSQL dan operasi autentikasi Supabase Auth.
4. **Model Layer (`models/`):**
   - Merepresentasikan entitas data (`KosModel`, `ProfileModel`) lengkap dengan `fromJson` dan `toJson`.
5. **Backend Layer (Supabase):**
   - Menyediakan autentikasi (Supabase Auth), penyimpanan data (PostgreSQL), dan otorisasi tingkat baris (RLS).

---

## 4. Folder Structure
- `lib/core/`: Konfigurasi inti aplikasi, inisialisasi Supabase, konstanta, dan utilitas.
- `lib/models/`: Kelas model data (`Kos`, `Profile`) dan serialisasi JSON.
- `lib/providers/`: Kelas `ChangeNotifier` untuk state autentikasi dan state data kos.
- `lib/repositories/`: Kelas repository untuk operasi Auth dan CRUD kos ke Supabase.
- `lib/screens/`: Halaman-halaman aplikasi (daftar kos, detail kos, login, register, dashboard pemilik, form kos).
- `lib/widgets/`: Komponen UI reusable (kartu kos, filter bar, loading/error widget).
- `supabase/migrations/`: File SQL migrasi skema database dan kebijakan RLS (`001_init.sql`).

---

## 5. System Flow
1. **Pencari Kos Melihat Daftar Kos:**
   - `Screen` memanggil `KosProvider.fetchKos()`.
   - `KosProvider` memanggil `KosRepository.getAllKos()`.
   - `KosRepository` melakukan `SELECT` ke tabel `kos` di Supabase (akses publik) dan mengembalikan `List<KosModel>`.
2. **Pencari Melakukan Pencarian dan Filter:**
   - `Screen` mengirim kata kunci area, rentang harga, atau fasilitas ke `KosProvider`.
   - `KosProvider` memfilter data (atau memanggil `KosRepository` dengan parameter filter) dan memperbarui state UI.
3. **Pencari Melihat Detail Kos:**
   - Pengguna menekan item kos pada daftar, lalu `Screen` menavigasi ke halaman detail dengan membawa data `KosModel` atau `id` kos.
4. **Pemilik Melakukan Registrasi dan Login:**
   - `Screen` mengirim email dan password ke `AuthProvider`.
   - `AuthProvider` memanggil `AuthRepository.register()` / `login()` ke Supabase Auth.
   - Saat registrasi berhasil, data profil pemilik disimpan ke tabel `profiles`.
5. **Pemilik Menambahkan Kos:**
   - `Screen` form tambah kos mengirim data ke `KosProvider.createKos()`.
   - `KosProvider` meneruskan ke `KosRepository.createKos()` dengan `owner_id` dari user yang sedang login (`auth.uid()`).
6. **Pemilik Mengubah dan Menghapus Kos Miliknya:**
   - `Screen` mengirim perubahan atau permintaan hapus ke `KosProvider` -> `KosRepository`.
   - Supabase memvalidasi melalui RLS bahwa `owner_id == auth.uid()` sebelum mengizinkan `UPDATE` atau `DELETE`.

---

## 6. Database Design

### Tabel `profiles`
Menyimpan informasi profil pemilik kos yang terhubung dengan `auth.users` Supabase.
- `id` (`UUID`, Primary Key, Foreign Key ke `auth.users(id)` ON DELETE CASCADE)
- `full_name` (`TEXT`, NOT NULL)
- `phone` (`TEXT`, NULLABLE)
- `created_at` (`TIMESTAMPTZ`, DEFAULT `now()`)
- `updated_at` (`TIMESTAMPTZ`, DEFAULT `now()`)

### Tabel `kos`
Menyimpan data kos yang dipublikasikan oleh pemilik kos.
- `id` (`UUID`, Primary Key, DEFAULT `gen_random_uuid()`)
- `owner_id` (`UUID`, NOT NULL, Foreign Key ke `profiles(id)` ON DELETE CASCADE)
- `name` (`TEXT`, NOT NULL)
- `area` (`TEXT`, NOT NULL)
- `address` (`TEXT`, NOT NULL)
- `price` (`INTEGER`, NOT NULL, CHECK `price >= 0`)
- `facilities` (`TEXT[]`, NOT NULL, DEFAULT `'{}'`)
- `available_rooms` (`INTEGER`, NOT NULL, DEFAULT `0`, CHECK `available_rooms >= 0`)
- `description` (`TEXT`, NULLABLE)
- `contact_phone` (`TEXT`, NULLABLE)
- `created_at` (`TIMESTAMPTZ`, DEFAULT `now()`)
- `updated_at` (`TIMESTAMPTZ`, DEFAULT `now()`)

### Relasi Tabel
- `auth.users (1)` ─── `(1) profiles` (melalui `profiles.id = auth.users.id`)
- `profiles (1)` ─── `(N) kos` (melalui `kos.owner_id = profiles.id`)

---

## 7. Authentication and Authorization
- **Autentikasi:** Menggunakan Supabase Auth (email & password) khusus untuk pemilik kos. Pencari kos tidak memerlukan sesi login.
- **Otorisasi:**
  - **Pencari Kos (anon/public):** Hanya dapat membaca (`SELECT`) data pada tabel `kos`.
  - **Pemilik Kos (authenticated):** Dapat membaca semua data `kos`, serta hanya dapat melakukan `INSERT`, `UPDATE`, dan `DELETE` pada baris `kos` dengan `owner_id = auth.uid()`.

---

## 8. Security Design
- **Row Level Security (RLS):** Diaktifkan pada tabel `profiles` dan `kos`.
- **Validasi Input:** Validasi form dilakukan di sisi Flutter (kolom wajib, format email, harga/jumlah kamar tidak negatif) dan diperkuat dengan constraint `CHECK` di PostgreSQL.
- **Perlindungan Data Pengguna:** Tabel `profiles` hanya dapat diakses dan diubah oleh pemilik akunnya sendiri (`id = auth.uid()`).
- **Keamanan Key:** Aplikasi Flutter hanya menggunakan `SUPABASE_ANON_KEY` dan `SUPABASE_URL`. `service_role` key **dilarang keras** diletakkan di aplikasi Flutter.

---

## 9. Error Handling
- **Error Koneksi:** Menangkap `SocketException` / timeout pada Repository dan menampilkan pesan yang ramah pengguna di UI melalui `errorMessage` pada Provider.
- **Error Autentikasi:** Menangkap `AuthException` dari Supabase Auth (misal: email sudah terdaftar, password salah) dan menerjemahkannya menjadi pesan yang jelas.
- **Error Database / RLS:** Menangkap `PostgrestException` apabila terjadi pelanggaran constraint atau akses ditolak oleh RLS, tanpa menyebabkan aplikasi crash.

---

## 10. Testing Strategy
- **Unit Testing:** Menguji `fromJson`/`toJson` pada Model serta logika filter dan state pada Provider.
- **Integration Testing:** Menguji alur komunikasi antara Provider dan Repository (menggunakan mock atau environment uji).
- **Functional Testing:** Menguji seluruh skenario Acceptance Criteria pada `docs/PRD.md` secara langsung di emulator/perangkat Android (pencarian, filter, detail, register, login, CRUD kos, dan pembatasan akses RLS).

---

## 11. Architecture Diagram

```mermaid
flowchart TD
    UI["Presentation Layer<br/>(Screens & Widgets)"] -->|memanggil aksi & listen state| PROV["State Management Layer<br/>(Provider / ChangeNotifier)"]
    PROV -->|meminta / mengirim data| REPO["Data Layer<br/>(Repositories)"]
    REPO -->|konversi data| MODEL["Model Layer<br/>(KosModel, ProfileModel)"]
    REPO -->|Auth & Query via Anon Key| SUPA["Backend Layer<br/>(Supabase Auth & PostgreSQL + RLS)"]
```
