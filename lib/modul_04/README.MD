# LAPORAN PRAKTIKUM MODUL 04

- **Nama**: Zakiyyah Maulidana Salsabil
- **NIM**: 362558302119
- **Kelas / Prodi**: 2A / Sarjana Terapan TRPL
- **Mata Kuliah**: Pemrograman Perangkat Bergerak (Semester 3)

---

## HTTP dan API pada Flutter

### 1. Pendahuluan

Praktikum Modul 04 mengimplementasikan komunikasi HTTP dan API di dalam aplikasi Flutter. Pemanfaatan API memungkinkan aplikasi menarik data secara langsung dari server eksternal, sehingga tidak lagi terbatas pada data statis lokal. Pada sesi ini, package `http` dipakai untuk mengirim permintaan ke server serta memproses respons JSON menjadi model data yang siap dirender ke layar.

### 2. Tujuan

Tujuan yang ingin dicapai pada praktikum ini adalah:

1. Memahami cara kerja HTTP di lingkungan Flutter.
2. Mampu mengambil data eksternal melalui REST API.
3. Memahami tahapan konversi JSON ke objek/model Dart.
4. Menyajikan data hasil API pada antarmuka aplikasi.
5. Mengelola state *loading* dan *error* ketika proses pengambilan data berlangsung.

### 3. Langkah-Langkah Praktikum

#### 3.1 Menambahkan Package HTTP

Dependensi `http` dipasang lewat terminal menggunakan perintah berikut:

```bash
flutter pub add http
```

Begitu proses instalasi tuntas, package ini siap dimanfaatkan untuk menjalankan berbagai permintaan HTTP di dalam proyek Flutter.

#### 3.2 Membuat Model Announcement

Sebuah kelas model dibuat guna merepresentasikan struktur data pengumuman yang diterima dari API. Melalui metode `fromJson()`, data JSON mentah dipetakan menjadi objek `Announcement`.

Atribut yang digunakan mencakup:

- `id`
- `title`
- `content`
- `author`
- `category`
- `date`
- `readCount`

#### 3.3 Membuat Service API

Berkas `announcement_api.dart` berfungsi menangani pemanggilan ke server memakai `http.get()`.

Permintaan diarahkan menuju endpoint:

```text
[https://jsonplaceholder.typicode.com/posts](https://jsonplaceholder.typicode.com/posts)
```

Respons JSON yang masuk selanjutnya dikonversi menjadi kumpulan objek `Announcement`.

#### 3.4 Menampilkan Data

Data hasil pengambilan dari API dirender di dalam halaman `AnnouncementScreen`.

Beberapa elemen antarmuka yang tersedia pada halaman ini meliputi:

- Judul pengumuman
- Isi pengumuman
- Nomor urut pengumuman
- Tombol refresh
- Indikator *loading*
- Pesan *error* jika permintaan gagal

### 4. Hasil dan Pembahasan

Saat aplikasi dieksekusi, permintaan ke API berjalan sukses dan berhasil menarik data dari server. Data JSON yang diterima kemudian dikonversi menjadi objek `Announcement` dan disajikan dalam wujud kartu (*card*) pada halaman Pengumuman TRPL.

Alur kerja utamanya digambarkan sebagai berikut:

```text
Aplikasi Flutter
       ↓
HTTP GET Request
       ↓
API Server
       ↓
Data JSON
       ↓
Announcement.fromJson()
       ↓
List<Announcement>
       ↓
Ditampilkan pada aplikasi
```

Indikator *loading* juga diterapkan selama pengambilan data agar pengguna tahu proses sedang berlangsung. Apabila permintaan mengalami kendala, layar akan memunculkan pesan *error* lengkap dengan tombol untuk mengulang proses.

### 5. Bukti Tangkapan Layar
Screenshot Modul 04
![Screenshot Modul 04](../../screenshots/modul04.png)

### 6. Kendala dan Solusi

**Kendala:**
Ketika aplikasi dijalankan, data dari API tidak muncul apabila jaringan internet perangkat bermasalah.

**Solusi:**
Memastikan perangkat memiliki koneksi internet aktif sekaligus menambahkan penanganan *error* pada alur request. Tombol *refresh* juga difungsikan agar pengguna bisa memicu pengambilan ulang data saat terjadi kegagalan.

**Kendala lainnya:**
Format balikan dari API berupa JSON sehingga tidak dapat dipakai langsung sebagai objek Flutter.

**Solusi:**
Menyiapkan model `Announcement` beserta fungsi `fromJson()` untuk memetakan data JSON ke objek Dart yang siap diolah aplikasi.

### 7. Kesimpulan

Dari rangkaian praktikum Modul 04, dapat disimpulkan bahwa Flutter mampu menarik data dari API secara efektif dengan bantuan package `http`. Respons berformat JSON dapat diubah menjadi objek menggunakan `fromJson()`, lalu dirender ke dalam tampilan aplikasi. Praktikum ini memperkuat pemahaman dasar mengenai mekanisme komunikasi antara aplikasi Flutter dan server lewat API.