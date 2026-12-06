# Pertemuan 12


pada p12, yang saya lakukan adalah:

1. menyalin file pada p11, membuat file baru (koneksi php) dan menjadikan sebagai baseline pada P12
2. status layanan Apache dan MySQL yang sudah aktif, serta hasil pengujian bahwa halaman utama aplikasi P12 dapat dibuka melalui http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-12/
3. tabel tbl_kontak_2611500006, kesesuaian struktur sembilan atribut, serta hasil pemeriksaan bahwa data kontak berhasil ditampilkan melalui tab Browse
4. Mengaktifkan kembali session pada bagian awal `index.php` dengan pemanggilan `session_start()` sebelum berkas PHP lain dimuat dan HTML dikeluarkan.
5. Menguji pemrosesan formulir dengan metode POST menggunakan `$_SERVER["REQUEST_METHOD"]`. Data formulir diproses hanya ketika permintaan memiliki metode POST. Larik `$errors` digunakan untuk menyimpan pesan kesalahan hasil validasi.