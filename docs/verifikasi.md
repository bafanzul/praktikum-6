# Perbaikan dan pengujian

## Perbaikan AI Challenge

- Draf awal memakai peluang acak sungguhan di unit test. Hasilnya bisa gagal walaupun implementasi benar. `StatsNotifier` sekarang menerima fungsi sampel dan durasi opsional. Aplikasi tetap memakai `Random().nextDouble()` dan dua detik. Tes memakai nilai dan durasi yang dikendalikan untuk memeriksa batas 0,3, kegagalan, serta percobaan berikutnya.
- Provider ditulis dengan tipe eksplisit dan retry otomatis dimatikan. Saat gagal, halaman menunggu tombol **Coba lagi**. Saat tombol ditekan, invalidasi memicu pemuatan ulang dan cabang loading tampil lagi.
- Halaman, provider, dan unit test dipisah ke berkas masing-masing. `ListView.builder` membuat satu baris per entri, dengan pesan error yang konsisten pada halaman.
- Data sukses berupa list konstan. Unit test memverifikasi bahwa list menolak penambahan langsung.

## Temuan dari uji Praktikum 5

Tes awal menemukan bahwa sesudah invalidasi dari keadaan error, `AsyncValue.when` dapat tetap menampilkan cabang error selama refresh. Halaman Produk kini melewati spinner layar penuh hanya jika data lama tersedia. Retry dari error menampilkan spinner. Refresh setelah sukses menampilkan daftar sebelumnya beserta indikator linear.

## Hasil akhir

Dijalankan dengan Flutter 3.44.0, Dart 3.12.0, dan flutter_riverpod 3.5.0 pada proyek ToDo.

| Proyek | `flutter analyze` | `flutter test` |
| --- | --- | --- |
| `master_plan` | No issues found | 3 tes widget lulus |
| `week3_todo` | No issues found | 5 tes lulus, termasuk 2 unit test StatsNotifier |

- Master Plan menguji edit dan centang lokal, pembaruan footer dari `InheritedNotifier`, serta progres lintas rute dan isolasi dua rencana bernama sama.
- ToDo menguji tambah, centang, dan hapus. Produk menguji dua detik loading, error, retry, hasil sukses, dan indikator refresh dengan data sebelumnya. Statistik menguji loading, error, retry, dan tiga baris sukses pada UI.
- GIF direkam dari aplikasi Flutter Web yang berjalan di Chrome. Alur Produk menggunakan `PRODUCTS_FAIL_ONCE=true`.
