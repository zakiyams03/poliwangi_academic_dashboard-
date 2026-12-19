# LAPORAN PRAKTIKUM MODUL 05

## Form, Validasi, dan Pengelolaan State pada Flutter

### 1. Pendahuluan

Pada praktikum Modul 05 dilakukan penerapan form, validasi input, navigasi halaman, dan pengelolaan state pada aplikasi Flutter. Praktikum ini menggunakan form untuk menambahkan data tugas dan menampilkan data tersebut pada halaman daftar tugas.

Data tugas disimpan menggunakan `SharedPreferences` dalam bentuk JSON. Selain itu, praktikum ini membahas penggunaan state agar perubahan data dapat ditampilkan kembali pada halaman aplikasi.

### 2. Tujuan

Tujuan dari praktikum ini adalah:

1. Memahami penggunaan form pada Flutter.
2. Memahami proses validasi input pengguna.
3. Memahami navigasi antara halaman daftar dan form.
4. Mengetahui cara menyimpan data menggunakan `SharedPreferences`.
5. Memahami pengelolaan state pada aplikasi Flutter.
6. Mengetahui hubungan antara perubahan data dan pembaruan tampilan.

### 3. Langkah-Langkah Praktikum

#### 3.1 Membuat Model Task

Model `Task` digunakan untuk menampung data tugas yang terdiri dari:

- id
- title
- course
- done
- createdAt
- prioritas

Model dilengkapi dengan fungsi `fromJson()` untuk mengubah JSON menjadi object dan `toJson()` untuk mengubah object menjadi JSON.

#### 3.2 Membuat Form Tambah Tugas

File `add_task_screen.dart` digunakan untuk membuat halaman form penambahan tugas.

Form memiliki beberapa input, yaitu judul tugas, kursus, dan prioritas. Setiap input memiliki validasi untuk memastikan data yang dimasukkan sesuai dengan ketentuan.

#### 3.3 Membuat Penyimpanan Data

File `task_storage.dart` digunakan untuk menyimpan dan mengambil data tugas menggunakan `SharedPreferences`.

Data tugas diubah menjadi JSON sebelum disimpan. Ketika aplikasi dijalankan kembali, data yang sudah tersimpan dapat dimuat kembali.

#### 3.4 Menampilkan Daftar Tugas

File `task_list_screen.dart` digunakan untuk menampilkan seluruh data tugas.

Pada halaman ini terdapat fitur:

- Menampilkan daftar tugas.
- Menambahkan tugas.
- Mengubah status tugas.
- Menghapus tugas.
- Menampilkan kondisi loading dan error.
- Menampilkan pesan ketika daftar kosong.

#### 3.5 Membuat Widget TaskTile

File `task_tile.dart` digunakan untuk menampilkan setiap tugas dalam bentuk card. Widget ini juga menyediakan checkbox untuk mengubah status tugas dan tombol untuk menghapus tugas.

### 4. Hasil dan Pembahasan

Setelah aplikasi dijalankan, halaman daftar tugas berhasil menampilkan data tugas yang tersimpan. Pengguna dapat menambahkan tugas melalui form, mengubah status tugas, dan menghapus tugas.

**4.1 Mengapa aturan judul ditulis sekali sebagai galatJudul dan tidak disalin ke form? Apa risikonya jika ada dua salinan?**

Aturan validasi judul sebaiknya ditulis satu kali agar memiliki satu sumber acuan. Dengan begitu, jika aturan validasi mengalami perubahan, pengembang cukup mengubah satu bagian saja.

Jika aturan dibuat menjadi dua salinan, terdapat risiko salah satu aturan tidak ikut diperbarui sehingga hasil validasi menjadi berbeda dan tidak konsisten.

**4.2 Apa yang terjadi pada isi daftar selama form terbuka? Jelaskan dengan Gambar 5.2.**

Ketika pengguna menekan tombol tambah, halaman form akan terbuka di atas halaman daftar tugas. Selama form masih terbuka, isi daftar belum berubah karena data baru belum dikirimkan.

Setelah pengguna menekan tombol Simpan, data tugas dikirim kembali ke halaman daftar menggunakan `Navigator.pop()`. Selanjutnya, daftar diperbarui dengan menambahkan tugas baru.

Jika pengguna membatalkan form, daftar tetap seperti sebelumnya.

**Gambar 5.2 Alur Navigasi Daftar dan Form**

```text
Daftar Tugas
     |
     | Tekan tombol tambah
     v
   Form Tugas
     |
     |------------------|
     v                  v
   Simpan             Batal
     |                  |
     v                  v
Kirim data Task     Kembali ke daftar
     |
     v
Daftar diperbarui
```

**4.3 Jika tugas yang sama perlu diubah dari layar detail dan terlihat berubah di daftar, pola apa yang diperlukan? Bandingkan dengan ChangeNotifier pada pertemuan 10.**

Diperlukan pengelolaan state bersama agar halaman detail dan halaman daftar menggunakan sumber data yang sama.

Ketika tugas diubah melalui halaman detail, perubahan harus disimpan ke sumber data bersama. Selanjutnya, halaman daftar mendapatkan informasi bahwa data telah berubah dan memperbarui tampilannya.

Pada `ChangeNotifier`, perubahan data dapat diberitahukan menggunakan `notifyListeners()`. Widget yang mendengarkan perubahan tersebut akan membangun ulang tampilannya sehingga data terbaru dapat ditampilkan.

Sementara itu, pada kode praktikum Modul 05, perubahan daftar masih dikelola menggunakan `setState()` pada `TaskListScreen`. Pola ini dapat digunakan untuk memperbarui daftar dari halaman tersebut, tetapi belum menjadi pengelolaan state bersama untuk perubahan dari halaman detail.



### 6. Kendala dan Solusi

**Kendala:**

Data tugas yang dimasukkan melalui form harus divalidasi agar tidak terdapat input kosong atau prioritas yang tidak sesuai.

**Solusi:**

Menggunakan `Form`, `TextFormField`, dan fungsi validator untuk memeriksa input sebelum data disimpan.

**Kendala lainnya:**

Data yang ditambahkan perlu tetap tersedia meskipun aplikasi ditutup dan dibuka kembali.

**Solusi:**

Menggunakan `SharedPreferences` untuk menyimpan data tugas dalam bentuk JSON sehingga data dapat dimuat kembali.

### 7. Kesimpulan

Berdasarkan praktikum Modul 05, dapat disimpulkan bahwa Flutter menyediakan fitur form dan validasi untuk menerima input pengguna. Navigasi dapat digunakan untuk berpindah antara halaman daftar dan form, sedangkan `SharedPreferences` digunakan untuk menyimpan data secara lokal.

Praktikum ini juga membantu memahami pengelolaan state menggunakan `setState()` serta pentingnya state bersama agar perubahan data dapat ditampilkan secara konsisten pada beberapa halaman aplikasi.