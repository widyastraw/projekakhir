<?php 
include 'koneksi.php';
// menangkap data yang dikirim dari form 
$username = $_POST['username']; 
$password = md5($_POST['password']);
$login = mysqli_query($conn, "SELECT * FROM admin WHERE admin_username='$username' AND admin_password='$password'"); 
$cek = mysqli_num_rows($login);
    if($cek > 0) {
        session_start(); 
        $data = mysqli_fetch_assoc($login); 
        $_SESSION['id'] = $data['admin_id']; 
        $_SESSION['nama'] = $data['admin_nama']; 
        $_SESSION['username'] = $data['admin_username']; 
        $_SESSION['level'] = $data['user_level']; 
    }else{
        header("location: index.php");
    }
        ?>