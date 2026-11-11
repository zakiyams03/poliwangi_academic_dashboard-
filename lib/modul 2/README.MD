# Laporan Praktikum Modul 02: Declarative UI & Responsive Layout

- **Nama**: [NZakiyyah maulidana salsabil]
- **NIM**: [362558302119]
- **Kelas / Prodi**: 2A / Sarjana Terapan TRPL
- **Mata Kuliah**: Pemrograman Perangkat Bergerak (Semester 3)

---

## 1. Ringkasan Implementasi
Pada praktikum ini dibuat aplikasi Dashboard Akademik TRPL menggunakan Flutter dengan konsep Declarative UI dan Responsive Layout. Data mata kuliah dibuat menggunakan model Course, sedangkan tampilan dipisahkan menjadi HeaderBanner dan CourseCard.

LayoutBuilder digunakan untuk menyesuaikan tampilan berdasarkan lebar layar. Pada layar kurang dari 600 dp digunakan layout satu kolom, sedangkan layar 600 dp atau lebih menggunakan layout dua bagian dengan GridView.

Stack dan Positioned digunakan untuk menampilkan badge SKS pada kartu mata kuliah. Wrap digunakan pada bagian statistik header agar tidak terjadi overflow pada layar sempit. Aplikasi juga menggunakan Material 3 dan menyediakan fitur Dark Mode melalui ThemeData.

## 2. Bukti Tangkapan Layar (Running App)
| Mode Portrait (Light) | Mode Dark Theme | Mode Landscape / Tablet (2 Kolom) |
|---|---|---|
| ![Portrait](./screenshots/running_portrait_light.png) | ![Dark](./screenshots/running_portrait_dark.png) | ![Wide](./screenshots/running_tablet_wide.png) |

## 3. Kendala Layout yang Dihadapi & Solusinya
- **Kendala**: [Contoh: Terjadi RenderFlex overflow pada kartu produk saat deskripsi menu terlalu panjang]
- **Solusi**: [Contoh: Membungkus Text dengan Expanded dan menambahkan maxLines: 2 serta TextOverflow.ellipsis]

## 4. Jawaban Pertanyaan Refleksi
1. **Efisiensi Single-pass BoxConstraints**: [...]
2. **Kriteria Modularisasi Widget**: [...]
3. **Manfaat M3 ThemeData Terpusat**: [...]