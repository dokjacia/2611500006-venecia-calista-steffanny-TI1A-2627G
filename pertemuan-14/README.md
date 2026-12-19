# Pertemuan 14
# PWD – Pertemuan 14 (UPDATE II)
## Identitas Pengembangan
- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 14
- Topik: CRUD – UPDATE II: Validasi dan Penyimpanan Perubahan Data
- Direktori pengembangan: `pertemuan - 14/`
- Baseline: Kode final P13
## Ruang Lingkup P14
Pengembangan P14 melanjutkan aplikasi P13 dengan menambahkan proses validasi dan penyimpanan
perubahan data melalui operasi UPDATE pada tabel `tbl_kontak_nim`.
Ruang lingkup pengembangan meliputi:
1. Pemrosesan formulir edit menggunakan metode POST.
2. Validasi primary key dan data masukan di sisi peladen.
3. Normalisasi masukan sebelum penyimpanan.
4. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
5. Penerapan PRG dan flash message berbasis session.
6. Pemertahanan nilai masukan ketika validasi atau UPDATE tidak berhasil.
7. Pengujian UPDATE dan verifikasi hasil melalui READ.
8. Dokumentasi dan pengelolaan perkembangan kode menggunakan Git/GitHub.
Operasi CREATE dan READ dari P13 tetap dipertahankan. Operasi DELETE tidak termasuk dalam pembahasan
P14.
## Catatan Tahapan Pengembangan
**Tahap A – Pendahuluan**
- Posisi P14: Melanjutkan proses UPDATE dari pemilihan data dan formulir edit pada P13.
- Fokus pengembangan: Validasi dan penyimpanan perubahan data.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

## B.1 Pemeriksaan Artefak P13
- Direktori sumber: `pertemuan - 13/`
- Status aplikasi: [Dapat dijalankan]
- Tampilan profil dan navigasi: [Berfungsi]
- Fitur READ: [Data berhasil ditampilkan]
- Formulir edit: [Data record berhasil ditampilkan]
- Fitur CREATE: [Berhasil]
**Catatan hasil pemeriksaan:**
[hasil pemeriksaan saat ini data berhasil di simpan dan dapat ditampilakn di web dan diphpmyadmin dan fitur edit dapat menapilkan data yang dipilih tetapi masih belum bisa mengiriim atau menentapkan hasil fitur edit]
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:**
["Tidak ada".]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan
**Lokasi direktori proyek:**
`C: \ laragon \ www\ pwd\ [direktori - proyek] \ pertemuan - 14 \ `
**Hasil pemeriksaan struktur direktori:**
- `index.php`: [Tersedia]
- `fungsi.php`: [Tersedia]
- `koneksi.php`: [Tersedia]
- `script.js`: [Tersedia]
- `style.css`: [Tersedia]
- `README.md`: [Tersedia]
- `database p13.sql`: [Tersedia]
- Direktori `img/` dan berkas `foto - profil.jpg`: [Tersedia]
**Hasil pemeriksaan layanan:**
- Apache: [Berjalan]
- MySQL: [Berjalan]
**Alamat aplikasi P14:**
`http://localhost/pwd/[direktori - proyek]/pertemuan - 14/`
**Hasil pengujian aplikasi:**
- Halaman utama: [Dapat diakses]
- Tampilan profil dan navigasi: [Sesuai]
- Penyajian data kontak: [Data berhasil ditampilkan]
**Catatan hasil pemeriksaan:**
Direktori `pertemuan-14/` tersedia dengan berkas `index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, dan `README.md`, berkas SQL basis data, serta direktori `img/`. Apache dan MySQL tercatat berjalan. Halaman utama dapat diakses dan data kontak berhasil ditampilkan dari basis data.
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:**
["Tidak ada".]

## B.3 Pemeriksaan Basis Data dan Tabel Kontak
- Nama basis data: `db_pwd_2611500006`
- Nama tabel: `tbl_kontak_2611500006`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: Ya
- Jumlah record pada berkas SQL: 6
- Record yang tersedia pada berkas SQL: ID 1, 2, 3, 5, 6, dan 7
**Hasil pemeriksaan:**
- Basis data tercantum pada berkas SQL: Ya
- Tabel kontak tercantum pada berkas SQL: Ya
- Struktur tabel dan kolom tersedia pada berkas SQL: Ya
- Primary key `id` dan `AUTO_INCREMENT` terdefinisi: Ya
- Record kontak tersedia pada berkas SQL: Ya
**Catatan hasil pemeriksaan:**
Berkas `db_pwd_2611500006.sql` berisi definisi tabel `tbl_kontak_2611500006` dengan primary key `id` bertipe `INT` dan `AUTO_INCREMENT`. Dump tersebut memuat 6 record dengan ID 1, 2, 3, 5, 6, dan 7. Jumlah dan isi pada server MySQL saat ini perlu dikonfirmasi melalui phpMyAdmin.
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:** 
["Tidak ada".]

## C. Pemahaman Alur Validasi dan Penyimpanan Perubahan Data
Materi yang telah dipelajari:
1. Alur UPDATE tahap kedua.
2. Pengiriman data formulir edit menggunakan POST.
3. Pemeriksaan metode permintaan dan aksi formulir.
4. Validasi primary key sebelum UPDATE.
5. Normalisasi dan validasi data masukan.
6. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
7. Pola Post - Redirect - Get (PRG) dan flash message.
8. Pemertahanan nilai masukan menggunakan session.
9. Verifikasi perubahan melalui operasi READ.
**Hasil pemahaman:**
Formulir edit dikirim melalui POST. Peladen memvalidasi aksi, ID, keberadaan record, dan masukan; jika valid, UPDATE dijalankan dengan Prepared Statement (`WHERE id = ?`). Jika gagal, nilai masukan dipertahankan di session. PRG dan flash message menampilkan hasil, lalu READ memverifikasi perubahan.
**Status pembelajaran:** Selesai
**Perubahan kode:** Belum ada. Pembahasan bagian C berfokus pada pemahaman konsep dan alur
pengembangan P14.

## D.1 Pemeriksaan Struktur Formulir Edit
- Berkas yang diperiksa: `index.php`
- Elemen formulir: `#contactForm`
- Metode formulir: `POST`
- Tujuan pengiriman: `index.php`
- Pencegahan pengiriman pada mode edit: [Ditemukan]
- Data lama pada formulir edit: [Ditampilkan]
- Tombol formulir tambah: [Tersedia]
**Hasil pemeriksaan aktual:**
[masih bisa mode tambah yaitu kirim/batal namun pada mode edit hanya bisa ubah namun belom bisa mengirimkan dikarenakan tombol belum ditambahkan]
**Status pemeriksaan:** [Selesai]

## D.2 Mengaktifkan Pengiriman Formulir Edit
- Berkas: `index.php`
- Lokasi perubahan: Elemen pembuka `#contactForm`
- Metode pengiriman: `POST`
- Atribut `onsubmit="return false;"`: [Sudah dihapus]
**Hasil pemeriksaan aktual:**
[Tag pembuka #contactForm tidak lagi memiliki atribut pencegah pengiriman.
Status: Selesai.]
**Status:** [Selesai]
**Catatan:** Pengiriman formulir telah diaktifkan. Informasi aksi dan primary key akan ditambahkan
pada tahap berikutnya.

## D.3 Menambahkan Aksi Formulir dan Primary Key
- Berkas: `index.php`
- Lokasi penambahan: Setelah elemen pembuka `<form>` dan sebelum `form - feedback`.
- Input tersembunyi `aksi`: [Sudah ditambahkan]
- Input tersembunyi `id` pada mode edit: [Sudah ditambahka]
**Hasil pemeriksaan formulir edit:**
- Nilai `aksi`: [update]
- Nilai `id`: [1]
**Hasil pemeriksaan formulir tambah:**
- Nilai `aksi`: [tambah]
**Status:** [Selesai]
**Catatan kendala:**
[ "Tidak ada".]

## D.4 Pemisahan Tombol Formulir Tambah dan Edit
**Hasil pemeriksaan formulir tambah:**
- Tombol Kirim: [Ditampilkan]
- Tombol Batal: [Ditampilkan]
**Hasil pemeriksaan formulir edit:**
- Tombol Simpan Perubahan: [Ditampilkan]
- Tautan Batal: [Ditampilkan]
- Tujuan tautan Batal: [Sesuai]
**Hasil pemeriksaan record tidak ditemukan:**
- Tombol pengiriman formulir: [Tidak ditampilkan]
**Catatan hasil pengujian:**
[Tombol dan tautan ditampilkan sesuai mode formulir. Jika record edit tidak ditemukan, tombol pengiriman tidak ditampilkan..]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## E.1 Pemeriksaan Metode Permintaan
- Berkas: `index.php`
- Pemeriksaan: `$_SERVER["REQUEST_METHOD"] === "POST"`
- Kondisi pemeriksaan: [Tetap tersedia]
- Posisi pemeriksaan: Sebelum pemrosesan data formulir.
**Hasil pemeriksaan aktual:**
[Pemeriksaan $_SERVER["REQUEST_METHOD"] === "POST" tersedia di sekitar baris 88 dan.]
**Status:** [Selesai]

## E.2 Pemeriksaan Aksi Formulir
- Berkas: `index.php`
- Variabel aksi: `$aksiForm`
- Nilai yang diizinkan: `tambah` dan `update`
- Pemeriksaan menggunakan: `in_array()`
- Penanganan aksi tidak valid: Session, redirect, dan `exit`.
**Hasil pemeriksaan aktual:**
[Kode memeriksa $aksiForm menggunakan in_array() dan menerima nilai tambah atau update, sesuai dengan nilai pada input tersembunyi formulir. Aksi tidak valid ditangani dengan session, redirect, dan exit..]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## E.3 Validasi Primary Key
- Berkas: `index.php`
- Variabel masukan: `$idInput`
- Variabel hasil validasi: `$idUpdate`
- Sumber nilai: `$_POST["id"]`
- Fungsi validasi: `FILTER_VALIDATE_INT`
- Batas minimum: `1`
- Penanganan primary key tidak valid: Session, redirect, dan `exit`.
**Hasil pemeriksaan aktual:**
[sebelum data formulir dibaca. ID tidak valid akan menampilkan pesan dan mengarahkan kembali ke halaman kontak.]
**Status:** [Selesai]

## E.4 Pemeriksaan Penanganan Permintaan Tidak Valid
**Hasil pemeriksaan kode:**
- Aksi formulir tidak valid: [Ditangani/]
- Primary key tidak valid: [Ditangani/]
- Pesan kesalahan disimpan melalui session: [Ya]
- Redirect dilakukan: [Ya]
- Pemrosesan dihentikan menggunakan `exit`: [Ya]
- Urutan pemeriksaan: [Sesuai]
**Catatan hasil pemeriksaan:**
[emeriksaan aksi dan primary key ditempatkan di dalam blok POST, sebelum pengambilan dan pemrosesan data formulir.]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## F.1 Pengambilan Data Masukan Formulir
- Berkas: `index.php`
- Sumber data: `$_POST`
- Data teks: nama, email, semester, tanggal, jenis pesan, program studi, dan pesan.
- Data checkbox: `minat`
- Pemeriksaan tipe data: `is_string()` dan `is_array()`
- Pembatasan pilihan checkbox: `HTML` dan `CSS`
- Penghapusan pilihan ganda: `array_unique()`
**Hasil pemeriksaan aktual:**
[Data teks diambil dari $_POST dan diperiksa dengan is_string(). Checkbox minat diperiksa dengan is_array(), dibatasi pada pilihan HTML/CSS, lalu duplikat dihapus dengan array_unique().]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## F.2 Normalisasi Data Masukan
- Normalisasi teks: `trim()`
- Pembatasan checkbox: `in_array()` dengan nilai `HTML` dan `CSS`
- Penghapusan duplikasi: `array_unique()`
- Penyusunan ulang indeks: `array_values()`
**Hasil pemeriksaan aktual:**
[Data teks dirapikan dengan trim(). Pilihan checkbox dibatasi ke HTML/CSS dan duplikatnya dihapus.]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## F.3 Validasi Data Masukan
Validasi sisi peladen telah disesuaikan untuk memeriksa nama, email, semester, tanggal, jenis
pesan, minat, program studi, dan pesan.
**Hasil pemeriksaan aktual:**
- Nama: [Sesuai]
- Email: [Sesuai]
- Semester: [Sesuai]
- Tanggal: [Sesuai]
- Jenis pesan: [Sesuai]
- Minat: [Sesuai]
- Program studi: [Sesuai]
- Pesan: [Sesuai]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## F.4 Penyusunan Nilai Masukan
- Nama larik: `$oldInput`
- Jumlah elemen: 8
- Data yang disimpan: nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.
**Hasil pemeriksaan aktual:**
[$oldInput berisi 8 data formulir sesuai daftar.]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## F.5 Penanganan Kesalahan Validasi
- Pemeriksaan kesalahan: `count($errors) > 0`
- Session pesan kesalahan: `$_SESSION["form_errors"]`
- Session nilai masukan: `$_SESSION["old_input"]`
- Penghapusan pesan keberhasilan sebelumnya: `unset($_SESSION["status_validasi"])`
- Proses penyimpanan hanya dilanjutkan jika tidak terdapat kesalahan.
**Hasil pemeriksaan aktual:**
[ Jika ada kesalahan, pesan dan input disimpan ke session. Jika tidak, proses lanjut.]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## G.1 Pemeriksaan Keberadaan Record
- Berkas: `index.php`
- Variabel kueri: `$sqlCek`
- Tabel: `tbl_kontak_nim`
- Kondisi pencarian: `WHERE id = ?`
- Variabel statement: `$stmtCek`
- Variabel hasil pemeriksaan: `$recordAda`
- Parameter: `$idUpdate`
- Tipe parameter: `i`
**Hasil pemeriksaan aktual:**
[ Kode mencari id dengan prepared statement, mengikat $idUpdate bertipe i, lalu menyimpan hasilnya di $recordAda.]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## G.2 Penyusunan Kueri UPDATE
- Nama tabel: `tbl_kontak_2611500006`
- Variabel kueri: `$sqlUpdate`
- Jumlah atribut yang diperbarui: 8
- Kondisi record: `WHERE id = ?`
- Penggabungan pilihan minat: `implode(", ", $minatValid)`
**Hasil pemeriksaan aktual:**
[ueri UPDATE mencakup 8 atribut dan memakai WHERE id = ?. Pilihan minat digabung dengan implode()..]
**Status:** [Selesai]

## G.3 Persiapan Kueri UPDATE
- Fungsi: `mysqli_prepare()`
- Koneksi: `$koneksi`
- Kueri: `$sqlUpdate`
- Variabel statement: `$stmtUpdate`
**Hasil pemeriksaan aktual:**
[sqlUpdate disiapkan dengan mysqli_prepare($koneksi, $sqlUpdate) dan hasilnya disimpan di $stmtUpdate (baris 213).]
**Status:** [Selesai]

## G.4 Pengikatan Parameter UPDATE
- Fungsi: `mysqli_stmt_bind_param()`
- Statement: `$stmtUpdate`
- String tipe: `ssisssssi`
- Jumlah parameter: 9
- Primary key: `$idUpdate`
**Hasil pemeriksaan aktual:**
[9 parameter terikat sesuai urutan; $idUpdate di posisi terakhir.]
**Status:** [Selesai]

## G.5 Eksekusi Kueri UPDATE
- Fungsi eksekusi: `mysqli_stmt_execute()`
- Statement: `$stmtUpdate`
- Pesan keberhasilan: `$_SESSION["status_validasi"]`
- Pesan kegagalan: `$_SESSION["form_errors"]`
- Pemertahanan nilai masukan: `$_SESSION["old_input"]`
- Penutupan statement: `mysqli_stmt_close()`
**Hasil pemeriksaan aktual:**
[UPDATE dijalankan, hasilnya ditangani dengan pesan sukses atau gagal, lalu statement ditutup. Nilai formulir disimpan jika gagal.]
**Status:** [Selesai]

## G.6 Penanganan Hasil dan Kegagalan UPDATE
**Hasil pemeriksaan kode:**
- Record tidak ditemukan atau tidak dapat diperiksa: [Ditangani/]
- Kueri UPDATE gagal disiapkan: [Ditangani/]
- Eksekusi UPDATE gagal: [Ditangani/]
- Eksekusi UPDATE berhasil: [Ditangani/]
- Nilai masukan dipertahankan ketika gagal: [Ya]
- Statement ditutup: [Ya]
- Kode CREATE P13 tetap dipertahankan: [Ya]
**Catatan hasil pemeriksaan:**
[cabang UPDATE menangani kondisi gagal dan berhasil, sedangkan cabang CREATE tetap berisi kode INSERT.]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## H.1 Memahami Pola PRG
- Metode pengiriman formulir: POST
- Metode setelah redirect: GET
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`
- Penyimpanan pesan sementara: Session
**Hasil pemeriksaan aktual:**
[orm dikirim lewat POST, pesannya disimpan, lalu header() mengarahkan kembali ke halaman dan exit menghentikan proses. Halaman dibuka lagi lewat GET.]
**Status:** [Selesai]

## H.2 Penentuan Tujuan Redirect
- Variabel pemeriksaan: `$updateGagal`
- Kondisi: Aksi `update` dan terdapat pesan kesalahan.
- Tujuan ketika UPDATE gagal: `index.php?id={id}#contact`
- Tujuan ketika UPDATE berhasil: `index.php#contact`
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`
**Hasil pemeriksaan aktual:**
[ika UPDATE gagal, kembali ke form edit dengan ID. Selain itu, kembali ke halaman kontak. Redirect memakai header() lalu dihentikan dengan exit.]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## H.3 Pemertahanan Konteks Edit
**Hasil pemeriksaan kode:**
- Kondisi kegagalan UPDATE: [Sesuai]
- Primary key disertakan pada tujuan redirect ketika gagal: [Ya]
- Tujuan redirect ketika gagal: `index.php?id={id}#contact`
- Tujuan redirect ketika berhasil: `index.php#contact`
**Catatan hasil pemeriksaan:**
[Form edit tetap terbuka jika UPDATE gagal.]
**Status:** [Selesai]

## H.4 Penampilan Flash Message
- Variabel pesan kesalahan: `$errors`
- Variabel pesan keberhasilan: `$statusValidasi`
- Tampilan pesan kesalahan: `form - feedback - error`
- Tampilan pesan keberhasilan: `form - feedback - success`
- Fungsi penanganan keluaran: `bersihkan()`
**Hasil pemeriksaan aktual:**
- Pesan kesalahan: [Tersedia]
- Pesan keberhasilan: [Tersedia]
- Posisi pesan: [Sebelum formulir]
**Status:** [Selesai]

## H.5 Pengelolaan Flash Message dan Session
**Hasil pemeriksaan aktual:**
- Pengambilan `form_errors`: [Sesuai]
- Pengambilan `status_validasi`: [Sesuai]
- Pengambilan `old_input`: [Sesuai]
- Pemeriksaan `hasOldInput`: [Sesuai]
- Pengambilan `blokir_form`: [Sesuai]
- Penghapusan session setelah diambil: [Sesuai]
**Status:** [Selesai]
**Catatan kendala:**
["Tidak ada".]

## I.1 Penyimpanan Nilai Masukan ke Session
**Hasil pemeriksaan kode:**
- Validasi gagal: [Tersedia]
- Record tidak ditemukan: [Tersedia]
- Kueri UPDATE gagal disiapkan: [Tersedia]
- Eksekusi UPDATE gagal: [Tersedia]
**Catatan hasil pemeriksaan:**
[Isian form disimpan agar tidak hilang.]
**Status pemeriksaan:** [Sesuai]
**Catatan kendala:**
["Tidak ada".]

## I.2 Pengambilan Nilai Masukan dari Session
**Hasil pemeriksaan kode:**
- Pengambilan `$oldInput`: [Sesuai]
- Deklarasi `$hasOldInput`: [Sesuai]
- Penghapusan `$_SESSION["old_input"]`: [Sesuai]
- Urutan penempatan kode: [Sesuai]
**Catatan hasil pemeriksaan:**
[oldInput diambil, dicek dengan $hasOldInput, lalu session dihapus.]
**Status pemeriksaan:** [Sesuai]
**Catatan kendala:**
["Tidak ada".]

## I.3 Penentuan Sumber Nilai Formulir
**Hasil pemeriksaan kode:**
- `$nilaiForm` menggunakan `$dataEdit` ketika record ditemukan dan tidak terdapat old input:
[Sesuai]
- `$nilaiForm` menggunakan `$oldInput` ketika old input tersedia: [Sesuai]
- `$minatForm` menggunakan sumber nilai yang sesuai: [Sesuai]
**Catatan hasil pemeriksaan:**
[Formulir memakai data database jika tidak ada old input; jika ada, memakai old input.]
**Status pemeriksaan:** [Sesuai]
**Catatan kendala:**
[Tidak ada]

## I.4 Pengujian Pemertahanan Nilai Formulir
**Data record yang diuji:**
- ID record: [1]
- Nama: [vicimika]
**Hasil pengujian:**
| Elemen formulir | Hasil tampilan |
| -------------------- | --------------------- |
| Nama | [Sesuai] |
| Email | [Sesuai] |
| Semester | [Sesuai] |
| Tanggal | [Sesuai] |
| Radio jenis pesan | [Sesuai] |
| Checkbox minat | [Sesuai] |
| Select program studi | [Sesuai] |
| Pesan | [Sesuai] |
**Catatan hasil pengujian:**
[Data Vicimika yang diuji berhasil tampil kembali di formulir setelah validasi gagal.]
**Status pengujian:** [Berhasil]
**Catatan kendala:**
["Tidak ada".]

## I.5 Pengujian Primary Key dan Record Tidak Ditemukan
**Hasil pengujian primary key tidak valid:**
- ID yang diuji: [abc]
- Pesan kesalahan: [Ditampilkan]
- Formulir: [Diblokir]
**Hasil pengujian record tidak ditemukan:**
- ID yang diuji: [15]
- Pesan kesalahan: [Ditampilkan]
- Formulir edit: [Ditampilkan]
- Tombol Simpan Perubahan: [Tidak ditampilkan]
**Catatan hasil pengujian:**
[ID tidak valid menampilkan pesan dan memblokir formulir. ID 15 menampilkan pesan error tanpa tombol Simpan Perubahan.]
**Status pengujian:** [Berhasil]
**Catatan kendala:**
[Tidak ada]

## J.1 Memastikan Pemisahan Aksi Formulir
**Hasil pemeriksaan formulir tambah:**
- Nilai `aksi`: [tambah]
- Primary key: [Tidak dikirimkan]
**Hasil pemeriksaan formulir edit:**
- Nilai `aksi`: [update]
- Primary key: [1]
**Hasil pemeriksaan record tidak ditemukan:**
- Aksi UPDATE: [Tidak dikirimkan]
- Primary key UPDATE: [Tidak dikirimkan]
**Catatan hasil pemeriksaan:**
[Formulir mengirim aksi dan ID sesuai kondisi. Record yang tidak ditemukan tidak mengirim aksi UPDATE atau ID.]
**Status:** [Selesai]

## J.2 Memastikan Formulir Edit Berdasarkan Record
**Hasil pemeriksaan record ditemukan:**
- Data awal formulir: [Ditampilkan]
- Tombol Simpan Perubahan: [Ditampilkan]
- Tautan Batal: [Ditampilkan]
**Hasil pemeriksaan record tidak ditemukan:**
- Pesan data tidak ditemukan: [Ditampilkan]
- Tombol pengiriman formulir: [Tidak ditampilkan]
**Hasil pemeriksaan mode tambah:**
- Tombol Kirim: [Ditampilkan]
- Tombol Batal: [Ditampilkan]
**Catatan hasil pengujian:**
[ID 1 menampilkan data edit; ID 15 menampilkan pesan tanpa tombol kirim. Mode tambah menampilkan tombol Kirim dan Batal.]
**Status:** [Selesai]

## J.3 Menerapkan dan Menguji Kondisi Penampilan Formulir
- Kondisi penampilan: `if (!$blokirForm)`
- Pengujian kondisi normal: Formulir ditampilkan
- Pengujian sementara `$blokirForm = true`: [Formulir disembunyikan]
- Setelah perintah sementara dihapus: [Formulir ditampilkan]
- Perintah pengujian sementara: Sudah dihapus
**Catatan hasil pengujian:**
[Formulir tampil normal, tersembunyi saat blokir aktif, lalu tampil kembali setelah session blokir dihapus. Pengujian dilakukan melalui alur ID tidak valid.]
**Status:** [Selesai]

## J.4 Memverifikasi Hasil UPDATE melalui READ
**Data record yang diuji:**
- ID record: [3]
- Nama sebelum UPDATE: [kim dokja]
- Nama setelah UPDATE: [kim dokja 49]
**Hasil pengujian:**
- Proses UPDATE: [Berhasil]
- Pesan keberhasilan: [Ditampilkan]
- Data terbaru pada READ: [Ditampilkan]
- Kesesuaian data hasil READ: [Sesuai]
**Catatan hasil pengujian:**
[setelah diperbarui data posisi kembali sebagai id 3 tetapi form sudah berbubah sesuai apa yang diedit]
**Status:** [Berhasil]
**Catatan kendala:**
["Tidak ada".]