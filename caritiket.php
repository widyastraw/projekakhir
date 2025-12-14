<?php
// Koneksi ke database
$host = 'localhost'; 
$user = 'root'; 
$password = ''; 
$dbname = 'kai';

$conn = new mysqli($host, $user, $password, $dbname);
if ($conn->connect_error) {
    die("Koneksi gagal: " . $conn->connect_error);
}

// Ambil data dari form
$stasiunasal = $_GET['stasiunasal'];
$stasiuntujuan = $_GET['stasiuntujuan'];
$date = $_GET['date'];

// Query untuk mendapatkan data tiket
$sql = "SELECT * FROM jadwalkai WHERE stasiunasal = ? AND stasiuntujuan = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ss", $stasiunasal, $stasiuntujuan);
$stmt->execute();
$result = $stmt->get_result();
?>

<?php include 'header.php'; ?>
<style>
    .textbar {
        font-family: "monospace";
        font-size: 20px;
        color: #000695;
        font-weight: bold;
    }
    .menu {
        display: flex;
        gap: 30px;
    }
    .menu a {
        color: #000695;
        text-decoration: none;
        font-size: 18px;
    }
    .menu a:hover {
        color: #0056b3;
    }
    .container {
        padding: 20px;
        text-align: center;
    }
    h1 {
        font-size: 2.5em;
        color: white;
        text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.6);
    }
    table {
        width: 90%;
        margin: 20px auto;
        border-collapse: collapse;
        background: rgba(255, 255, 255, 0.9);
        border-radius: 10px;
        overflow: hidden;
    }
    th, td {
        padding: 15px;
        text-align: left;
    }
    th {
        background: #0056b3;
        color: white;
        font-size: 1.2em;
    }
    td {
        border-bottom: 1px solid #ddd;
    }
    tr:hover {
        background-color: #f1f1f1;
    }
    .no-results {
        font-size: 1.5em;
        color: white;
        text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
    }
    body {
        background: url('picture/bg kai.png') no-repeat center center fixed;
    }
</style>
<br><br><br><br><br><br>
<div class="container">
    <h1>Hasil Pencarian Tiket</h1>

    <?php if ($result->num_rows > 0): ?>
    <table>
        <thead>
            <tr>
                <th>Stasiun Asal</th>
                <th>Stasiun Tujuan</th>
                <th>Kelas</th>
                <th>Nama Kereta</th>
                <th>Berangkat</th>
                <th>Harga</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
            <?php while ($row = $result->fetch_assoc()): ?>
            <tr>
                <td><?php echo htmlspecialchars($row['stasiunasal']); ?></td>
                <td><?php echo htmlspecialchars($row['stasiuntujuan']); ?></td>
                <td><?php echo htmlspecialchars($row['kelas']); ?></td>
                <td><?php echo htmlspecialchars($row['namakereta']); ?></td>
                <td><?php echo htmlspecialchars($row['berangkat']); ?></td>
                <td><?php echo htmlspecialchars($row['harga']); ?></td>
                <td><a href="pesantiket.php?stasiunasal=<?php echo urlencode($row['stasiunasal']); ?>&stasiuntujuan=<?php echo urlencode($row['stasiuntujuan']); ?>&kelas=<?php echo urlencode($row['kelas']); ?>&namakereta=<?php echo urlencode($row['namakereta']); ?>&berangkat=<?php echo urlencode($row['berangkat']); ?>&harga=<?php echo urlencode($row['harga']); ?>" class="button">Pesan Tiket</a></td>
            </tr>
            <?php endwhile; ?>
        </tbody>
    </table>
    <?php else: ?>
    <p class="no-results">Maaf, tidak ada tiket yang sesuai dengan pencarian Anda.</p>
    <?php endif; ?>

</div>
<br><br><br><br>

<?php
// Tutup koneksi
$conn->close();
?>
<?php include 'footer.php'; ?>  
