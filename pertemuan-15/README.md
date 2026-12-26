# PWD – Pertemuan 15 (DELETE melalui POST dan Integrasi CRUD)
## Identitas Pengembangan
- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 15
- Topik: CRUD – DELETE melalui POST dan Persiapan UAS
- Direktori pengembangan: `pertemuan - 15/`
- Baseline: Kode final P14
## Ruang Lingkup P15
Pengembangan P15 melanjutkan aplikasi P14 dengan menambahkan operasi DELETE pada tabel
`tbl_kontak_2611500006` serta mengintegrasikan operasi CRUD.
Ruang lingkup pengembangan meliputi:
1. Penambahan formulir Delete pada halaman READ.
2. Pengiriman permintaan penghapusan menggunakan metode POST setelah konfirmasi pengguna.
3. Pemeriksaan metode HTTP dan validasi *primary key* .
4. Eksekusi DELETE menggunakan MySQLi *Prepared Statement* dengan kondisi WHERE berdasarkan
*primary key* .
5. Penerapan PRG dan *flash message* berbasis session.
6. Integrasi dan pengujian CREATE, READ, UPDATE, dan DELETE pada satu tabel.
7. Identifikasi dan perbaikan galat serta pembaruan dokumentasi.
8. Pengelolaan perkembangan kode menggunakan Git/GitHub.
Operasi CREATE, READ, dan UPDATE dari P14 tetap dipertahankan. Pengelolaan data lebih dari satu
tabel tidak termasuk dalam pembahasan P15.
## Catatan Tahapan Pengembangan
### Tahap A – Pendahuluan
- Posisi P15: Melanjutkan aplikasi P14 dengan menambahkan operasi DELETE dan mengintegrasikan
CRUD.
- Fokus pengembangan: Penghapusan data melalui POST dan integrasi CRUD pada satu tabel.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap pendahuluan.

## B.1 Pemeriksaan Artefak P14
- Direktori sumber: `pertemuan - 14/`
- Status aplikasi: [Dapat dijalankan]
- Fitur READ: [Data berhasil ditampilkan]
- Fitur CREATE: [Berhasil]
- Fitur UPDATE: [Berhasil]
- Fitur DELETE: Belum tersedia pada baseline P14.
**Catatan hasil pemeriksaan:**
[Aplikasi P14 dapat diakses melalui Apache dan berhasil terhubung dengan MySQL. Data kontak berhasil ditampilkan pada halaman utama. Pengujian CREATE berhasil menyimpan data baru, sedangkan pengujian UPDATE berhasil mengubah data pada record yang dipilih. Record pengujian sementara telah dibersihkan setelah pengujian.]
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:** ["Tidak ada".]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan
**Lokasi direktori proyek:**
`C:\KULIAH\www\pwd\TI1A\2611500006-venecia-calista-steffanny-TI1A-2627G\pertemuan-15\`

**Hasil pemeriksaan struktur direktori:**
- `index.php`: [Tersedia]
- `fungsi.php`: [Tersedia]
- `koneksi.php`: [Tersedia]
- `script.js`: [Tersedia]
- `style.css`: [Tersedia]
- `README.md`: [Tersedia]
- Berkas basis data `db_pwd_2611500006.sql`: [Tersedia]
- Direktori `img/` dan berkas `foto-profil.jpg`: [Tersedia]

**Hasil pemeriksaan layanan:**
- Apache: [Berjalan]
- MySQL: [Berjalan]

**Alamat aplikasi P15:**
`http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-15/`

**Hasil pengujian aplikasi:**
- Halaman utama: [Dapat diakses]
- Tampilan profil dan navigasi: [Sesuai]
- Penyajian data kontak: [Data berhasil ditampilkan]

**Catatan hasil pemeriksaan:**
Direktori P15 beserta berkas PHP, JavaScript, CSS, README, berkas SQL, serta direktori dan foto profil tersedia. Apache dan MySQL berjalan. Halaman aplikasi berhasil diakses dengan respons HTTP 200; tampilan profil dan navigasi muncul, dan data kontak berhasil ditampilkan dari basis data.

**Status pemeriksaan:** [Berhasil]
**Catatan kendala:** ["Tidak ada".]


## B.3 Pemeriksaan Basis Data dan Tabel Kontak
- Nama basis data: `db_pwd_2611500006`
- Nama tabel: `tbl_kontak_2611500006`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: [Ya]
- Jumlah record saat pemeriksaan: [7]
- Record yang tersedia untuk pengujian: [ID 1, 2, 3, 5, 6, 7, dan 9]

**Hasil pemeriksaan:**
- Basis data tersedia: [Ya]
- Tabel kontak tersedia: [Ya]
- Struktur atribut sesuai: [Ya]
- Primary key dan `AUTO_INCREMENT` sesuai: [Ya]
- Record kontak tersedia: [Ya]

**Catatan hasil pemeriksaan:**
Pemeriksaan langsung ke MySQL menunjukkan basis data `db_pwd_2611500006` dan tabel `tbl_kontak_2611500006` tersedia. Kolom `id` bertipe `INT`, menjadi primary key, dan menggunakan `AUTO_INCREMENT`. Terdapat 7 record dengan ID 1, 2, 3, 5, 6, 7, dan 9. Nama `db_pwd_nim` dan `tbl_kontak_nim` pada format pemeriksaan merupakan nama contoh; proyek ini menggunakan nama basis data dan tabel yang menyertakan NIM. Berkas SQL proyek memuat ID 1, 2, 3, 5, 6, 7, dan 8, sehingga isi dump berbeda dari record pada server saat pemeriksaan.

**Status pemeriksaan:** [Berhasil]
**Catatan kendala:** [Isi record pada server MySQL berbeda dari isi berkas SQL proyek.]

### Tahap C – Memahami Konsep dan Alur Operasi DELETE
- Operasi: DELETE berdasarkan primary key (`id`).
- Metode pengiriman: POST setelah konfirmasi pengguna.
- Pemrosesan: Validasi primary key dan MySQLi Prepared Statement
- Penanganan hasil: PRG dan flash message berbasis session.
- Tujuan penghapusan: Satu record pada tabel `tbl_kontak_2611500006`.
- Perubahan kode: Belum dilakukan pada tahap ini.
- Status: Alur operasi DELETE telah dipahami.

### D.1 Menambahkan Aksi DELETE
- Berkas: `index.php`
- Lokasi: Pemeriksaan daftar aksi formulir POST.
- Aksi yang diizinkan: `tambah`, `update`, dan `hapus`.
- Status: Selesai.

### D.2 Validasi Primary Key DELETE
- Berkas: `index.php`
- Variabel: `$idInput` dan `$idHapus`.
- Validasi: `FILTER_VALIDATE_INT` dengan minimum `1`.
- Status: Kode validasi telah ditambahkan.
- Pengujian fungsional: Dilakukan pada tahap G.

### E. Menjalankan Operasi DELETE
- Berkas: `index.php`
- Kueri: `DELETE FROM tbl_kontak_2611500006 WHERE id = ?`.
- Pemrosesan: MySQLi Prepared Statement.
- Parameter: `$idHapus` dengan tipe integer.
- Pemeriksaan hasil: `mysqli_stmt_affected_rows()`.
- Penanganan hasil: Pesan keberhasilan atau kesalahan melalui session.
- Penutupan statement: `mysqli_stmt_close()`.
- Pengujian fungsional: Dilakukan pada tahap G.
- Status: Kode DELETE telah ditambahkan.

### F. Menerapkan PRG dan Flash Message
- Pengalihan: `index.php#contact` setelah pemrosesan DELETE.
- Pola: Post - Redirect - Get (PRG).
- Pesan: Keberhasilan dan kesalahan melalui session.
- Penampilan pesan: Menggunakan mekanisme flash message P14.
- Pengujian fungsional: Dilakukan pada tahap G.
- Status: Pemeriksaan kode selesai.

### G. Menambahkan Formulir DELETE
- Penghapusan record uji melalui POST: [Berhasil]
- Record uji: ID 13, dibuat khusus untuk pengujian dan telah dihapus.
- Hasil DELETE: Pesan keberhasilan tampil setelah redirect; record tidak ditemukan lagi di basis data.
- Pengujian ID tidak valid (`0`): Pesan kesalahan validasi tampil; tidak ada record yang dihapus.
- Pengujian ID yang tidak tersedia (`999999`): Pesan bahwa data tidak ditemukan tampil.
- Pola PRG: Redirect kembali ke `index.php#contact` setelah setiap permintaan DELETE.
- Record permanen: Tidak diubah oleh pengujian.
- Status pengujian: [Berhasil]
- Catatan kendala: [Tidak ada.]

### H. Persiapan UAS
- Ruang lingkup: Pengembangan aplikasi CRUD satu tabel.
- Materi: HTML, CSS, PHP, MySQLi, validasi, session, PRG, dan Git/GitHub.
- Durasi UAS: 100 menit.
- Lingkungan pengerjaan: Laragon dan localhost; Apache dan MySQL berjalan dan aplikasi P15 berhasil diakses.
- Pengumpulan: Repositori GitHub dan LMS sesuai instruksi perkuliahan.
- Status: Persiapan teknis telah diperiksa dan materi telah diterapkan pada pengembangan serta pengujian CRUD P15.
- Catatan: Pengumpulan ke LMS belum dapat diverifikasi dari pemeriksaan ini.