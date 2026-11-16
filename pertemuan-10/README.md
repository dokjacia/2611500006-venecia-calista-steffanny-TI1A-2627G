# Pertemuan 10

Pada pertemuan 10, saya melakukan validasi formulir yang terdapat pada file `index.php` dan memastikan kedelapan data formulir sesuai dengan atribut `name` dan jenis input yang digunakan.

Hasil identifikasi data formulir:

1. Nama lengkap -> `name="nama"` -> `type="text"`
2. Email -> `name="email"` -> `type="email"`
3. Semester -> `name="semester"` -> `type="number"`
4. Tanggal kunjungan -> `name="tanggal"` -> `type="date"`
5. Jenis pesan -> `name="jenis_pesan"` -> `type="radio"`
6. Topik yang diminati -> `name="minat[]"` -> `type="checkbox"`
7. Program studi -> `name="prodi"` -> `type="select"`
8. Pesan -> `name="pesan"` -> `type="textarea"`

Khusus untuk checkbox `minat[]`, pengguna dapat memilih lebih dari satu pilihan, seperti `HTML` dan `CSS`. Dalam PHP, nilai tersebut dikirim sebagai array sehingga dapat diolah lebih dari satu pilihan sekaligus.

Pengujian dilakukan dengan memeriksa setiap elemen formulir pada file `pertemuan-10/index.php` dan memastikan atribut `name` serta jenis inputnya sesuai. Dokumentasi ini mencatat hasil identifikasi formulir yang akan diproses dan ditampilkan kembali setelah submit.

Catatan tambahan:

- Formulir sudah dibuat sesuai dengan kebutuhan pengumpulan data pada pertemuan 10.
- Data dikirim melalui `$_POST` dan dapat ditampilkan kembali setelah proses submit.
- Penggunaan `minat[]` untuk checkbox sesuai dengan prinsip multi-select input.

pada p10, yang saya lakukan adalah:

1. menyalin artefak p9 dan menggunakannya sebagai baseline p10 dan menguji tampilannya di localhost
   http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-10/ dan hasilnya tetap sama
2. mendowload phpmyadmin lalu di ekstrak dan dipindahkan ke laragon,etc,apps dan di ekstra lalu menjalankan laragon dan memastikan http://localhost/phpmyadmin/index.php?route=/ berjalan lancar
