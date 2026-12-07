# Pertemuan 13

pada p12, yang saya lakukan adalah:

1. menyalin file pada p12, dan menjadikan sebagai baseline pada P13 
 ## B.1 Pemeriksaan Artefak Baseline P12
- Direktori sumber: `pertemuan - 12/`
- Status aplikasi: Dapat dijalankan
- Tampilan profil dan navigasi: Berfungsi
- Formulir Kontak: Dapat ditampilkan
- Fitur READ: Data kontak berhasil ditampilkan
- Fitur CREATE: Data kontak baru berhasil disimpan
Catatan hasil pemeriksaan:
Aplikasi P12 dapat dijalankan melalui localhost. Data kontak dari tabel `tbl_kontak_nim` berhasil
ditampilkan. Formulir tambah juga dapat digunakan untuk menyimpan data kontak baru.
Status pemeriksaan: Berhasil
Catatan kendala:
[Tuliskan kendala yang ditemukan = "Tidak ada".]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan
**Lokasi direktori proyek:**
`C:\KULIAH\www\pwd\TI1A\2611500006-venecia-calista-steffanny-TI1A-2627G\pertemuan-13\`
**Hasil pemeriksaan struktur direktori:**
- `index.php`: Sesuai
- `fungsi.php`: Tersedia
- `koneksi.php`: Tersedia
- `script.js`: Tersedia
- `style.css`: Tersedia
- `README.md`: Tersedia
- `db_pwd_2611500006.sql`: Tersedia
- Direktori `img/` dan berkas `foto-profil.jpg`: Tersedia
**Hasil pemeriksaan layanan:**
- Apache: Berjalan (halaman P13 merespons HTTP 200 melalui localhost)
- MySQL: Berjalan (halaman P13 berhasil memuat bagian data kontak)
**Alamat aplikasi P13:**
`http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-13/`
**Hasil pengujian aplikasi:**
- Halaman utama: Dapat diakses (HTTP 200)
- Tampilan profil dan navigasi: Sesuai
- Formulir Kontak: Dapat ditampilkan
- Penyajian data kontak: Bagian data kontak berhasil ditampilkan
**Catatan hasil pemeriksaan:**
Halaman aplikasi P13 dapat diakses melalui localhost. Bagian formulir kontak dan penyajian data kontak tersedia. Tidak ditemukan kendala pada pemeriksaan ini.
**Status pemeriksaan:** Berhasil
**Catatan kendala:**
Tidak ada.

## B.3 Pemeriksaan Basis Data dan Tabel Kontak
- Nama basis data: db_pwd_2611500006
- Nama tabel: tbl_kontak_2611500006
- Atribut primary key: id
- Tipe data id: INT
- AUTO_INCREMENT: Ya
- Jumlah record saat pemeriksaan: [4]
- Record yang tersedia untuk pengujian: [1,2,3,5]

Hasil pemeriksaan:
- Basis data tersedia: Ya
- Tabel kontak tersedia: Ya
- Primary key dan AUTO_INCREMENT sesuai: Ya
- Record kontak tersedia: Ya
Catatan: [Data berhasil dibaca dari tabel. Tidak ditemukan kendala..]

## D.3 Pengujian Tautan Edit dan Pengiriman Primary Key
**Hasil pemeriksaan tautan Edit:**
| ID Record | Tautan Edit | Parameter ID pada URL | Hasil |
| --- | --- | --- | --- |
| 1 | Dipilih | `id=1` | [Sesuai] |
| 5 | Dipilih | `id=5` | [Sesuai] |
**Contoh URL yang dihasilkan:**
- Record ID 1: `http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-13/index.php?id=1#contact`
- Record ID 5: `http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-13/index.php?id=5#contact`
**Catatan hasil pengujian:**
[nilai parameter ID pada URL sesuai dengan ID record
yang dipilih dan tampilan diarahkan ke bagian formulir Kontak.]
**Status pengujian:** [Berhasil]
**Catatan kendala:**
["Tidak ada".]

## E.4 Pengujian Penerimaan dan Validasi Primary Key melalui GET
**Hasil pengujian:**
| Parameter ID | Kondisi yang Diuji | Hasil Aktual |
| ------------ | ------------------------ | ------------------------ |
| `9` | Bilangan bulat positif | [Lolos validasi] |9 | Bilangan bulat positif | Lolos validasi; record ID 9 tidak tersedia, formulir tetap kosong
| `abc` | Bukan bilangan bulat | [Ditolak] |
| `0` | Di bawah batas minimal 1 | [Ditolak] |
**Contoh URL yang diuji:**
- ID valid: `index.php?id=9#contact`
- ID tidak valid: `index.php?id=abc#contact`
- ID tidak valid: `index.php?id=0#contact`
**Catatan hasil pengujian:**
[bilangan 4,9,dll masih menampilkan formulir kosong dan tidak ada tulisan id tidak valid dan data dgn id tsb masih kosong karena memang belom ada di tambahkan,sedangkan id='0' id-'abc' menampilkan tulisan id tidak valid ]
**Status pengujian:** [Berhasil/Belum berhasil]
**Catatan kendala:**
[Tuliskan kendala yang ditemukan atau "Tidak ada".]