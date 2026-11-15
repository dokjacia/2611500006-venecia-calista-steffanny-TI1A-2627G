# pertemuan 09
pada p9, yang saya lakukan adalah:

1. menyalin artefak bahan pertemuan 8, sebagai baseline pertemuan 09 dan menguji tampilan http://localhost/pwd/TI1A/2611500006-venecia-calista-steffanny-TI1A-2627G/pertemuan-09/ dimana hasilnya masih sama dengan artefak pertemuan 08.
2. membuat fungsi bersihkan ($teks) untuk membatalkan eksekusi skrip html atau javascript sebelum output dihasilkan. tanpa fungsi bersihkan (), output akan di eksekusi contoh nya <h1>teks</h1> membuat teks menjadi heading, dengan fungsi () bersihkan, out put menjadi  <h1>teks</h1> tanpa membuat teks menjadi heading 
3. membuat file dengan nama fungsi.php, berisi fungsi bersihkan () yang dipindahkan dari index.php pada index php baris fungsi diganti dengan include ("fungsi.php"). Setelah pengujian tetap, hasilnya tetap sama anatar penulisan fungsi bersihkan ()langsung diindex.php maupun setelah fungsi bersihkan () dipindahkan ke fungsi.php.
4. membuat 1 session array assosiatif untuk menampung data dari form $_SESSION["form_data"]) dan outputnya for dengan for each
