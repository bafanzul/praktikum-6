# Laporan Praktikum 6 · State Management

Praktikum 1–3 berada di [master_plan](master_plan/) dan Praktikum 4–5 beserta AI Challenge berada di [week3_todo](week3_todo/). Kedua proyek mendukung Android dan web. Perintah berikut memakai Chrome. Ganti `chrome` dengan ID emulator dari `flutter devices` untuk mencoba di Android.

| Tahap | Folder | Perintah setelah `flutter pub get` |
| --- | --- | --- |
| Praktikum 1, Langkah 9 | `master_plan` | `flutter run -d chrome -t lib/praktikum1_langkah9.dart` |
| Praktikum 1, hasil akhir | `master_plan` | `flutter run -d chrome -t lib/praktikum1.dart` |
| Praktikum 2 | `master_plan` | `flutter run -d chrome -t lib/praktikum2.dart` |
| Praktikum 3 | `master_plan` | `flutter run -d chrome` |
| Praktikum 4, 5, dan AI Challenge | `week3_todo` | `flutter run -d chrome` |
| Praktikum 5, simulasi gagal sekali | `week3_todo` | `flutter run -d chrome --dart-define=PRODUCTS_FAIL_ONCE=true` |

## Praktikum 1 · Dasar State dengan Model-View

`Task` menyimpan deskripsi dan status selesai. `Plan` menyimpan daftar `Task` serta cara menghasilkan rencana baru setelah suatu tugas berubah. `PlanScreen` menyimpan rencana aktif dan memanggil `setState` saat pengguna berinteraksi. `PlanEditor` membangun daftar dan meneruskan aksi pengguna ke pemilik state.

**Langkah 4.** [data_layer.dart](master_plan/lib/models/data_layer.dart) mengekspor `plan.dart` dan `task.dart`. View cukup mengimpor satu berkas untuk memperoleh kedua model. Jika susunan berkas model berubah, daftar ekspor dapat dirapikan di satu tempat.

**Langkah 6.** Variabel `Plan plan = const Plan()` menyimpan rencana aktif pada objek `State` sehingga isinya tetap tersedia saat `build` dipanggil ulang. `const Plan()` adalah objek awal yang kosong dan tetap. Variabel `plan` sengaja bisa diberi nilai baru supaya callback dapat menyimpan snapshot `Plan` yang baru ketika pengguna menambah, mengetik, atau mencentang tugas.

**Langkah 9.** Tombol tambah membuat baris baru. `ListView.builder` membangun `ListTile` sesuai indeks, `TextFormField` mengubah deskripsi, dan `Checkbox` mengubah status baris tersebut.

![Praktikum 1 Langkah 9, menambah, mengisi, dan mencentang tugas](docs/gif/praktikum-1-langkah-9.gif)

**Langkah 11 dan 13.** Flutter memanggil `initState()` sekali ketika objek `State` mulai dipakai. Controller dan listener dibuat di sana supaya listener terpasang satu kali. Listener memanggil `unfocus()` agar fokus input dilepas saat daftar bergulir. Pada iOS, `keyboardDismissBehavior.onDrag` juga aktif. Saat widget dilepas permanen, `dispose()` membuang controller beserta listener, kemudian memanggil `super.dispose()`. Pemanggilan `unfocus()` menghindari pembuatan `FocusNode` baru pada setiap perubahan posisi gulir.

**Hasil akhir Langkah 14.** Setelah daftar berisi banyak baris, fokus input dilepas ketika daftar digulir. Deskripsi dan centang yang telah disimpan masih tampil saat kembali ke baris awal.

![Hasil akhir Praktikum 1, mengisi data dan menggulir daftar](docs/gif/praktikum-1-akhir.gif)

## Praktikum 2 · InheritedWidget dan InheritedNotifier

**Langkah 1.** [PlanProvider](master_plan/lib/providers/plan_provider.dart) merupakan `InheritedWidget` melalui kelas turunannya, `InheritedNotifier<ValueNotifier<T>>`. Pada praktikum ini, `T` adalah `Plan`. `PlanProvider.of<Plan>(context)` memakai `dependOnInheritedWidgetOfExactType` untuk mengambil notifier sekaligus mendaftarkan widget pemanggil sebagai dependensi. Ketika `ValueNotifier.value` diganti dengan rencana baru, `InheritedNotifier` meneruskan pemberitahuan ke widget yang bergantung padanya. Karena hubungan ini sudah membuat layar dibangun ulang, satu mekanisme langganan sudah cukup.

**Langkah 3.** Getter `completedCount` menghitung tugas yang memiliki `complete == true`. Getter `completenessMessage` memadukan jumlah selesai dengan jumlah semua tugas. Kedua nilai diturunkan dari daftar terkini. Dengan demikian, perubahan centang dan ringkasan kemajuan selalu merujuk pada data yang sama tanpa penghitung terpisah.

**Langkah 9 dan hasil akhir.** `Column` berisi daftar yang mendapat ruang dari `Expanded` dan footer kemajuan yang dilindungi `SafeArea`. GIF memperlihatkan angka berubah dari 0 ke 1 dan 2 tugas selesai saat kotak dicentang.

![Praktikum 2 Langkah 9, footer mengikuti status tugas](docs/gif/praktikum-2.gif)

## Praktikum 3 · State di Multiple Screens

**Diagram modul (halaman 25).** Pohon kiri memperlihatkan `PlanCreatorScreen` dengan kolom berisi kolom input nama rencana dan daftar rencana yang berkembang melalui `Expanded`. Panah `Navigator.push` berarti pengguna membuka rute detail. Pohon kanan memperlihatkan `PlanScreen` dengan `Scaffold`, daftar tugas pada `Expanded`, dan ringkasan pada `SafeArea`.

Posisi `PlanProvider` pada sisi kiri diagram menggambarkan persoalan cakupan. Provider yang ditempatkan di dalam halaman awal berada di bawah rute awal sehingga rute detail tidak bisa menemukannya melalui leluhur `BuildContext`. Implementasi akhir meletakkan provider di atas `MaterialApp`, sehingga kedua rute berada di bawah provider yang sama dan mengamati satu `ValueNotifier<List<Plan>>`.

**Langkah 14 dan hasil akhir.** Pengguna dapat membuat beberapa rencana, memilihnya dari daftar, menambah dan menyelesaikan tugas, kemudian kembali untuk melihat progres yang ikut berubah. Rute detail menerima identitas rencana dan mengambil snapshot terbaru dari provider pada setiap perubahan. Identitas stabil membedakan rencana yang kebetulan memakai nama sama. Ini sekaligus memperbaiki contoh modul yang mencampur getter dengan penugasan `plan = ...`, memakai `_plan` yang belum dideklarasikan, dan membaca daftar tugas dari snapshot lama.

![Praktikum 3 Langkah 14, daftar dan detail berbagi progres](docs/gif/praktikum-3.gif)

## Praktikum 4 · ToDo dengan Riverpod

`ProviderScope` menyediakan wadah state Riverpod. `TodoListNotifier` mengelola tambah, centang, dan hapus. Setiap aksi menghasilkan list baru yang tidak bisa dimutasi. Saat status berubah, `Todo.copyWith` menghasilkan objek tugas baru. `TodoPage` memakai `ref.watch(todoListProvider)` saat membangun UI dan `ref.read(todoListProvider.notifier)` di callback. Dialog memiliki dan membuang `TextEditingController` sesuai siklus hidupnya. Input spasi saja tidak disimpan.

![Praktikum 4, menambah, menyelesaikan, dan menghapus ToDo](docs/gif/praktikum-4.gif)

## Praktikum 5 · Uji Loading, Error, dan Success

Buka **Produk** lewat ikon kotak di bar atas ToDo. Mode normal menunggu dua detik lalu memuat Keyboard, Mouse, dan Monitor. Mode `PRODUCTS_FAIL_ONCE=true` mengaktifkan percobaan yang melempar `Exception('Gagal terhubung ke server')` sekali. Tampilan error menyediakan tombol **Coba lagi**. Tombol memanggil `ref.invalidate(productsProvider)`, sehingga `build()` kembali dijalankan dan sesudah dua detik data tampil. Flag ini mati secara default. Tombol muat ulang pada halaman yang sudah sukses menampilkan indikator linear selama satu detik, mempertahankan daftar lama, lalu menambahkan Headset dari respons baru. `AsyncValue.guard` menangkap kegagalan yang mungkin terjadi pada proses refresh.

![Praktikum 5, loading, error, retry, sukses, dan refresh](docs/gif/praktikum-5.gif)

**Refleksi.** Pengguna masih dapat membaca daftar terakhir yang berhasil dimuat selama refresh, sehingga tampilan stabil dan informasi tetap tersedia pada koneksi lambat. Indikator linear memberi tahu bahwa data sedang diperbarui. Pola ini cocok untuk katalog dan daftar aktivitas saat data terakhir masih berguna. Untuk informasi yang cepat kedaluwarsa, seperti stok sebelum konfirmasi pesanan, pengguna perlu melihat bahwa data masih lama dan aplikasi perlu memakai data terbaru sebelum mengonfirmasi.

**Empat kekeliruan yang dihindari.** `ref.watch` dipanggil di `build`; callback memakai `ref.read` atau `ref.invalidate`. Aksi ToDo mengganti list state. Kegagalan asinkron mendapat pesan dan tombol coba lagi. State lintas rute Master Plan dimiliki provider, sedangkan `setState` Praktikum 1 hanya mengelola halaman lokal.

## AI Challenge · StatsPage

Buka **Statistik** lewat ikon grafik ToDo. Saat halaman pertama kali memuat data, `StatsNotifier` menunggu dua detik. Sampel acak di bawah 0,3 menghasilkan error. Sukses menampilkan tiga statistik simulasi, dan tombol **Coba lagi** meminta sampel baru.

| Pemeriksaan | Temuan |
| --- | --- |
| State immutable | Statistik mengembalikan list konstan. Unit test membuktikan `add` ditolak. |
| Watch dan callback | `StatsPage.build` berlangganan dengan `ref.watch`. Callback melakukan `ref.invalidate` untuk retry. Callback aksi ToDo dan refresh Produk memakai `ref.read`. |
| Tiga AsyncValue | Widget test memeriksa spinner, pesan error, retry, dan tiga baris saat sukses. |
| Tipe dan duplikasi | `statsProvider` punya deklarasi eksplisit `AsyncNotifierProvider<StatsNotifier, List<String>>`. Produk memakai provider tersendiri untuk data yang berbeda. |
| API Riverpod | Implementasi memakai `AsyncNotifier`, `AsyncNotifierProvider`, dan `ConsumerWidget`. |
| Analisis dan tes | Hasil akhir dapat dilihat di laporan pengujian. |

[Prompt](docs/ai-prompt.md) · [Draf AI awal](docs/ai-output-awal.md) · [Perbaikan dan hasil tes](docs/verifikasi.md)

## Pengumpulan

Repositori pengumpulan bersifat privat. Dosen dapat membuka laporan setelah mendapat akses. [Repositori Praktikum 6](https://github.com/AkhmadKafiRizal/praktikum-6)
