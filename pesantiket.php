<?php


include 'header.php';

// Koneksi ke database
$host = 'localhost';
$user = 'root';
$password = '';
$dbname = 'kai';

$conn = new mysqli($host, $user, $password, $dbname);
if ($conn->connect_error) {
    die("Koneksi gagal: " . $conn->connect_error);
}

// Ambil data dari URL
$stasiunasal = $_GET['stasiunasal'] ?? '';
$stasiuntujuan = $_GET['stasiuntujuan'] ?? '';
$kelas = $_GET['kelas'] ?? '';
$namakereta = $_GET['namakereta'] ?? '';
$berangkat = $_GET['berangkat'] ?? '';
$harga = $_GET['harga'] ?? '';
?>

<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Pesan Tiket</title>
<link rel="icon" type="image/png" href="picture/logokai.png">
<style>
    /* Styling umum */
    body {
        font-family: Arial, sans-serif;
        background: url('picture/bg kai.png') no-repeat center center fixed;
        background-size: cover;
        margin: 0;
        padding: 0;
    }

    /* Styling untuk header */
    header {
        background: #0056b3;
        color: white;
        text-align: center;
        position: fixed;
        width: 100%;
        top: 0;
        z-index: 1000;
        padding: 10px 0;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.3);
    }

    /* Styling untuk form */
    form {
        margin: 150px auto 50px; /* Jarak dari header */
        padding: 20px;
        max-width: 500px;
        background: rgba(255, 255, 255, 0.9); /* Putih transparan */
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); /* Efek bayangan */
    }

    h1 {
        text-align: center;
        color: #0056b3;
        margin-bottom: 20px;
    }

    label {
        font-size: 1em;
        margin-bottom: 5px;
        display: block;
        color: #333;
    }

    input[type="text"], input[type="date"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 1em;
    }

    .button {
        background-color: #0056b3;
        color: white;
        padding: 10px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        width: 100%;
        font-size: 1em;
        text-align: center;
        transition: background-color 0.3s;
    }

    .button:hover {
        background-color: #003d80;
    }
</style>
</head>
<body>

<header>
    <h2>Kereta Api Sumut</h2>
</header>

<!-- Form Pemesanan -->
<h1>Form Pemesanan Tiket</h1>
<form action="proses_pesan.php" method="post">
    <!-- Input Data -->
    <label for="stasiunasal">Stasiun Asal</label>
    <input type="text" id="stasiunasal" name="stasiunasal" value="<?= htmlspecialchars($stasiunasal); ?>" readonly>

    <label for="stasiuntujuan">Stasiun Tujuan</label>
    <input type="text" id="stasiuntujuan" name="stasiuntujuan" value="<?= htmlspecialchars($stasiuntujuan); ?>" readonly>

    <label for="kelas">Kelas</label>
    <input type="text" id="kelas" name="kelas" value="<?= htmlspecialchars($kelas); ?>" readonly>

    <label for="namakereta">Nama Kereta</label>
    <input type="text" id="namakereta" name="namakereta" value="<?= htmlspecialchars($namakereta); ?>" readonly>

    <label for="berangkat">Tanggal & Waktu Keberangkatan</label>
    <input type="text" id="berangkat" name="berangkat" value="<?= htmlspecialchars($berangkat); ?>" readonly>

    <label for="harga">Harga Tiket</label>
    <input type="text" id="harga" name="harga" value="<?= htmlspecialchars($harga); ?>" readonly>

    <!-- Tambahkan Input Jumlah Penumpang -->
    <label for="jumlah_penumpang">Jumlah Penumpang</label>
    <input type="number" id="jumlah_penumpang" name="jumlah_penumpang" value="1" min="1" required>

    <!-- Total Harga -->
    <label for="total_harga">Total Harga</label>
    <input type="text" id="total_harga" name="total_harga" readonly>

    <!-- Tanggal Pemesanan -->
    <label for="tanggal">Tanggal Pemesanan</label>
    <input type="date" id="tanggal" name="tanggal" required>

    <label for="nama">Nama Pemesan</label>
    <input type="text" id="nama" name="nama" placeholder="Masukkan Nama Anda" required>

    <label for="nohp">Nomor HP</label>
    <input type="text" id="nohp" name="nohp" placeholder="Masukkan Nomor HP Anda" required>

    <!-- Tombol Submit -->
    <button type="submit" class="button">Pesan Sekarang</button>
</form>

<script>
    // Fungsi Menghitung Total Harga Berdasarkan Jumlah Penumpang
    document.getElementById('jumlah_penumpang').addEventListener('input', function() {
        const hargaTiket = parseFloat(document.getElementById('harga').value);
        const jumlahPenumpang = parseInt(this.value);
        const totalHarga = hargaTiket * jumlahPenumpang;

        document.getElementById('total_harga').value = totalHarga;
    });

    // Hitung total harga saat halaman pertama kali dimuat
    window.onload = function() {
        document.getElementById('jumlah_penumpang').dispatchEvent(new Event('input'));
    }
</script>


<?php
// Tutup koneksi
$conn->close();
?>
</body>
</html>
