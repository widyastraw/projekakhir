<?php
$host = 'localhost';
$user = 'root';
$password = '';
$dbname = 'kai';

$conn = new mysqli($host, $user, $password, $dbname);
if ($conn->connect_error) {
    die("Koneksi database gagal: " . $conn->connect_error);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nama = $_POST['nama'];
    $nohp = $_POST['nohp'];
    $stasiunasal = $_POST['stasiunasal'];
    $stasiuntujuan = $_POST['stasiuntujuan'];
    $kelas = $_POST['kelas'];
    $namakereta = $_POST['namakereta'];
    $berangkat = $_POST['berangkat'];
    $tanggal = $_POST['tanggal'];
    $jumlah_penumpang = $_POST['jumlah_penumpang'];
    $total_harga = $_POST['total_harga'];

    // Simpan data ke database saat konfirmasi pembayaran
    if (isset($_POST['konfirmasi'])) {
        $sql = "INSERT INTO pemesanan (nama_pemesan, no_hp, stasiun_asal, stasiun_tujuan, kelas, nama_kereta, berangkat, jumlah_penumpang, total_harga, tanggal_pemesanan) 
                VALUES ('$nama', '$nohp', '$stasiunasal', '$stasiuntujuan', '$kelas', '$namakereta', '$berangkat', '$jumlah_penumpang', '$total_harga', '$tanggal')";

        if ($conn->query($sql) === TRUE) {
            $message = "Pembayaran berhasil dikonfirmasi!";
        } else {
            $message = "Error: " . $conn->error;
        }
    }
}
?>


<!DOCTYPE html>
<html>
<head>
    <title>Cetak Tiket</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background: #f9f9f9; }
        .ticket { border: 2px solid #333; padding: 20px; width: 500px; margin: 0 auto; background: white; }
        h2 { text-align: center; }
        button { display: block; margin: 20px auto; padding: 10px 20px; background: #0056b3; color: white; border: none; border-radius: 5px; cursor: pointer; }
        button:disabled { background: #aaa; cursor: not-allowed; }
        p { margin: 10px 0; }
        .back-btn { background: #6c757d; }
    </style>
</head>
<body>

<div class="ticket">
    <h2>Tiket Pemesanan</h2>
    <p><strong>Nama Pemesan:</strong> <?= htmlspecialchars($nama ?? ''); ?></p>
    <p><strong>Nomor HP:</strong> <?= htmlspecialchars($nohp ?? ''); ?></p>
    <p><strong>Stasiun Asal:</strong> <?= htmlspecialchars($stasiunasal ?? ''); ?></p>
    <p><strong>Stasiun Tujuan:</strong> <?= htmlspecialchars($stasiuntujuan ?? ''); ?></p>
    <p><strong>Kelas:</strong> <?= htmlspecialchars($kelas ?? ''); ?></p>
    <p><strong>Nama Kereta:</strong> <?= htmlspecialchars($namakereta ?? ''); ?></p>
    <p><strong>Keberangkatan:</strong> <?= htmlspecialchars($berangkat ?? ''); ?></p>
    <p><strong>Jumlah Penumpang:</strong> <?= htmlspecialchars($jumlah_penumpang ?? ''); ?></p>
    <p><strong>Total Harga:</strong> Rp <?= number_format($total_harga ?? 0, 0, ',', '.'); ?></p>
    <p><strong>Tanggal Pemesanan:</strong> <?= htmlspecialchars($tanggal ?? ''); ?></p>

    <form method="post">
        <!-- Data disimpan untuk konfirmasi -->
        <input type="hidden" name="nama" value="<?= htmlspecialchars($nama ?? ''); ?>">
        <input type="hidden" name="nohp" value="<?= htmlspecialchars($nohp ?? ''); ?>">
        <input type="hidden" name="stasiunasal" value="<?= htmlspecialchars($stasiunasal ?? ''); ?>">
        <input type="hidden" name="stasiuntujuan" value="<?= htmlspecialchars($stasiuntujuan ?? ''); ?>">
        <input type="hidden" name="kelas" value="<?= htmlspecialchars($kelas ?? ''); ?>">
        <input type="hidden" name="namakereta" value="<?= htmlspecialchars($namakereta ?? ''); ?>">
        <input type="hidden" name="berangkat" value="<?= htmlspecialchars($berangkat ?? ''); ?>">
        <input type="hidden" name="tanggal" value="<?= htmlspecialchars($tanggal ?? ''); ?>">
        <input type="hidden" name="jumlah_penumpang" value="<?= htmlspecialchars($jumlah_penumpang ?? ''); ?>">
        <input type="hidden" name="total_harga" value="<?= htmlspecialchars($total_harga ?? ''); ?>">

        <!-- Tombol konfirmasi -->
        <button type="submit" name="konfirmasi" id="confirmBtn" <?= isset($message) ? 'disabled' : ''; ?>>Konfirmasi Pembayaran</button>
        <button type="button" id="printBtn" onclick="window.print()" <?= !isset($message) ? 'disabled' : ''; ?>>Cetak Tiket</button>
    </form>
    
    <!-- Tombol Kembali ke Index -->
   
</div>
<button onclick="window.location.href='index.php';" class="back-btn">Kembali ke Halaman Utama</button>
<?php
// Notifikasi berhasil atau gagal
if (isset($message)) {
    echo "<script>alert('" . addslashes($message) . "');</script>";
}
?>

</body>
</html>
