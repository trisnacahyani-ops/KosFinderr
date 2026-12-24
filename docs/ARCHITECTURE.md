# ARCHITECTURE – KOSFINDER

## 1. Komponen Aplikasi & Pola Arsitektur
KosFinder menggunakan pola berlapis **Screen → Provider → Repository → Supabase** pada platform Flutter (Android):
- **Screens & Widgets (`lib/screens/`, `lib/widgets/`):** Menampilkan UI, menangkap input, dan mendengarkan state dari Provider (`US-01`–`US-10`).
- **Providers (`lib/providers/`):** `KosProvider` (`US-01`–`US-04`, `US-07`–`US-10`) dan `AuthProvider` (`US-05`, `US-06`) mengelola `isLoading`, `errorMessage`, dan data menggunakan `ChangeNotifier`.
- **Repositories (`lib/repositories/`):** `KosRepository` (`US-01`–`US-04`, `US-07`–`US-10`) dan `AuthRepository` (`US-05`, `US-06`) menjadi satu-satunya penghubung ke `SupabaseClient`.
- **Models (`lib/models/`):** `KosModel` (`US-01`–`US-04`, `US-07`–`US-10`) dan `ProfileModel` (`US-05`, `US-06`) untuk konversi JSON.
- **Backend (Supabase):** Supabase Auth (`US-05`, `US-06`) dan PostgreSQL + RLS (`US-01`–`US-10`).

```mermaid
flowchart TD
    UI["Screens & Widgets"] -->|aksi & listen state| PROV["Provider (ChangeNotifier)"]
    PROV -->|request data| REPO["Repository"]
    REPO -->|fromJson / toJson| MODEL["Models"]
    REPO -->|Auth & Query via --dart-define| SUPA["Supabase (Auth + PostgreSQL + RLS)"]
```

## 2. Daftar Layar dan Alur Navigasi
- `KosListScreen` (Beranda Publik): Menampilkan daftar kos, kolom pencarian area, dan filter harga/fasilitas (`US-01`, `US-02`, `US-03`).
  - Tap item kos → `KosDetailScreen`: Menampilkan detail lengkap kos (`US-04`).
  - Tap ikon/tombol Pemilik → `LoginScreen` (`US-06`) atau `RegisterScreen` (`US-05`).
- `OwnerDashboardScreen` (Setelah Login): Menampilkan daftar kos milik pemilik yang login, tombol logout, serta akses tambah/edit/hapus (`US-06`, `US-07`, `US-10`).
  - Tap Tambah / Edit → `KosFormScreen`: Form tambah atau ubah data kos (`US-08`, `US-09`).

## 3. Rencana Database & Aturan Akses
- **Tabel `profiles`:** `id` (`UUID` PK, FK → `auth.users.id`), `full_name` (`TEXT`), `phone` (`TEXT`), `created_at`, `updated_at` (`TIMESTAMPTZ`).
- **Tabel `kos`:** `id` (`UUID` PK), `owner_id` (`UUID` FK → `profiles.id`), `name` (`TEXT`), `area` (`TEXT`), `address` (`TEXT`), `price` (`INTEGER`, tipe angka bukan teks), `facilities` (`TEXT[]`), `available_rooms` (`INTEGER`), `description` (`TEXT`), `contact_phone` (`TEXT`), `created_at`, `updated_at` (`TIMESTAMPTZ`).
- **Aturan Akses (RLS):**
  - **Melihat (`SELECT`):** Semua pengguna (termasuk pencari tanpa login) dapat melihat data `kos`. Profil hanya dapat dilihat pemiliknya sendiri (`id = auth.uid()`).
  - **Menambah (`INSERT`), Mengubah (`UPDATE`), Menghapus (`DELETE`):** Hanya pemilik kos terautentikasi untuk data dengan `owner_id = auth.uid()`.

## 4. Konfigurasi Supabase (`--dart-define`)
Konfigurasi klien tidak boleh di-hardcode. `SUPABASE_URL` dan `SUPABASE_ANON_KEY` disuntikkan saat build/run menggunakan:
```bash
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```
`service_role` key **dilarang keras** digunakan di aplikasi Flutter.

## 5. Package yang Digunakan
- `provider`: State management berbasis `ChangeNotifier` untuk memisahkan UI dan logika bisnis (`US-01`–`US-10`).
- `supabase_flutter`: SDK resmi untuk autentikasi (`US-05`, `US-06`) dan query PostgreSQL (`US-01`–`US-04`, `US-07`–`US-10`).

## 6. Rencana Build APK & GitHub Release
- Build APK rilis dilakukan dengan menyertakan `--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...` melalui `flutter build apk --release`.
- File APK hasil build (`app-release.apk`) diunggah ke **GitHub Releases** sesuai versi rilis Versi 1.
