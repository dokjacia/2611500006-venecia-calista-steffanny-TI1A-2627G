# Pertemuan 12


pada p12, yang saya lakukan adalah:

1. menyalin file pada p11, membuat file baru (koneksi php) dan menjadikan sebagai baseline pada P12
2. status layanan Apache dan MySQL yang sudah aktif, serta hasil pengujian bahwa halaman utama aplikasi P12 dapat dibuka melalui http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-12/
3. tabel tbl_kontak_2611500006, kesesuaian struktur sembilan atribut, serta hasil pemeriksaan bahwa data kontak berhasil ditampilkan melalui tab Browse
4. Mengaktifkan kembali session pada bagian awal `index.php` dengan pemanggilan `session_start()` sebelum berkas PHP lain dimuat dan HTML dikeluarkan.
5. Menguji pemrosesan POST pada formulir menggunakan `$_SERVER["REQUEST_METHOD"]`. Data diproses jika metode request adalah POST.
6. Mengambil dan menormalisasi data formulir menggunakan `$_POST`, `trim()`, dan `(string)`.
7. Menambahkan validasi agar data formulir yang dikirim sesuai.
8. Menggabungkan pilihan topik menjadi satu teks sebelum disimpan.
9. Menyiapkan kueri INSERT untuk menyimpan data kontak ke tabel.
10. Menyiapkan statement INSERT menggunakan `mysqli_prepare()`.
11. Mengikat parameter kueri INSERT menggunakan `mysqli_stmt_bind_param()`.
12. setelah diuji dan memasuk data di http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-12/index.php#contact hasilnya data tersebut dapat di tampilkan data kontak pada bagian bawah halaman dan dapat terkirim ke phpmyadmin dan muncul pada bagian tbl_kontak_2611500006
13. Menyimpan data formulir ke `$_SESSION["old_input"]` ketika validasi atau penyimpanan gagal, lalu membacanya kembali setelah pengalihan agar nilai sebelumnya tetap terisi pada input, radio, checkbox, pilihan program studi, dan textarea.
14. Mengamankan nilai formulir yang ditampilkan kembali menggunakan `htmlspecialchars(..., ENT_QUOTES, "UTF-8")`. Pesan kesalahan dan keberhasilan ditampilkan menggunakan fungsi `bersihkan()` dari `fungsi.php`.
15. Menguji alur P12 melalui browser lokal. Data valid menampilkan pesan keberhasilan dan tersimpan sebagai data ID 4; setelah halaman dimuat ulang, jumlah data tetap 4 sehingga tidak ada pengiriman POST ulang. Pengujian validasi PHP menggunakan nama satu karakter menampilkan pesan kesalahan, mempertahankan nilai formulir, dan tidak menambah data. Atribut `data-validation` sementara diubah menjadi `nonaktif` untuk pengujian tersebut, lalu dikembalikan ke `contact`.