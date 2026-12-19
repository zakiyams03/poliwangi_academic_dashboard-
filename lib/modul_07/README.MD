#### Pendahuluan

Dokumen ini merangkum analisis pengujian, rencana evolusi penyimpanan persisten, konsistensi eksekusi tabel uji, serta temuan *code review* pada implementasi arsitektur **MVVM** **Modul 07** (`Modul07App`). Evaluasi didasarkan pada 10 berkas kode sumber Dart/Flutter yang tersedia (`repositori_tugas.dart`, `tugas.dart`, `kegagalan.dart`, `repositori_tugas_memori.dart`, `sumber_tugas_memori.dart`, `state_daftar_tugas.dart`, `view_model_daftar_tugas.dart`, `daftar_tugas_screen.dart`, `kartu_tugas.dart`, dan `modul_07_app.dart`).

#### 1. Alur Paling Rapuh pada Gambar 7.1 dan Alasannya

Berdasarkan alur kode yang ada, alur yang paling rapuh adalah **alur mutasi asinkron (`tambah` / `ubahStatus` / `hapus`) yang memicu `muat()` ulang penuh + pelacakan `_idSibuk` di UI**, khususnya pada skenario kegagalan parsial atau *race condition*:

* **Penghapusan data sementara saat *reload*:** Di `ViewModelDaftarTugas.muat()`, pemanggilan `_ubah(const StateDaftarTugas(status: StatusMuat.memuat))` mereset `daftar` menjadi kosong sebelum `repositori.muatSemua()` selesai. Jika terjadi kegagalan atau transisi cepat, konteks daftar sebelumnya hilang dari layar.
* **Ketergantungan pada `id` string sintetis & status sibuk lokal:** `DaftarTugasScreen` menandai baris yang sedang diproses dengan `_idSibuk = tugas.id`. Jika operasi gagal atau terjadi pembaruan beruntun, sinkronisasi antara status sibuk di `State` widget dan data aktual di `SumberTugasMemori` rawan tidak selaras.
* **Kontrak kesetaraan objek `Tugas` yang parsial:** `Tugas.operator ==` dan `hashCode` hanya memeriksa `id` dan `selesai`. Perubahan pada `judul`, `mataKuliah`, `prioritas`, atau `dibuatPada` tidak terdeteksi oleh perbandingan kesetaraan nilai penuh.
* **Penanganan `BarisTidakAda` yang terbelah:** `RepositoriTugasMemori._jaga()` melakukan `rethrow` untuk `BarisTidakAda`, sementara `ubahStatus()` dan `hapus()` menangani `BarisTidakAda` secara eksplisit menjadi `TugasTidakDitemukan`. Perbedaan jalur *error handling* ini meningkatkan risiko terlewatnya pemetaan *exception* saat alur diperluas.

#### 2. Perubahan Berkas pada Gambar 7.2 (Penyimpanan ke Disk — Pertemuan 12)

Saat Pertemuan 12 mengalihkan penyimpanan dari memori ke disk (misalnya `sqflite` atau berkas lokal), pemisahan lapisan pada kode saat ini membuat dampak perubahannya cukup terukur:

| Kategori | Berkas / Komponen Terkait | Alasan |
| :--- | :--- | :--- |
| **Paling mungkin berubah** | `sumber_tugas_memori.dart` (diganti/diperluas menjadi sumber data disk), `repositori_tugas_memori.dart`, `modul_07_app.dart` | Sumber data perlu implementasi I/O persisten, repositori menyesuaikan *wiring*/serialisasi atau migrasi skema (misalnya `id` dan *timestamps* persisten), serta *composition root* di `Modul07App` menyuntikkan dependensi baru. |
| **Dapat tetap (relatif stabil)** | `repositori_tugas.dart`, `tugas.dart`, `kegagalan.dart`, `state_daftar_tugas.dart`, `kartu_tugas.dart` | Kontrak `RepositoriTugas`, model domain `Tugas`, *sealed class* `Kegagalan`, `StateDaftarTugas`, dan komponen presentasi `KartuTugas` sudah terisolasi dari detail penyimpanan. |
| **Berpotensi berubah minor** | `view_model_daftar_tugas.dart`, `daftar_tugas_screen.dart` | Umumnya tetap memakai kontrak yang sama, kecuali ada kebutuhan tambahan seperti *loading* awal persisten, pesan *retry*, atau sinkronisasi *state* saat *dispose*. |

#### 3. Alasan Tabel Uji Memakai Data dan Urutan Langkah yang Sama

* **Reproduksibilitas & determinisme hasil:** Menjalankan *fixture* dan urutan langkah yang identik memastikan perbedaan hasil benar-benar berasal dari perubahan kode, bukan dari variasi data acak atau sisa *state* sebelumnya.
* **Isolasi efek samping berurutan:** Pada `SumberTugasMemori`, penghitungan `_urutan` (`tgs-1`, `tgs-2`, ...) dan mutasi `_baris` bergantung pada riwayat operasi. Urutan langkah yang konsisten mencegah *false positive/negative* akibat ID atau urutan *reverse* yang bergeser.
* **Perbandingan lintas iterasi yang adil:** Memudahkan *diff* hasil uji antar-*commit* atau sebelum-sesudah refactor (misalnya saat membandingkan versi memori vs versi disk).
* **Keterlacakan terhadap *requirement*:** Setiap baris tabel uji dapat dipetakan langsung ke kasus batas tertentu (judul kosong, data tidak ditemukan, `StateError` saat muat/tulis).

#### 4. Temuan Code Review yang Tidak Terdeteksi Tabel Uji

Tabel uji berfokus pada *input-output* dan skenario yang sudah didaftarkan, sehingga temuan berikut lebih mudah tertangkap lewat *code review*:

* **Inkonsistensi semantik `==` dan `hashCode` pada `Tugas`:** Uji fungsional CRUD dasar bisa tetap lulus meski `judul` atau `prioritas` berubah tetapi `operator ==` menganggapnya sama karena hanya mengecek `id` dan `selesai`.
* **Kebocoran detail implementasi / *coupling* tipe konkret:** `RepositoriTugasMemori` bergantung langsung pada kelas konkret `SumberTugasMemori` (bukan abstraksi sumber data), dan `Modul07App` menyimpan referensi `_repositoriKonkret`.
* **Risiko *lifecycle* & *error logging* yang senyap:** `ViewModelDaftarTugas` menelan *exception* tak terduga dengan `debugPrint` lalu mengembalikan pesan generik; perilaku ini sering lolos dari tabel uji yang hanya memeriksa status akhir `gagal`.
* **Ketidakselarasan validasi antara UI dan Domain:** `DaftarTugasScreen._kirim()` memblokir judul kosong dengan `SnackBar` sebelum memanggil `viewModel.tambah()`, sehingga cabang `JudulKosong` di repositori bisa jarang tersentuh lewat alur UI.
* **Keterbacaan, penamaan, dan potensi *dead/defensive code*:** Nilai cadangan seperti `'tanpa-id'` atau penanganan ganda `try/catch` yang berulang tidak divalidasi oleh hasil uji selama *happy path* dan *error path* standar terpenuhi.

#### Kesimpulan

Pemisahan lapisan pada `Modul07App` sudah cukup baik untuk menopang transisi penyimpanan ke disk pada Pertemuan 12 dengan perubahan terfokus di lapisan data dan *wiring*. Namun, ketahanan sistem tidak cukup dijamin oleh tabel uji yang statis saja: alur mutasi-muat ulang yang paling rapuh perlu diperkuat, dan *code review* tetap diperlukan untuk menutup celah seperti kontrak kesetaraan `Tugas`, *coupling* tipe konkret, serta konsistensi penanganan *error*.