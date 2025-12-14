<?php
include 'koneksilogin.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $name = $_POST['name'];
    $email = $_POST['email'];
    $password = password_hash($_POST['password'], PASSWORD_BCRYPT);

    $sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("sss", $name, $email, $password);

    if ($stmt->execute()) {
        echo "Pendaftaran berhasil!";
    } else {
        echo "Gagal mendaftar: " . $conn->error;
    }

    $stmt->close();
    $conn->close();
    header("location: indexlogin.php");
    }
?>