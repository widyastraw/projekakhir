<?php 
include 'header.php';
include 'koneksi.php';
?>

<div class="content-wrapper">

  <section class="content-header">
    <h1>
      DATA KEBERANGKATAN KERETA
    </h1>
    <ol class="breadcrumb">
      <li><a href="#"><i class="fa fa-dashboard"></i> Home</a></li>
      <li class="active">DATA KEBERANGKATAN</li>
    </ol>
  </section>

  <section class="content">
    <div class="row">
      <section class="col-lg-6 col-lg-offset-3">       
        <div class="box box-info">

          <div class="box-header">
            <h3 class="box-title">EDIT KEBERANGKATAN KERETA</h3>
            <a href="keberangkatan.php" class="btn btn-info btn-sm pull-right"><i class="fa fa-reply"></i> &nbsp; Kembali</a> 
          </div>
          <div class="box-body">
            <form action="berangkat_update.php" method="post" enctype="multipart/form-data">
              <?php 
              $id = $_GET['id'];              
              $data = mysqli_query($conn, "select * from jadwalkai where id_berangkat='$id'");
              while($d = mysqli_fetch_array($data)){
                ?>

                <div class="form-group">
                  <label>ID Kereta</label>
                  <input type="text" class="form-control" name="id_berangkat" value="<?php echo $d['id_berangkat'] ?>" required="required">
                </div>

                <div class="form-group">
                  <label>Stasiun Asal</label>
                  <input type="text" class="form-control" name="stasiunasal" value="<?php echo $d['stasiunasal'] ?>" required="required">
                </div>

                <div class="form-group">
                  <label>Stasiun Tujuan</label>
                  <input type="text" class="form-control" name="stasiuntujuan" value="<?php echo $d['stasiuntujuan'] ?>" required="required">
                </div>

                <div class="form-group">
                  <label>Kelas</label>
                  <input type="text" class="form-control" name="kelas" value="<?php echo $d['kelas'] ?>" required="required">
                </div>

                <div class="form-group">
                  <label>Nama Kereta</label>
                  <input type="text" class="form-control" name="namakereta" value="<?php echo $d['namakereta'] ?>" required="required">
                </div>

                <div class="form-group">
                  <label>Jam Keberangkatan</label>
                  <input type="text" class="form-control" name="berangkat" value="<?php echo $d['berangkat'] ?>" required="required">
                </div>

                <div class="form-group">
                  <label>Harga</label>
                  <input type="text" class="form-control" name="harga" value="<?php echo $d['harga'] ?>" required="required">
                </div>

                <div class="form-group">
                  <input type="submit" class="btn btn-info" value="Simpan">
                </div>
                <?php
              }

              ?>
              
            </form>
          </div>

        </div>
      </section>
    </div>
  </section>

</div>
<?php include 'footer.php'; ?>