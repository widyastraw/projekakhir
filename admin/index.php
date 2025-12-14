<?php include 'header.php'; ?>

<div class="content-wrapper">
  <section class="content-header">
    <h1>DATA TIKET</h1>
    <ol class="breadcrumb">
      <li><a href="index.php"><i class="fa fa-dashboard"></i> Home</a></li>
      <li class="active">DATA TIKET</li>
    </ol>
  </section>

  <section class="content">
    <div class="row">
      <section class="col-lg-10 col-lg-offset-1">
        <div class="box box-info">
          <div class="box-body">
            <div class="table-responsive">
              <table class="table table-bordered table-striped" id="table-datatable">
                <thead>
                  <tr>
                    <th width="1%">ID</th>
                    <th>STASIUN ASAL</th>
                    <th>STASIUN TUJUAN</th>
                    <th>KELAS</th>
                    <th>NAMA KERETA</th>
                    <th>NAMA PENUMPANG</th>
                    <th>KEBERANGKATAN</th>
                    <th>TANGGAL</th>
                    <th>JUMLAH PENUMPANG</th>
                    <th>HARGA</th>
                    <th>NOMOR PONSEL</th>
                  </tr>
                </thead>
                <tbody>
                  <?php
                  // Koneksi ke database
                  $conn = new mysqli("localhost", "root", "", "kai");
                  if ($conn->connect_error) {
                      die("Koneksi gagal: " . $conn->connect_error);
                  }

                  // Query untuk mengambil data
                  $sql = "SELECT * FROM pemesanan";
                  $result = $conn->query($sql);

                  // Periksa apakah ada data
                  if ($result->num_rows > 0) {
                      while ($row = $result->fetch_assoc()) {
                          echo "<tr>";
                          echo "<td>" . $row['id'] . "</td>";
                          echo "<td>" . htmlspecialchars($row['stasiun_asal']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['stasiun_tujuan']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['kelas']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['nama_kereta']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['nama_pemesan']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['berangkat']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['tanggal_pemesanan']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['jumlah_penumpang']) . "</td>";
                          echo "<td>Rp " . number_format($row['total_harga'], 0, ',', '.') . "</td>";
                          echo "<td>" . htmlspecialchars($row['no_hp']) . "</td>";
                      }
                  } else {
                      echo "<tr><td colspan='12' class='text-center'>Tidak ada data tiket.</td></tr>";
                  }
                  $conn->close();
                  ?>
                </tbody>
              </table>
            </div>
          </div>

        </div>
      </section>
    </div>
  </section>
</div>

<?php include 'footer.php'; ?>
