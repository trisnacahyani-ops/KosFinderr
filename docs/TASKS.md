# TASKS – KOSFINDER

## SLICE 1 – Daftar dan Detail Kos (Wajib)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Pengujian | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T01 | Inisialisasi konfigurasi Supabase (`--dart-define`) pada aplikasi | US-01 / AC 1 | `lib/core/supabase_config.dart`, `lib/main.dart` | Jalankan aplikasi di emulator dan pastikan inisialisasi Supabase berhasil tanpa error | DONE |
| T02 | Membuat model `KosModel` dengan `fromJson` dan `toJson` | US-01, US-04 / AC 1, AC 4 | `lib/models/kos_model.dart` | Jalankan unit test parsing JSON ke `KosModel` dan sebaliknya | DONE |
| T03 | Membuat `KosRepository` untuk mengambil daftar dan detail kos dari Supabase | US-01, US-04 / AC 1, AC 4 | `lib/repositories/kos_repository.dart` | Uji pemanggilan `getAllKos()` dan `getKosById()` terhadap data Supabase | DONE |
| T04 | Membuat `KosProvider` untuk state daftar kos, loading, error, dan data kosong | US-01 / AC 1 | `lib/providers/kos_provider.dart`, `lib/main.dart` | Uji perubahan state `isLoading`, `errorMessage`, dan list kos pada `KosProvider` | DONE |
| T05 | Membuat halaman daftar kos (`KosListScreen`) dan komponen `KosCard` | US-01 / AC 1 | `lib/screens/kos_list_screen.dart`, `lib/widgets/kos_card.dart` | Buka aplikasi dan verifikasi daftar kos, loading, pesan error, dan pesan data kosong sesuai AC 1 | DONE |
| T06 | Membuat halaman detail kos (`KosDetailScreen`) dan navigasi dari daftar kos | US-04 / AC 4 | `lib/screens/kos_detail_screen.dart`, `lib/screens/kos_list_screen.dart` | Tekan salah satu item kos dan pastikan halaman detail menampilkan informasi lengkap sesuai AC 4 | DONE |

---

## SLICE 2 – Pencarian dan Filter (Wajib)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Pengujian | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T07 | Menambahkan logika pencarian area (case-insensitive) pada `KosProvider` | US-02 / AC 2 | `lib/providers/kos_provider.dart` | Uji pencarian area dengan huruf besar, huruf kecil, dan kombinasi keduanya | DONE |
| T08 | Menambahkan logika filter berdasarkan harga maksimal pada `KosProvider` | US-03 / AC 3 | `lib/providers/kos_provider.dart` | Uji filter harga maksimal dan pastikan hanya kos dengan harga <= batas yang tampil | DONE |
| T09 | Menambahkan UI kolom pencarian, filter harga maksimal, dan pesan hasil pencarian kosong | US-02, US-03 / AC 2, AC 3 | `lib/screens/kos_list_screen.dart`, `lib/widgets/kos_filter_bar.dart` | Masukkan kata kunci area dan harga maksimal di layar, lalu verifikasi hasil dan tampilan saat hasil kosong | DONE |

---

## SLICE 3 – Login Pemilik (Wajib)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Pengujian | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T10 | Membuat `ProfileModel` dan `AuthRepository` untuk registrasi, login, logout, dan sesi | US-05, US-06 / AC 5, AC 6 | `lib/models/profile_model.dart`, `lib/repositories/auth_repository.dart` | Uji fungsi register, login, logout, dan cek sesi aktif ke Supabase Auth | DONE |
| T11 | Membuat `AuthProvider` untuk mengelola state autentikasi pemilik kos | US-05, US-06 / AC 5, AC 6 | `lib/providers/auth_provider.dart`, `lib/main.dart` | Uji state login, logout, dan pesan error autentikasi pada `AuthProvider` | DONE |
| T12 | Membuat `RegisterScreen`, `LoginScreen`, dan tombol logout dengan tetap mempertahankan akses daftar kos tanpa login | US-01, US-05, US-06 / AC 1, AC 5, AC 6 | `lib/screens/register_screen.dart`, `lib/screens/login_screen.dart`, `lib/screens/kos_list_screen.dart` | Uji registrasi, login, logout, dan pastikan daftar kos tetap bisa diakses saat belum login | DONE |

---

## SLICE 4 – Pengelolaan Kos (Wajib)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Pengujian | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T13 | Menambahkan `getMyKos`, `createKos`, `updateKos`, dan `deleteKos` di `KosRepository` dan `KosProvider` | US-07, US-08, US-09, US-10 / AC 7, AC 8, AC 9, AC 10 | `lib/repositories/kos_repository.dart`, `lib/providers/kos_provider.dart` | Uji operasi CRUD ke Supabase dan verifikasi RLS menolak akses ke data milik `owner_id` lain | DONE |
| T14 | Membuat `OwnerDashboardScreen` untuk menampilkan daftar kos milik pemilik yang login | US-07 / AC 7 | `lib/screens/owner_dashboard_screen.dart` | Login sebagai pemilik dan pastikan hanya kos milik akun tersebut yang tampil sesuai AC 7 | DONE |
| T15 | Membuat `KosFormScreen` untuk menambah dan mengubah data kos milik sendiri | US-08, US-09 / AC 8, AC 9 | `lib/screens/kos_form_screen.dart`, `lib/screens/owner_dashboard_screen.dart` | Tambah kos baru dan ubah kos milik sendiri, lalu verifikasi perubahan di Supabase sesuai AC 8 dan AC 9 | DONE |
| T16 | Menambahkan fitur hapus kos milik sendiri dengan dialog konfirmasi pada `OwnerDashboardScreen` | US-10 / AC 10 | `lib/screens/owner_dashboard_screen.dart` | Hapus kos milik sendiri dengan konfirmasi dan pastikan data terhapus di Supabase sesuai AC 10 | DONE |

---

## SLICE 5 – Bonus

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Pengujian | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T17 | Menampilkan jumlah kamar tersedia dan status "Penuh" jika jumlah kamar nol | US-04 / AC 4 | `lib/widgets/kos_card.dart`, `lib/screens/kos_detail_screen.dart` | Buka daftar dan detail kos dengan `available_rooms = 0` dan `> 0`, pastikan status "Penuh" tampil saat nol | DONE |
| T18 | Menambahkan pengelolaan jumlah kamar tersedia pada `OwnerDashboardScreen` | US-09 / AC 9 | `lib/screens/owner_dashboard_screen.dart`, `lib/providers/kos_provider.dart` | Ubah jumlah kamar tersedia dari dashboard pemilik dan pastikan data di Supabase terbarui | DONE |
