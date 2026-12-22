# PRODUCT REQUIREMENTS DOCUMENT (PRD)
## KosFinder

### 1. Product Overview
KosFinder adalah aplikasi mobile berbasis Android yang dikembangkan menggunakan Flutter dan Supabase untuk membantu pencari kos menemukan tempat tinggal di sekitar kampus secara cepat, terpusat, dan mudah dibandingkan. Di sisi lain, KosFinder menyediakan sarana bagi pemilik kos untuk mempublikasikan, memperbarui, dan mengelola informasi kos serta ketersediaan kamar secara mandiri.

Dengan adanya KosFinder, informasi kos tidak lagi tersebar di berbagai media sosial atau grup pesan, sehingga pencari kos dapat langsung melihat daftar, mencari berdasarkan area, memfilter berdasarkan harga dan fasilitas, serta melihat detail kos tanpa harus login. Pemilik kos dapat mengelola data kos miliknya setelah melakukan autentikasi.

---

### 2. Problem Statement
1. **Bagi Pencari Kos:**
   - Informasi kos masih tersebar melalui media sosial, grup WhatsApp, dan informasi dari mulut ke mulut.
   - Pencari kos kesulitan menemukan informasi kos yang terstruktur, membandingkan harga sewa, serta mengetahui fasilitas yang tersedia secara akurat.
2. **Bagi Pemilik Kos:**
   - Pemilik kos kesulitan mempublikasikan informasi kos secara terpusat agar mudah ditemukan calon penyewa.
   - Pemilik kos kesulitan memperbarui informasi kos dan ketersediaan kamar secara cepat dan konsisten.

---

### 3. Target Users
1. **Pencari Kos**
   - Mahasiswa atau masyarakat umum yang membutuhkan tempat tinggal di sekitar kampus.
   - Dapat mengakses informasi kos (melihat daftar, mencari, memfilter, dan melihat detail kos) **tanpa harus login**.
2. **Pemilik Kos**
   - Pemilik atau pengelola kos yang ingin mempublikasikan dan mengelola informasi kos miliknya.
   - **Wajib melakukan registrasi dan login** untuk menambah, mengubah, dan menghapus data kos miliknya sendiri.

---

### 4. Goals and Objectives
- Menyediakan platform terpusat untuk informasi kos di sekitar kampus pada perangkat Android.
- Memudahkan pencari kos dalam menemukan, mencari berdasarkan area, memfilter berdasarkan harga serta fasilitas, dan melihat detail kos tanpa hambatan login.
- Memudahkan pemilik kos dalam mempublikasikan dan memperbarui data kos miliknya secara mandiri dan aman.
- Memastikan keamanan kepemilikan data sehingga pemilik kos hanya dapat mengubah atau menghapus data kos miliknya sendiri melalui mekanisme autentikasi dan Row Level Security (RLS).

---

### 5. Functional Requirements

#### A. Pencari Kos (Tanpa Login)
- **FR-01 Melihat Daftar Kos:** Sistem menampilkan daftar kos yang tersedia dari database Supabase.
- **FR-02 Mencari Kos:** Sistem menyediakan fitur pencarian kos berdasarkan area/lokasi.
- **FR-03 Memfilter Kos:** Sistem menyediakan fitur filter daftar kos berdasarkan rentang harga dan fasilitas yang tersedia.
- **FR-04 Melihat Detail Kos:** Sistem menampilkan halaman detail kos yang berisi informasi lengkap kos (nama, area/alamat, harga, fasilitas, ketersediaan kamar, dan deskripsi/kontak sesuai data tersimpan).

#### B. Pemilik Kos (Wajib Login)
- **FR-05 Registrasi Akun:** Sistem memungkinkan calon pemilik kos mendaftarkan akun baru menggunakan email dan password melalui Supabase Auth.
- **FR-06 Login dan Logout:** Sistem memungkinkan pemilik kos masuk ke akun miliknya dan keluar dari sesi login.
- **FR-07 Melihat Daftar Kos yang Dikelola:** Sistem menampilkan daftar kos yang dimiliki/dikelola oleh pemilik kos yang sedang login.
- **FR-08 Menambahkan Data Kos:** Sistem memungkinkan pemilik kos yang sudah login untuk menambahkan data kos baru.
- **FR-09 Mengedit Data Kos:** Sistem memungkinkan pemilik kos untuk mengubah data kos miliknya sendiri.
- **FR-10 Menghapus Data Kos:** Sistem memungkinkan pemilik kos untuk menghapus data kos miliknya sendiri.

---

### 6. User Stories
- **US-01:** Sebagai pencari kos, saya ingin melihat daftar kos yang tersedia tanpa harus login, sehingga saya dapat langsung menjelajahi pilihan tempat tinggal dengan cepat.
- **US-02:** Sebagai pencari kos, saya ingin mencari kos berdasarkan area, sehingga saya dapat menemukan kos yang dekat dengan kampus atau lokasi yang saya inginkan.
- **US-03:** Sebagai pencari kos, saya ingin memfilter kos berdasarkan harga dan fasilitas, sehingga saya dapat membandingkan dan memilih kos yang sesuai dengan anggaran dan kebutuhan saya.
- **US-04:** Sebagai pencari kos, saya ingin melihat detail informasi kos, sehingga saya mengetahui rincian fasilitas, harga, dan ketersediaan kamar sebelum memutuskan.
- **US-05:** Sebagai pemilik kos, saya ingin melakukan registrasi akun, sehingga saya memiliki akses untuk mempublikasikan dan mengelola kos saya.
- **US-06:** Sebagai pemilik kos, saya ingin melakukan login dan logout, sehingga akun dan data kos saya tetap aman.
- **US-07:** Sebagai pemilik kos, saya ingin melihat daftar kos yang saya kelola, sehingga saya dapat memantau seluruh kos yang sudah saya publikasikan.
- **US-08:** Sebagai pemilik kos, saya ingin menambahkan data kos baru, sehingga calon penyewa dapat menemukan kos saya di aplikasi.
- **US-09:** Sebagai pemilik kos, saya ingin mengubah data kos milik saya sendiri, sehingga informasi harga, fasilitas, dan ketersediaan kamar selalu akurat.
- **US-10:** Sebagai pemilik kos, saya ingin menghapus data kos milik saya sendiri, sehingga kos yang sudah tidak disewakan lagi tidak muncul di daftar.

---

### 7. Acceptance Criteria

#### 1. Melihat Daftar Kos (FR-01)
- **Given** pengguna membuka halaman daftar kos.
- **When** data kos tersedia di database.
- **Then** sistem menampilkan daftar kos beserta ringkasan informasi (nama, area, harga) dari Supabase.
- **Given** pengguna membuka halaman daftar kos.
- **When** tidak ada data kos di database.
- **Then** sistem menampilkan pesan bahwa data kos belum tersedia.

#### 2. Mencari Kos Berdasarkan Area (FR-02)
- **Given** pengguna berada di halaman daftar kos.
- **When** pengguna memasukkan kata kunci area pada kolom pencarian.
- **Then** sistem menampilkan daftar kos yang sesuai dengan area yang dicari.

#### 3. Memfilter Kos Berdasarkan Harga dan Fasilitas (FR-03)
- **Given** pengguna berada di halaman daftar kos.
- **When** pengguna memilih filter harga dan/atau fasilitas tertentu.
- **Then** sistem menampilkan hanya kos yang memenuhi seluruh kriteria filter yang dipilih.

#### 4. Melihat Detail Kos (FR-04)
- **Given** daftar kos ditampilkan pada layar.
- **When** pengguna menekan salah satu item kos.
- **Then** sistem membuka halaman detail kos dan menampilkan informasi lengkap kos tersebut.

#### 5. Registrasi Akun Pemilik Kos (FR-05)
- **Given** pengguna berada di halaman registrasi.
- **When** pengguna mengisi email dan password yang valid lalu menekan tombol daftar.
- **Then** akun baru terdaftar di Supabase Auth dan pengguna diarahkan ke halaman login atau beranda pemilik.

#### 6. Login dan Logout Pemilik Kos (FR-06)
- **Given** pemilik kos memiliki akun terdaftar dan berada di halaman login.
- **When** pemilik kos memasukkan email dan password yang benar lalu menekan tombol login.
- **Then** sesi autentikasi berhasil dibuat dan pemilik kos dapat mengakses halaman pengelolaan kos.
- **Given** pemilik kos sedang dalam keadaan login.
- **When** pemilik kos menekan tombol logout.
- **Then** sesi autentikasi dihapus dan pengguna tidak lagi memiliki akses ke fitur pengelolaan kos.

#### 7. Melihat Daftar Kos yang Dikelola (FR-07)
- **Given** pemilik kos sudah login.
- **When** pemilik kos membuka halaman pengelolaan kos miliknya.
- **Then** sistem hanya menampilkan daftar kos yang dimiliki oleh akun tersebut.

#### 8. Menambahkan Data Kos (FR-08)
- **Given** pemilik kos sudah login dan berada di form tambah kos.
- **When** pemilik kos mengisi seluruh data wajib dengan valid dan menekan tombol simpan.
- **Then** data kos baru tersimpan di database Supabase dengan `owner_id` sesuai akun yang login dan muncul di daftar kos.

#### 9. Mengedit Data Kos Milik Sendiri (FR-09)
- **Given** pemilik kos sudah login dan membuka form edit pada salah satu kos miliknya.
- **When** pemilik kos mengubah data dan menekan tombol simpan.
- **Then** data kos di database Supabase diperbarui dan perubahan tampil di daftar serta detail kos.

#### 10. Menghapus Data Kos Milik Sendiri (FR-10)
- **Given** pemilik kos sudah login dan memilih opsi hapus pada salah satu kos miliknya.
- **When** pemilik kos mengonfirmasi penghapusan.
- **Then** data kos terhapus dari database Supabase dan tidak lagi tampil di daftar kos.

---

### 8. Non-Functional Requirements
- **Security:**
  - Autentikasi pemilik kos menggunakan Supabase Auth.
  - Perlindungan data menggunakan Row Level Security (RLS) di PostgreSQL Supabase agar pemilik kos hanya dapat mengubah dan menghapus data kos miliknya sendiri, sedangkan pencari kos hanya memiliki akses baca (read-only) untuk data publik.
  - API key atau secret tidak boleh diekspos secara tidak aman di dalam repositori publik.
- **Performance:**
  - Pengambilan daftar kos, pencarian, dan filter berjalan responsif dengan loading state yang jelas.
- **Usability:**
  - Antarmuka sederhana, mudah dipahami oleh mahasiswa dan pemilik kos, dengan alur navigasi yang jelas antara mode pencari dan mode pemilik.
- **Reliability:**
  - Aplikasi menangani kondisi gagal koneksi atau error dari server dengan menampilkan pesan error yang informatif tanpa crash.
- **Maintainability:**
  - Struktur kode menggunakan pemisahan layer (`models`, `repositories`, `providers`, `screens`, `widgets`, `core`) sehingga mudah dikembangkan dan dirawat.

---

### 9. Scope and Limitations

#### Termasuk dalam Versi 1:
- Melihat daftar kos, mencari berdasarkan area, memfilter berdasarkan harga dan fasilitas, serta melihat detail kos (tanpa login).
- Registrasi, login, logout, serta CRUD (Tambah, Lihat, Ubah, Hapus) data kos milik sendiri bagi pemilik kos.

#### Tidak Termasuk dalam Versi 1:
- Pembayaran online.
- Fitur chat antara pencari dan pemilik kos.
- Ulasan dan rating kos.
- Rekomendasi berbasis AI.
- Verifikasi identitas pemilik kos.
- Upload foto kos.
- Peta dan navigasi lokasi.

---

### 10. Technical Requirements
- **Framework:** Flutter (target platform Android).
- **Bahasa Pemrograman:** Dart.
- **State Management:** Provider.
- **Autentikasi:** Supabase Auth (untuk pemilik kos).
- **Database:** PostgreSQL melalui Supabase.
- **Keamanan Database:** Row Level Security (RLS) pada tabel terkait di Supabase.

---

### 11. Assumptions and Constraints
- **Assumptions:**
  - Pengguna memiliki koneksi internet aktif untuk mengakses data dari Supabase.
  - Perangkat Android pengguna mendukung versi minimum SDK yang ditetapkan oleh Flutter.
- **Constraints:**
  - Pengembangan versi 1 difokuskan hanya pada platform Android.
  - Tidak menggunakan fitur di luar batasan versi 1 (tanpa pembayaran online, chat, ulasan/rating, AI, verifikasi identitas, upload foto, dan peta).
  - Konfigurasi state management dibatasi menggunakan Provider tanpa menambahkan package state management lain.

---

### 12. Success Metrics
- **SM-01:** Pencari kos dapat melihat daftar, mencari berdasarkan area, memfilter harga/fasilitas, dan membuka detail kos tanpa perlu login dengan tingkat keberhasilan 100% pada skenario uji.
- **SM-02:** Pemilik kos dapat melakukan registrasi, login, menambah, mengubah, dan menghapus data kos miliknya sendiri dengan tingkat keberhasilan 100% pada skenario uji.
- **SM-03:** Aturan RLS terbukti mencegah pengguna yang tidak berhak (atau pemilik kos lain) untuk mengubah maupun menghapus data kos yang bukan miliknya.
- **SM-04:** Aplikasi berjalan stabil di perangkat/emulator Android tanpa crash pada seluruh alur utama versi 1.
