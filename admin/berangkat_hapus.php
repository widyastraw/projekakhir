<?php 
include 'koneksi.php';
$id = $_GET['id'];
$data = mysqli_query($conn, "select * from jadwalkai where id_berangkat='$id'");
$a = mysqli_fetch_assoc($data);
mysqli_query($conn, "delete from jadwalkai where id_berangkat='$id'");
header("location:keberangkatan.php");
