# Laporan Praktikum Modul 03: Navigation & State Management

- **Nama**: ZAKIYYAH MAULIDANA SALSABIL
- **NIM**: 362558320119
- **Kelas / Prodi**: 2A / Sarjana Terapan TRPL
- **Mata Kuliah**: Pemrograman Perangkat Bergerak (Semester 3)

---

## 1. Ringkasan Implementasi
Pada modul ini, saya mengimplementasikan navigasi deklaratif menggunakan GoRouter untuk mengatur perpindahan halaman secara terpusat (seperti dari layar daftar KRS, form tambah mata kuliah, hingga halaman detail). Untuk manajemen state, saya menggunakan Riverpod (StateNotifierProvider) guna mengelola daftar data mata kuliah KRS secara reaktif, sehingga setiap perubahan data langsung memperbarui tampilan antarmuka (UI) secara otomatis tanpa kehilangan state saat bernavigasi.

## 2. Bukti Tangkapan Layar (Running App)
| Layar Daftar KRS (Home) | Formulir Tambah Mata Kuliah | Layar Detail (Error & Retry) |
|---|---|---|
| ![KRS List](../../screenshots/krs_list.png) | ![Add Form](../../screenshots/add_form.png) | ![Detail Error](../../screenshots/detail_error.png) |

## 3. Kendala yang Dihadapi & Solusinya
- **Kendala**: [Contoh: Terjadi exception saat navigasi membaca path parameter]
- **Solusi**: [Contoh: Menyesuaikan penamaan parameter di GoRoute ':code' dengan state.pathParameters['code']]

## 4. Jawaban Pertanyaan Refleksi
1. **Keunggulan Riverpod vs Prop Drilling**: Riverpod memungkinkan akses state secara global langsung dari widget yang membutuhkan tanpa harus mengoper data secara manual melalui konstruktor dari widget induk ke anak (*prop drilling*), sehingga kode menjadi lebih bersih, modular, dan mudah dikelola.
2. **Kapan context.go() digunakan untuk mengganti seluruh tumpukan rute saat ini (*replacement*), cocok untuk halaman utama atau dashboard.
vs context.push()**: digunakan untuk menumpuk halaman baru di atas halaman saat ini dengan tetap menyediakan tombol kembali (*back*), seperti saat membuka form atau halaman detail.
3. **Pentingnya Pola 4-State**: Penerapan 4-state (*Initial, Loading, Success, Error*) sangat penting untuk memberikan umpan balik visual yang jelas kepada pengguna mengenai status pemrosesan data asinkron, serta menyediakan mekanisme penanganan error seperti tombol *coba lagi* agar aplikasi tidak mengalami *crash*.