<?php include 'header.php'; ?>

<div class="content-wrapper">

  <section class="content-header">
    <h1>
      DATA KEBERANGKATAN KERETA
    </h1>
    <ol class="breadcrumb">
      <li><a href="index.php"><i class="fa fa-dashboard"></i> Home</a></li>
      <li class="active">DATA KEBERANGKATAN</li>
    </ol>
    <section class="content">
    <div class="row">
      <section class="col-lg-10 col-lg-offset-1">
        <div class="box box-info">

          <div class="box-header">
            <h3 class="box-title">KEBERANGKATAN KERETA</h3>
            <a href="berangkat_tambah.php" class="btn btn-info btn-sm pull-right"><i class="fa fa-plus"></i> &nbsp Tambah Keberangkatan</a>              
          </div>
          <div class="box-body">
            <div class="table-responsive">
              <table class="table table-bordered table-striped" id="table-datatable">
                <thead>
                  <tr>
                    <th>ID KERETA</th>
                    <th>STASIUN ASAL</th>
                    <th>STASIUN TUJUAN</th>
                    <th>KELAS</th>
                    <th>NAMA KERETA</th>
                    <th>KEBERANGKATAN</th>
                    <th>HARGA</th>
                    <th width="10%">OPSI</th>
                  </tr>
                </thead>
                <tbody>
                    <tr>
                <?php
                    include 'koneksi.php';
                    $data = mysqli_query($conn, "select * from jadwalkai");
                    while ($a = mysqli_fetch_array($data)){
                    ?>
                    <th><?php echo $a['id_berangkat']; ?></th>
                    <th><?php echo $a['stasiunasal']; ?></th>
                    <th><?php echo $a['stasiuntujuan'];?></th>
                    <th><?php echo $a['kelas'];?></th>
                    <th><?php echo $a['namakereta'];?></th>
                    <th><?php echo $a['berangkat'];?></th>
                    <th><?php echo $a['harga'];?></th>
                    <td>
                    <a class="btn btn-warning btn-sm" href="berangkat_edit.php?id=<?php echo $a['id_berangkat'] ?>"><i class="fa fa-cog"></i></a>
                    <a class="btn btn-danger btn-sm" href="berangkat_hapus.php?id=<?php echo $a['id_berangkat'] ?>"><i class="fa fa-trash"></i></a>
                    </td>
                    </tr>
                <?php    
                }
                ?>
                
                </tbody>
              </table>
            </div>
          </div>

        </div>
      </section>
  </section>
</div>
<?php include 'footer.php'; ?>