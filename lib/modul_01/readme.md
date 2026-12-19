# Laporan Praktikum Modul 01: Mobile Ecosystem, Flutter Setup & Profile App

- **Nama**: Zakiyyah Maulidana Salsabil
- **NIM**: 362558302119
- **Kelas / Prodi**: 2A / Sarjana Terapan TRPL
- **Mata Kuliah**: Pemrograman Perangkat Bergerak (Semester 3)

---

## 1. Ringkasan Aktivitas
Rangkaian praktikum Modul 01 dimulai dengan pengenalan lanskap serta ekosistem pengembangan aplikasi mobile. Selanjutnya, pembahasan masuk ke tahap persiapan lingkungan kerja—mencakup instalasi dan konfigurasi Flutter SDK, pengaturan IDE (Android Studio/VS Code), serta penyambungan perangkat fisik Samsung Galaxy A13 melalui USB Debugging untuk kebutuhan uji coba langsung.

Setelah lingkungan pengembangan siap, praktikum berlanjut ke pembuatan proyek Profile App dasar di Flutter. Pada bagian ini, dibahas anatomi direktori proyek Flutter, pemanfaatan stateless widget, dan perancangan layout menggunakan `Column`, `Row`, `Container`, serta `CircleAvatar`. Materi juga mencakup pemuatan aset gambar dari penyimpanan lokal dan alur dasar kontrol versi menggunakan Git.

## 2. Bukti Tangkapan Layar (Running App)
[Sertakan minimal 2 screenshot bukti aplikasi profil berjalan di emulator atau HP fisik Anda]

![Screenshot Running 1](../../screenshots/running_01.png)
![Screenshot Running 2](../../screenshots/running_02.png)

## 3. Kendala yang Dihadapi & Solusinya
- **Kendala**: Build perdana atau proses menjalankan aplikasi ke perangkat fisik/emulator terasa sangat lambat (sempat tertahan di `Running Gradle task 'assembleDebug'`).

- **Solusi**: Memastikan jaringan internet tetap stabil saat pengunduhan dependensi Gradle pertama kali, serta menyesuaikan alokasi memori RAM Gradle melalui berkas `gradle.properties`.

## 4. Jawaban Pertanyaan Refleksi
1. **Pilihan Native vs Flutter**: Flutter lebih unggul dari sisi efisiensi karena memungkinkan pengembangan Android dan iOS dari satu basis kode. Iterasi slicing antarmuka juga lebih gesit berkat Hot Reload, sehingga mengurangi waktu tunggu kompilasi berulang dibanding pendekatan Native.

2. **Prinsip UI = f(state)**: Antarmuka merupakan fungsi langsung dari state yang berlaku saat itu. Pengembang tidak perlu memanipulasi elemen UI secara manual satu per satu; ketika state diperbarui, Flutter akan menyusun ulang tampilan agar selaras dengan data terkini.

3. **Pentingnya Conventional Commits**: Penerapan pola commit terstruktur (misalnya `feat:` atau `fix:`) menjadikan log Git jauh lebih informatif. Hal ini mempermudah anggota tim menelusuri perubahan, mempercepat proses review kode, dan mendukung penyusunan changelog secara otomatis.