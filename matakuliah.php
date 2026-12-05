//Nama : Muhammad Alfa Risqi
//NIM  : 252520014
//Kelas: TI.B
<?php
include 'koneksi.php';

$query = mysqli_query($koneksi, "SELECT * FROM matakuliah ORDER BY semester, kode_mk");
?>
<!DOCTYPE html>
<html>
<head>
  <title>Data Mata Kuliah</title>
  <style>
    table { border-collapse: collapse; }
    th, td { border: 1px solid #333; padding: 6px 10px; }
    th { background: #ddd; }
  </style>
</head>
<body>
  <h2>Daftar Mata Kuliah</h2>
  <table>
    <tr>
      <th>No</th>
      <th>Kode MK</th>
      <th>Nama Mata Kuliah</th>
      <th>SKS</th>
      <th>Semester</th>
      <th>Jenis</th>
      <th>Dosen Pengampu</th>
    </tr>
    <?php
    $no = 1;
    while ($row = mysqli_fetch_assoc($query)) {
    ?>
    <tr>
      <td><?= $no++; ?></td>
      <td><?= $row['kode_mk']; ?></td>
      <td><?= $row['nama_mk']; ?></td>
      <td><?= $row['sks']; ?></td>
      <td><?= $row['semester']; ?></td>
      <td><?= $row['jenis']; ?></td>
      <td><?= $row['dosen_pengampu']; ?></td>
    </tr>
    <?php } ?>
  </table>

  <?php
  $hasil = mysqli_query($koneksi, "SELECT SUM(sks) AS total_sks FROM matakuliah");
  $data = mysqli_fetch_assoc($hasil);
  ?>
  <p><strong>Total SKS: <?= $data['total_sks']; ?></strong></p>
</body>
</html>