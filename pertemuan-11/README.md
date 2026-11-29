# Pertemuan 11

pada p11, yang saya lakukan adalah:

1. menyalin file pada p10, membuat file baru (koneksi php) dan menjadikan sebagai baseline pada P11
2. saya memeriksa phpmyadmin apakah data base pada tbl_kontak_2611500006 masih menyimpan data pada p10,yang ditemukakkan adalah bahwa data masih tersimpan aman didalam database phpmyadmin yang di check melalui http://localhost/phpmyadmin/index.php?route=/sql&pos=0&db=db_pwd_2611500006&table=tbl_kontak_2611500006
3. Isi data login database: Tulis $host = "localhost", $user = "root", $password = "", sama $database = "db_pwd_nim"
4. Matikan error otomatis: Tambah baris mysqli_report(MYSQLI_REPORT_OFF); biar error-nya bisa di atur kapan-pun yang diinginkan 
5. Sambungin ke MySQL: Pake $koneksi = mysqli_connect(...), terus kasih if (!$koneksi) untuk menmpilkan pesan gagal kalo nggak nyambung.
6. membuat file uji_koneksi.php dan menguji tampilan dan hasilnya berhasil: Bikin file sementara uji_koneksi.php buat ngecek tulisan "Koneksi ke basis data berhasil.", habis itu dihapus
7. Tes gagal: Sengaja salahin nama $database di koneksi.php buat mastiin pesan gagalnya muncul, abis itu balikin lagi nama database yang bener.
8. memastikan koneksi.php udah ada di folder index.php dan penulisan require_once("koneksi.php"); sudah benar.
9. Menonaktifkan atau memberi tanda komentar pada baris session_start();.
Memuat berkas fungsi.php dengan require_once("fungsi.php");.
Menambahkan pemanggilan berkas koneksi menggunakan require_once("koneksi.php"); agar variabel $koneksi bisa dipakai di halaman utama.
10. Memeriksa Ketersediaan Koneksi pada Halaman Utama:Saya memastikan urutan kode pada `index.php` sudah memanggil `koneksi.php` sebelum proses pengelolaan data basis data dijalankan, serta memastikan pengecekan kegagalan koneksi tetap ditangani oleh fungsi `die()` di dalam `koneksi.php`.
11. Menguji Integrasi PHP dengan MySQL:Saya menjalankan layanan Apache dan MySQL di Laragon lalu mengakses halaman `pertemuan-11` melalui peramban, dan halaman utama berhasil ditampilkan dengan normal tanpa memunculkan pesan galat kegagalan koneksi.
12. Menentukan Kueri SELECT pada Tabel Kontak: Menambahkan kueri SELECT pada index.php 
13. Menambahkan $hasil = mysqli_query($koneksi, $sql);
14. Memeriksa dan Menguji Keberhasilan Kueri SELECT: Menambahkan pemeriksaan if (!$hasil) setelah mysqli_query(). Menguji aplikasi dengan nama tabel sementara yang tidak tersedia dan memastikan pesan "Kueri SELECT gagal dijalankan." muncul, lalu mengembalikan nama tabel ke tbl_kontak_2611500006 dan menguji halaman utama kembali.
15. Memeriksa Hasil Pengambilan Data: Menambahkan sementara var_dump($dataKontak) setelah perulangan while untuk memastikan data kontak berhasil tersimpan dalam larik. Hasil pengujian menampilkan dua baris data, kemudian kode pengujian sementara dihapus setelah pemeriksaan.
16. Menampilkan dan Mengamankan Atribut Data: Mengganti tampilan data formulir berbasis session dengan perulangan foreach untuk menampilkan data kontak dari basis data. Setiap atribut ditampilkan menggunakan bersihkan(), sedangkan isi pesan menggunakan nl2br() agar baris baru tetap terlihat.
17. Menangani Kondisi Ketika Data Tidak Tersedia: Menambahkan pemeriksaan count($dataKontak) sebelum perulangan foreach agar aplikasi menampilkan pesan "Belum ada data kontak yang tersimpan." jika larik kosong. Pengujian dilakukan dengan kueri sementara WHERE 1 = 0 tanpa menghapus data basis data, lalu kueri dikembalikan seperti semula.
18. menguji apakah hasil akan data akan muncul jika di hapus data melalui phpmyadmin, setelah diuji jika di hapus data dari phpmyadmin maka akan muncul kata "Data Kontak dari Basis Data
Belum ada data kontak yang tersimpan." jika tidak di hapus maka akan muncul data bedasarkan data diphpmyadmin.
18. Ekspor database: Menyimpan hasil ekspor dari phpMyAdmin ke db_pwd_2611500006.sql dan mengecek isi tabel serta datanya.