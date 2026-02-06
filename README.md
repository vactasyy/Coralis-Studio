# 🚀 Coralis Technical Test - Muhammad Rizky Saputra

Projek ini adalah implementasi sistem autentikasi (Register, Login, & Reset Password) yang dibangun dengan standar industri menggunakan **Flutter (Morpheme Framework)** di sisi mobile dan **Node.js (Express)** di sisi backend.

---

## 🏗️ Arsitektur & Filosofi (Morpheme Framework)
Projek ini dikembangkan menggunakan **Morpheme CLI**. Alasan penggunaan framework ini adalah untuk memastikan aplikasi memiliki struktur yang bersih dan terstandarisasi:

* **Clean Architecture:** Pemisahan tegas antara *Data*, *Domain*, dan *Presentation Layer* agar kode mudah dikelola dan diuji.
* **Modularization:** Setiap fitur terisolasi dengan baik, memudahkan skalabilitas tanpa merusak fitur yang sudah ada.
* **Standardization:** Menjamin konsistensi pola koding (State Management Cubit/BLoC) di seluruh tim pengembangan.
* **Automated Productivity:** Menangani tugas repetitif seperti Localization (l10n), Configuration Environment, dan API Service secara otomatis melalui *Code Generation*.

---

## 🛠️ Tech Stack
* **Mobile:** Flutter (Morpheme CLI, BLoC/Cubit for State Management)
* **Backend:** Node.js (Express.js)
* **Database:** MySQL
* **Environment:** Android Studio Emulator (API 34/35/36)

---

## 📖 Dokumentasi Framework
Untuk informasi lebih lanjut mengenai standarisasi folder dan boilerplate yang digunakan, silakan kunjungi:
👉 [Morpheme Flutter Documentation](https://morphemedesign.github.io/morpheme-flutter-documentation/docs/quick_start)

---

## ⚙️ Panduan Menjalankan Projek (Setup Guide)

### 1. Database Setup (MySQL)
1.  Buka **MySQL Workbench** atau aplikasi manajemen database lainnya.
2.  Buka file `database.sql` yang tersedia di root folder projek ini.
3.  Eksekusi script dengan mengklik ikon **Petir (Execute)**.
4.  Database `coralis_db` dan tabel `users` akan otomatis dibuat.

### 2. Backend Setup (Node.js)
1.  Buka terminal dan masuk ke folder `coralis-backend`.
2.  Instal seluruh library yang diperlukan:
    ```bash
    npm install
    ```
3.  Jalankan server:
    ```bash
    node index.js
    ```
    *Server siap jika muncul log: "🚀 Server jalan di port 3000".*

### 3. Mobile App Setup (Flutter)
**Catatan Penting:** Projek ini sudah menyertakan seluruh file hasil *generate* (`morpheme config`, `l10n`, dll). Anda **TIDAK PERLU** menginstal Morpheme CLI secara global. Cukup gunakan perintah standar Flutter:

1.  Masuk ke direktori projek mobile:
    ```bash
    cd coralis
    ```
2.  Download seluruh dependencies:
    ```bash
    flutter pub get
    ```
3.  **Generate Code (Opsional):** Jika file generated tidak terbaca di editor Anda, jalankan:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
4.  Jalankan aplikasi ke emulator:
    ```bash
    flutter run
    ```

---

## ⚠️ Troubleshooting & Network Configuration
* **IP Endpoint:** Aplikasi dikonfigurasi menggunakan base URL `http://10.0.2.2:3000` agar Android Emulator dapat mengakses server lokal laptop.
* **Koneksi Gagal:** Jika Registrasi tidak berhasil, pastikan server Node.js sudah berjalan dan koneksi database MySQL aktif.
* **Build Error:** Jika terdapat error terkait dependensi Morpheme, pastikan Anda telah menjalankan `flutter pub get` di folder projek mobile.

---

## 📁 Struktur Deliverables
* `coralis/` : Source code Flutter (Morpheme Architecture).
* `coralis-backend/` : Source code Node.js API.
* `database.sql` : Script skema MySQL.
* `README.md` : Dokumentasi instalasi dan arsitektur.

---
**Terima kasih telah meninjau projek ini. Saya siap untuk berdiskusi lebih lanjut mengenai keputusan teknis dan arsitektur yang saya terapkan.**