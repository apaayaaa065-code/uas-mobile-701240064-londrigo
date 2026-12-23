# LONDRIGO

**Aplikasi Pemesanan Jasa Laundry Berbasis Flutter**

Londrigo merupakan aplikasi pemesanan jasa laundry berbasis mobile yang dikembangkan menggunakan Flutter. Aplikasi ini dirancang untuk memudahkan pengguna melihat layanan laundry, memilih layanan, memasukkan layanan ke keranjang, melakukan checkout, serta mengelola riwayat pesanan.

Project ini dibuat sebagai pemenuhan tugas UAS Pemrograman Mobile SI 5C. Skenario layanan laundry yang digunakan merupakan simulasi untuk keperluan pengembangan aplikasi.

## 1. Fitur Aplikasi

- Registrasi akun pengguna.
- Login dan logout menggunakan Firebase Authentication.
- Beranda aplikasi.
- Katalog layanan laundry dari REST API.
- Pencarian layanan.
- Detail layanan laundry.
- Keranjang belanja menggunakan Provider.
- Checkout dan validasi formulir.
- Penyimpanan pesanan menggunakan Cloud Firestore.
- Riwayat dan detail pesanan.
- Edit pesanan.
- Hapus pesanan dengan konfirmasi.

## 2. Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework aplikasi |
| Dart | Bahasa pemrograman |
| Firebase Authentication | Autentikasi pengguna |
| Cloud Firestore | Penyimpanan pesanan |
| REST API | Mengambil data layanan |
| MockAPI | Penyedia data layanan |
| Provider | Manajemen state |
| HTTP | Menghubungkan aplikasi dengan API |
| GitHub | Penyimpanan source code |

## 3. Struktur Folder Project

```text
londrigo/
├── lib/
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── services/
│   ├── firebase_options.dart
│   └── main.dart
├── screenshot/
├── test/
├── README.md
└── pubspec.yaml
```

## 4. Persyaratan Menjalankan Aplikasi

- Flutter SDK.
- Dart SDK.
- Visual Studio Code atau Android Studio.
- Extension Flutter dan Dart.
- Koneksi internet.
- Konfigurasi Firebase.

## 5. Cara Menjalankan Aplikasi

Clone repository:

```bash
git clone https://github.com/apaayaaa065-code/uas-mobile-701240064-londrigo.git
```

Masuk ke folder project:

```bash
cd uas-mobile-701240064-londrigo
```

Install dependency:

```bash
flutter pub get
```

Periksa kode:

```bash
flutter analyze
```

Jalankan aplikasi:

```bash
flutter run
```

## 6. Konfigurasi Firebase dan REST API

### Firebase

Londrigo menggunakan Firebase Authentication untuk registrasi dan login pengguna serta Cloud Firestore untuk menyimpan data pesanan.

### REST API

Data katalog layanan diambil dari MockAPI melalui endpoint:

```text
https://6b24ecb2b0d81f3ce2a09be7.mockapi.io/SERVICES
```

Data layanan diproses menggunakan model `Service` dengan fungsi `fromJson()` dan `toJson()`.

## 7. Dokumentasi Tampilan Aplikasi

Berikut merupakan dokumentasi tampilan aplikasi Londrigo berdasarkan screenshot aplikasi.

### Halaman Login

![Halaman Login](screenshot/login.png.png)

### Halaman Registrasi

![Halaman Registrasi](screenshot/register.png.png)

### Halaman Daftar Akun

![Daftar Akun](screenshot/daftar%20aku.png.png)

### Halaman Beranda

![Halaman Beranda](screenshot/home.png.png)

### Halaman Katalog Layanan

![Katalog Layanan](screenshot/katalog.png.png)

### Halaman Detail Layanan

![Detail Layanan](screenshot/detail_layanan.png.png)

### Halaman Keranjang

![Keranjang](screenshot/keranjang.png.png)

### Halaman Keranjang Saya

![Keranjang Saya](screenshot/keranjang_saya.png.png)

### Halaman Checkout

![Checkout](screenshot/checkout.png.png)

### Halaman Riwayat Pesanan

![Riwayat Pesanan](screenshot/riwayat_pesanan.png.png)

### Halaman Riwayat Pesanan Lainnya

![Riwayat Pesanan](screenshot/riwayat%20pesanan.png.png)

### Halaman Detail Pesanan

![Detail Pesanan](screenshot/detail_pesanan.png.png)

### Halaman Edit Pesanan

![Edit Pesanan](screenshot/edit_pesanan.png.png)

### Konfirmasi Hapus Pesanan

![Hapus Pesanan](screenshot/hapus_pesanan.png.png)

## 8. Pengujian Aplikasi

Pengujian dilakukan secara langsung pada fitur aplikasi untuk memastikan setiap fungsi berjalan sesuai kebutuhan.

Fitur yang telah diuji:

- Registrasi, login, dan logout.
- Pengambilan data layanan melalui REST API.
- Pencarian dan detail layanan.
- Penambahan, pengurangan, dan penghapusan layanan dari keranjang.
- Validasi formulir checkout.
- Penyimpanan pesanan ke Cloud Firestore.
- Tampilan riwayat dan detail pesanan.
- Pengeditan dan penghapusan pesanan.

## 9. Identitas Project

**Nama Aplikasi:** Londrigo  
**Mata Kuliah:** Pemrograman Mobile  
**Kelas:** SI 5C  
**Jenis Project:** Tugas Ujian Akhir Semester (UAS)

---

*Londrigo — Solusi pemesanan layanan laundry yang praktis dan mudah digunakan.*

## Informasi Rilis

Versi aplikasi: v1.0.0

Aplikasi Londrigo merupakan aplikasi pemesanan jasa laundry
yang dikembangkan menggunakan Flutter dan Firebase.

Fitur utama:
- Registrasi dan login pengguna
- Katalog layanan laundry
- Keranjang pemesanan
- Checkout pesanan
- Riwayat pesanan
- Edit dan hapus pesanan
