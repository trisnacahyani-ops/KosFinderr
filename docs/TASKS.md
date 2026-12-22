# TASKS – KOSFINDER

## SLICE 1 – DAFTAR DAN DETAIL KOS (WAJIB)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Menguji | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T01 | Inisialisasi konfigurasi Supabase pada aplikasi Flutter | US-01 / AC 1 | `lib/core/supabase_config.dart`, `lib/main.dart` | Jalankan aplikasi di emulator dan pastikan inisialisasi Supabase berhasil tanpa error | TODO |
| T02 | Membuat model data `KosModel` dengan `fromJson` dan `toJson` | US-01, US-04 / AC 1, AC 4 | `lib/models/kos_model.dart` | Jalankan unit test parsing JSON ke `KosModel` dan sebaliknya | TODO |
| T03 | Membuat `KosRepository` untuk mengambil daftar dan detail kos dari Supabase | US-01, US-04 / AC 1, AC 4 | `lib/repositories/kos_repository.dart` | Uji pemanggilan `getAllKos()` dan `getKosById()` terhadap data Supabase | TODO |
| T04 | Membuat `KosProvider` untuk state daftar kos, loading, error, dan data kosong | US-01 / AC 1 | `lib/providers/kos_provider.dart`, `lib/main.dart` | Uji perubahan state `isLoading`, `errorMessage`, dan list kos pada `KosProvider` | TODO |
| T05 | Membuat halaman daftar kos dan komponen kartu kos | US-01 / AC 1 | `lib/screens/kos_list_screen.dart`, `lib/widgets/kos_card.dart` | Buka aplikasi dan verifikasi daftar kos, loading state, pesan error, dan pesan kosong tampil sesuai AC 1 | TODO |
| T06 | Membuat halaman detail kos | US-04 / AC 4 | `lib/screens/kos_detail_screen.dart`, `lib/screens/kos_list_screen.dart` | Tekan salah satu item kos pada daftar dan pastikan halaman detail menampilkan informasi lengkap sesuai AC 4 | TODO |

---

## SLICE 2 – PENCARIAN DAN FILTER (WAJIB)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Menguji | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T07 | Menambahkan logika pencarian area pada `KosProvider` | US-02 / AC 2 | `lib/providers/kos_provider.dart` | Uji pencarian dengan kata kunci area yang cocok dan tidak cocok | TODO |
| T08 | Menambahkan logika filter harga dan fasilitas pada `KosProvider` | US-03 / AC 3 | `lib/providers/kos_provider.dart` | Uji kombinasi filter harga dan fasilitas pada `KosProvider` | TODO |
| T09 | Menambahkan UI kolom pencarian, filter harga/fasilitas, dan penanganan hasil kosong | US-02, US-03 / AC 2, AC 3 | `lib/screens/kos_list_screen.dart`, `lib/widgets/kos_filter_bar.dart` | Masukkan kata kunci area serta pilih filter harga/fasilitas di layar dan verifikasi hasil sesuai AC 2 dan AC 3 | TODO |

---

## SLICE 3 – LOGIN PEMILIK (WAJIB)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Menguji | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T10 | Membuat model `ProfileModel` dan `AuthRepository` untuk registrasi, login, logout, dan sesi | US-05, US-06 / AC 5, AC 6 | `lib/models/profile_model.dart`, `lib/repositories/auth_repository.dart` | Uji fungsi register, login, logout, dan cek sesi aktif ke Supabase Auth | TODO |
| T11 | Membuat `AuthProvider` untuk mengelola state autentikasi pemilik kos | US-05, US-06 / AC 5, AC 6 | `lib/providers/auth_provider.dart`, `lib/main.dart` | Uji state login, logout, dan pesan error autentikasi pada `AuthProvider` | TODO |
| T12 | Membuat halaman registrasi dan login pemilik kos serta tombol logout | US-05, US-06 / AC 5, AC 6 | `lib/screens/login_screen.dart`, `lib/screens/register_screen.dart`, `lib/screens/kos_list_screen.dart` | Lakukan registrasi, login, dan logout di emulator sesuai AC 5 dan AC 6 | TODO |

---

## SLICE 4 – TAMBAH, UBAH, DAN HAPUS KOS (WAJIB)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Menguji | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T13 | Menambahkan method `getMyKos`, `createKos`, `updateKos`, dan `deleteKos` di `KosRepository` dan `KosProvider` | US-07, US-08, US-09, US-10 / AC 7, AC 8, AC 9, AC 10 | `lib/repositories/kos_repository.dart`, `lib/providers/kos_provider.dart` | Uji operasi CRUD ke Supabase dan verifikasi RLS menolak akses ke data milik `owner_id` lain | TODO |
| T14 | Membuat halaman dashboard pemilik kos untuk menampilkan daftar kos miliknya | US-07 / AC 7 | `lib/screens/owner_dashboard_screen.dart` | Login sebagai pemilik dan pastikan hanya kos milik akun tersebut yang tampil sesuai AC 7 | TODO |
| T15 | Membuat halaman form tambah dan edit data kos | US-08, US-09 / AC 8, AC 9 | `lib/screens/kos_form_screen.dart`, `lib/screens/owner_dashboard_screen.dart` | Tambah kos baru dan ubah kos yang ada lalu verifikasi perubahan di Supabase sesuai AC 8 dan AC 9 | TODO |
| T16 | Menambahkan fitur hapus kos dengan konfirmasi pada dashboard pemilik | US-10 / AC 10 | `lib/screens/owner_dashboard_screen.dart` | Tekan hapus pada kos milik sendiri, konfirmasi, dan pastikan data terhapus sesuai AC 10 | TODO |

---

## SLICE 5 – KETERSEDIAAN KAMAR (BONUS)

| ID | Tujuan | Story dan AC | File yang Boleh Diubah | Cara Menguji | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T17 | Menampilkan informasi jumlah ketersediaan kamar pada kartu dan detail kos | US-04 / AC 4 | `lib/widgets/kos_card.dart`, `lib/screens/kos_detail_screen.dart` | Buka daftar dan detail kos, pastikan jumlah kamar tersedia tampil akurat | TODO |
| T18 | Menambahkan kontrol pembaruan cepat ketersediaan kamar pada dashboard pemilik | US-09 / AC 9 | `lib/screens/owner_dashboard_screen.dart`, `lib/providers/kos_provider.dart` | Ubah jumlah kamar tersedia dari dashboard pemilik dan pastikan data di Supabase ikut terbarui | TODO |
