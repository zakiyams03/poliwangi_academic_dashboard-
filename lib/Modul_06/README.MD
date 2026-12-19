# Laporan Praktikum Modul 06 – Login dan Pengelolaan Sesi

## 1. Pendahuluan

Pada praktikum ini dibahas proses login dan pengelolaan sesi pada aplikasi Flutter. Aplikasi menggunakan data sesi untuk menyimpan informasi pengguna yang telah berhasil masuk, seperti token, email, nama, peran, waktu masuk, dan waktu kedaluwarsa.

Berdasarkan file yang diberikan, implementasi yang tersedia berfokus pada login dan sesi pengguna. Fitur izin lokasi, status penolakan izin, serta pembukaan lokasi melalui peta belum terlihat pada kode yang diperiksa.

---

## 2. Tujuan

1. Memahami pemisahan status dan pengelolaan sesi pengguna.
2. Memahami penyebab dialog izin perangkat tidak selalu muncul.
3. Mengetahui informasi lokasi yang diperlukan agar lokasi dapat ditampilkan pada peta.
4. Mengidentifikasi bagian kode yang masih perlu dilengkapi.

---

## 3. Hasil dan Pembahasan

### 3.1 Perbedaan `Ditolak` dan `DitolakPermanen`

Status `Ditolak` dan `DitolakPermanen` sebaiknya dibedakan karena keduanya memiliki penanganan yang berbeda.

- `Ditolak`: pengguna menolak izin, tetapi aplikasi masih dapat meminta izin kembali.
- `DitolakPermanen`: pengguna menolak izin secara permanen atau sistem tidak lagi menampilkan dialog permintaan izin seperti biasa. Aplikasi sebaiknya memberikan arahan kepada pengguna untuk membuka pengaturan aplikasi.

Jika kedua status digabung, tampilan aplikasi bisa memberikan tindakan yang tidak sesuai. Contohnya, aplikasi tetap menampilkan tombol untuk meminta izin kembali meskipun dialog izin tidak dapat dimunculkan lagi. Akibatnya, pengguna menekan tombol tersebut tetapi tidak melihat perubahan apa pun.

**Catatan:** Pada file yang diberikan, enum atau implementasi `Ditolak` dan `DitolakPermanen` tidak ditemukan. Penjelasan ini merupakan pembahasan konsep, bukan hasil verifikasi kode.

---

### 3.2 Dialog izin tidak muncul meskipun pengujian berhasil

Pengujian otomatis yang berhasil belum tentu memastikan dialog izin akan tampil pada perangkat. Ada beberapa kondisi perangkat yang perlu diperiksa secara langsung.

Dua penyebab yang mungkin:

1. **Izin belum dicantumkan pada AndroidManifest.xml.**

   Jika aplikasi belum mendeklarasikan izin lokasi yang dibutuhkan, sistem tidak akan menampilkan permintaan izin seperti yang diharapkan. Periksa file `android/app/src/main/AndroidManifest.xml` dan pastikan deklarasi izin sesuai dengan fitur yang digunakan.

2. **Izin sudah pernah ditolak atau ditolak permanen.**

   Status izin pada perangkat dapat berbeda dari kondisi awal pengujian. Jika pengguna pernah menolak izin, terutama secara permanen, dialog mungkin tidak muncul lagi. Periksa melalui pengaturan perangkat: buka informasi aplikasi, masuk ke bagian Izin, lalu lihat status izin lokasi. Untuk pengujian ulang, izin dapat diatur ulang melalui pengaturan aplikasi atau dengan memasang ulang aplikasi jika sesuai dengan kebutuhan pengujian.

Pengujian pada perangkat fisik tetap diperlukan karena hasil pengujian kode tidak selalu mencerminkan kondisi izin yang tersimpan pada sistem operasi.

---

### 3.3 Data lokasi pada `Tugas.lampiran` agar dapat dibuka sebagai peta

Jika `Tugas.lampiran` hanya berisi teks alamat atau keterangan lokasi, data tersebut belum cukup untuk menentukan titik lokasi secara akurat pada peta.

Model tugas sebaiknya menyimpan koordinat lokasi, yaitu:

- `latitude`: garis lintang lokasi.
- `longitude`: garis bujur lokasi.

Contoh bentuk data:

```dart
class Tugas {
  final String lampiran;
  final double? latitude;
  final double? longitude;

  Tugas({
    required this.lampiran,
    this.latitude,
    this.longitude,
  });
}
```

Contoh tersebut merupakan gambaran penambahan atribut, sehingga perlu disesuaikan dengan struktur `Tugas` yang sebenarnya.

Bagian yang sebaiknya diperbaiki terlebih dahulu adalah **model dan lapisan data**. Model perlu menyediakan atribut koordinat. Setelah itu, proses penyimpanan dan pengambilan data perlu disesuaikan agar koordinat ikut tersimpan. Terakhir, bagian tampilan dapat menggunakan latitude dan longitude untuk membuka atau menampilkan titik lokasi pada aplikasi peta.

Urutan pengerjaan:

1. Tambahkan atribut `latitude` dan `longitude` pada model `Tugas`.
2. Sesuaikan proses penyimpanan dan pengambilan data.
3. Sesuaikan tampilan agar koordinat dapat digunakan untuk membuka peta.

---

## 4. Catatan Pemeriksaan Implementasi

File yang diberikan terdiri dari:

- `sesi_pengguna.dart`
- `login_screen.dart`
- `auth_api.dart`
- `sesi_memori.dart`
- `kartu_sesi.dart`
- `field_kata_sandi.dart`

File-file tersebut berisi implementasi login, data sesi pengguna, penyimpanan sesi sementara, dan komponen input kata sandi. Tidak ditemukan implementasi izin lokasi, status `Ditolak`/`DitolakPermanen`, model `Tugas`, maupun fitur peta. Karena itu, bagian pembahasan izin dan peta di atas masih berupa penjelasan konsep dan belum dapat dicocokkan dengan implementasi proyek.

Selain itu, pada file `kartu_sesi.dart` yang diberikan terdapat deklarasi `KartuSesi` yang mewarisi `StatelessWidget`, tetapi belum terlihat implementasi method `build()`. Jika file tersebut sama dengan file yang digunakan pada proyek, class tersebut perlu dilengkapi dengan method `build()` agar dapat dikompilasi.

---

## 5. Kesimpulan

Pemisahan status penolakan izin diperlukan agar aplikasi dapat memberikan tindakan yang sesuai dengan kondisi izin pada perangkat. Dialog izin yang tidak muncul perlu diperiksa melalui deklarasi izin dan pengaturan izin pada perangkat fisik. Agar lokasi dapat ditampilkan pada peta, model tugas perlu menyimpan koordinat latitude dan longitude, kemudian lapisan penyimpanan dan tampilan disesuaikan.

Berdasarkan file yang diberikan, implementasi yang dapat diperiksa masih berfokus pada login dan pengelolaan sesi. Fitur izin lokasi dan peta belum tersedia pada file tersebut sehingga perlu ditambahkan dan diuji lebih lanjut.