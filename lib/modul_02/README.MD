# Laporan Praktikum Modul 02: Declarative UI & Responsive Layout

- **Nama**: Zakiyyah Maulidana Salsabil
- **NIM**: 362558302119
- **Kelas / Prodi**: 2A / Sarjana Terapan TRPL
- **Mata Kuliah**: Pemrograman Perangkat Bergerak (Semester 3)

---

## 1. Ringkasan Implementasi
Implementasi UI pemesanan KopiKita memanfaatkan beberapa pendekatan di Flutter agar tata letak tetap adaptif dan konsisten di berbagai ukuran layar:
- `LayoutBuilder`: Menyesuaikan struktur layout secara langsung berdasarkan lebar layar yang tersedia saat runtime.
- `Wrap` & `ChoiceChip`: Mengatur daftar kategori (Kopi, Non-Kopi, Makanan) agar turun ke baris berikutnya secara otomatis di layar sempit, sekaligus memperbarui status chip yang aktif.
- `Stack` & `Positioned`: Meletakkan label promo dan rating di atas foto produk secara akurat tanpa mengganggu proporsi kartu.
- `ThemeData` (Material 3): Menyatukan identitas visual—mulai dari warna, bentuk, hingga gaya `Card`, `ChoiceChip`, dan `Button`—di seluruh halaman.

## 2. Bukti Tangkapan Layar (Running App)
| Mode Portrait (Light) | Mode Dark Theme | Mode Landscape / Tablet (2 Kolom) |
|---|---|---|
| ![Portrait](../../screenshots/running_portrait_light.png) | ![Dark](../../screenshots/running_portrait_dark.png) | ![Wide](../../screenshots/running_tablet_wide.png) |

## 3. Kendala Layout yang Dihadapi & Solusinya
- **Kendala**: Proses kompilasi di perangkat fisik sempat gagal akibat error build Kotlin pada `shared_preferences_android`, sehingga aplikasi tidak bisa dijalankan.
- **Solusi**: Membersihkan cache proyek dan Gradle, memuat ulang dependensi lewat `flutter pub get`, lalu mematikan Kotlin incremental compilation di `gradle.properties` sebelum menjalankan ulang `flutter run`.

## 4. Jawaban Pertanyaan Refleksi
1. **Efisiensi Single-pass BoxConstraints**: Pendekatan satu lintasan batasan dari parent ke child membantu Flutter menghitung ukuran dan posisi widget lebih hemat biaya, sehingga penyesuaian layar tidak memicu kalkulasi berulang yang boros.
2. **Kriteria Modularisasi Widget**: Pemecahan widget layak dilakukan saat suatu bagian punya tanggung jawab spesifik, dipakai berulang di beberapa tempat, atau mulai membuat pohon widget utama sulit dirawat.
3. **Manfaat M3 ThemeData Terpusat**: Konfigurasi Material 3 yang terpusat menjaga keseragaman palet dan komponen; perubahan gaya global cukup dilakukan di satu titik tanpa menyunting tiap widget satu per satu.