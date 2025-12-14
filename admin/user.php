<?php include 'header.php'; ?>

<div class="content-wrapper">
  <section class="content-header">
    <h1>DATA USER</h1>
    <ol class="breadcrumb">
      <li><a href="index.php"><i class="fa fa-dashboard"></i> Home</a></li>
      <li class="active">DATA USER</li>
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
                    <th>NAMA</th>
                    <th>EMAIL</th>
                    <th>PASSWORD</th>
                    <th>CREATED AT</th>
                  </tr>
                </thead>
                <tbody>
                  <?php
                  // Koneksi ke database
                  $conn = new mysqli("localhost", "root", "", "kai");
                  if ($conn->connect_error) {
                      die("Koneksi gagal: " . $conn->connect_error);
                  }

                  // Query untuk mengambil data pengguna
                  $sql = "SELECT * FROM users";
                  $result = $conn->query($sql);

                  // Periksa apakah ada data
                  if ($result->num_rows > 0) {
                      while ($row = $result->fetch_assoc()) {
                          echo "<tr>";
                          echo "<td>" . $row['id'] . "</td>";
                          echo "<td>" . htmlspecialchars($row['name']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['email']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['password']) . "</td>";
                          echo "<td>" . htmlspecialchars($row['created_at']) . "</td>";
                      
                      }
                  } else {
                      echo "<tr><td colspan='5' class='text-center'>Tidak ada data user.</td></tr>";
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
