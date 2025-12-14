<?php include 'header.php'; ?>

<div class="page-body-wrapper">
    <section id="home" style="background: url('picture/bg kai.png') no-repeat center center fixed;">
        <div class="container">
            <div class="row">
                <div class="col-sm-25">
                    <div class="main-banner">
                        <div class="left-column">
                            <h1>WELCOME TO KAI e-Ticketing Sumatera Utara</h1>
                            <h4>Nikmati kemudahan memesan tiket kereta api secara online khusus untuk wilayah Sumatera Utara. Dengan berbagai pilihan rute terbaik, proses pemesanan yang cepat, dan sistem pembayaran yang aman, perjalanan Anda menjadi lebih praktis dan menyenangkan. Rencanakan perjalanan Anda sekarang dan rasakan kenyamanan bepergian bersama KAI e-Ticketing Sumatera Utara!</h4>
                        </div>
                        <br><br>
                        <form action="caritiket.php" method="GET">
                        <div class="card" style="width: 72rem;">
                        <div class="card-body">
                            <h4 class="card-title" style="color: black;">Form Pemesanan Tiket</h4>
                            <div class="form-group">
                                <label for="stasiunasal" style="color: black;" >Stasiun Asal</label>
                                <select class="form-control" id="stasiunasal" name="stasiunasal" required>
                                <option value="" disabled selected>Pilih stasiun asal</option>
                                <?php
                                // Koneksi ke database
                                $conn = new mysqli('localhost', 'root', '', 'kai');
                                if ($conn->connect_error) {
                                    die("Koneksi gagal: " . $conn->connect_error);
                                }

                                // Ambil stasiun dari database
                                $sql = "SELECT DISTINCT stasiunasal FROM jadwalkai";
                                $result = $conn->query($sql);
                                while ($row = $result->fetch_assoc()) {
                                    echo '<option value="' . htmlspecialchars($row['stasiunasal']) . '">' . htmlspecialchars($row['stasiunasal']) . '</option>';
                                }
                                $conn->close();
                                ?>
                                </select>
                                <br>
                                <label for="stasiuntujuan" style="color: black;" >Stasiun Tujuan</label>
                                <select class="form-control" id="stasiuntujuan" name="stasiuntujuan" required>
                                <option value="" disabled selected>Pilih stasiun tujuan</option>
                                <?php
                                // Koneksi ke database
                                $conn = new mysqli('localhost', 'root', '', 'kai');
                                if ($conn->connect_error) {
                                    die("Koneksi gagal: " . $conn->connect_error);
                                }

                                // Ambil stasiun dari database
                                $sql = "SELECT DISTINCT stasiuntujuan FROM jadwalkai";
                                $result = $conn->query($sql);
                                while ($row = $result->fetch_assoc()) {
                                    echo '<option value="' . htmlspecialchars($row['stasiuntujuan']) . '">' . htmlspecialchars($row['stasiuntujuan']) . '</option>';
                                }
                                $conn->close();
                                ?>
                                </select>
                                <br>
                                <label for="date" style="color: black;">Tanggal Berangkat</label>
                                <br>
                                <input type="date" id="date" name="date" required>
                                <br><br>
                                <button type="submit" class="btn btn-secondary">Cari Tiket</button>
                            </div>
                            </div>
                        </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</section>
<?php include 'footer.php'; ?>