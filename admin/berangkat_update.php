<?php 
include 'koneksi.php';

$id  = $_POST['id_berangkat'];
$stasiunasal  = $_POST['stasiunasal'];
$stasiuntujuan = $_POST['stasiuntujuan'];
$kelas  = $_POST['kelas'];
$namakereta  = $_POST['namakereta'];
$berangkat = $_POST['berangkat'];
$harga  = $_POST['harga'];

if ($stasiunasal == "" || $stasiuntujuan == "" || $kelas == "" || $namakereta == "" || $berangkat == "" || $harga == "") {
    header("location:berangkat.php?alert=kosong");
    exit();
}

$query = "UPDATE jadwalkai SET 
            stasiunasal = '$stasiunasal', 
            stasiuntujuan = '$stasiuntujuan', 
            kelas = '$kelas', 
            namakereta = '$namakereta', 
            berangkat = '$berangkat', 
            harga = '$harga' 
          WHERE id_berangkat = '$id'";

if (mysqli_query($conn, $query)) {
  
    header("Location: keberangkatan.php?alert=update-sukses");
} else {
   
    echo "Error: " . $query . "<br>" . mysqli_error($conn);
}

mysqli_close($conn);
?>
