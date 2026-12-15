# MindCase
**Every Clue Has a Story.**

## Deskripsi Aplikasi

MindCase adalah game investigasi detektif berbasis mobile yang mengajak pemain untuk memecahkan kasus melalui pengumpulan barang bukti, wawancara saksi, pemecahan sandi, dan analisis hubungan antarpetunjuk. Pemain harus menentukan pelaku, motif, dan bukti pendukung untuk menyelesaikan investigasi.

Aplikasi ini dikembangkan sebagai project Ujian Akhir Semester (UAS).

## Fitur Utama

- Registrasi, login, dan profil pengguna.
- Pemilihan kasus berdasarkan tingkat kesulitan.
- Investigasi solo dan simulasi tim.
- Pemeriksaan barang bukti dan pemecahan sandi.
- Wawancara saksi.
- Papan bukti interaktif.
- Simulasi chat diskusi tim.
- Penentuan putusan dan perhitungan skor.

## Teknologi

- **Frontend:** Flutter & Dart
- **Backend:** Laravel 12 & PHP
- **Database:** MySQL
- **Autentikasi:** Laravel Sanctum
- **Komunikasi:** REST API

## Struktur Project

```text
MindCase/
├── app/          # Frontend Flutter
├── backend/      # Backend Laravel
├── database/     # Script database SQL
└── README.md
```

## Cara Menjalankan Aplikasi

### 1. Clone Repository

```bash
git clone https://github.com/uti52/MindCase.git
cd MindCase
```

### 2. Konfigurasi Database

- Aktifkan Apache dan MySQL melalui XAMPP.
- Buka phpMyAdmin.
- Buat database dengan nama `mindcase_db`.

### 3. Menjalankan Backend

Buka terminal pertama:

```bash
cd backend
composer install
```

Salin file `.env.example` menjadi `.env`, kemudian sesuaikan konfigurasi database:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=mindcase_db
DB_USERNAME=root
DB_PASSWORD=
```

Jalankan perintah berikut:

```bash
php artisan key:generate
php artisan migrate
php artisan serve --host=0.0.0.0 --port=8000
```

### 4. Menjalankan Frontend

Buka terminal kedua dari folder utama MindCase:

```bash
cd app
flutter pub get
flutter devices
```

**Android Emulator**

Aktifkan emulator melalui Android Studio, kemudian jalankan:

```bash
flutter run -d emulator-5554 --dart-define=API_URL=http://10.0.2.2:8000/api
```

Sesuaikan ID emulator dengan hasil `flutter devices`.

**Google Chrome**

```bash
flutter run -d chrome --dart-define=API_URL=http://localhost:8000/api
```

Pastikan backend Laravel dan MySQL tetap berjalan selama aplikasi digunakan.

## Database

Script database tersedia pada folder `database/`, sedangkan Laravel Migration tersedia pada `backend/database/migrations/`.

## Catatan

Autentikasi dan profil pengguna menggunakan Laravel dan MySQL. Data kasus, progres investigasi, serta simulasi multiplayer masih dikelola secara lokal pada Flutter.
