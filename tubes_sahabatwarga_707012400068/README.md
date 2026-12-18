# SahabatWarga

Aplikasi Flutter untuk membuat dan membaca riwayat laporan kriminalitas atau
gangguan keamanan warga di Palembang.

Laporan disimpan secara lokal pada tabel SQLite `laporan_warga`. Data tetap
tersedia setelah aplikasi ditutup dan dibuka kembali. Setiap laporan berisi
judul, kategori, lokasi, deskripsi, status, dan waktu pembuatan.

## Menjalankan aplikasi

```shell
flutter pub get
flutter run
```

## Pengujian

```shell
flutter test
```
