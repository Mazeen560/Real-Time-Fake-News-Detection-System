<?php
session_start();
error_reporting(0);
include('includes/dbconnection.php');

    if(isset($_POST['search']))
  {
		$trmsaid=$_SESSION['trmsaid'];
		$sdata=$_POST['searchdata'];
		$fdate=$_POST['fromdate'];
		$tdate=$_POST['todate'];
      $sql="update tblinput set fromdate=:fdate,todate=:tdate,news=:sdata where id='1'";
		$query=$dbh->prepare($sql);
		$query->bindParam(':fdate',$fdate,PDO::PARAM_STR);
		$query->bindParam(':tdate',$tdate,PDO::PARAM_STR);
		$query->bindParam(':sdata',$sdata,PDO::PARAM_STR);
		$query->execute();

			
			//echo "<script>window.open(window.location.href ='python-test.php')</script>";
      $command = escapeshellcmd('python finalalgo.py');
      $output = shell_exec($command);


	}
  
?>
<!doctype html>
<html class="no-js" lang="en">
<head>
   
    <title>Fake News</title>
    

    <link rel="apple-touch-icon" href="apple-icon.png">
    <link rel="shortcut icon" href="favicon.ico">


    <link rel="stylesheet" href="vendors/bootstrap/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="vendors/font-awesome/css/font-awesome.min.css">
    <link rel="stylesheet" href="vendors/themify-icons/css/themify-icons.css">
    <link rel="stylesheet" href="vendors/flag-icon-css/css/flag-icon.min.css">
    <link rel="stylesheet" href="vendors/selectFX/css/cs-skin-elastic.css">

    <link rel="stylesheet" href="assets/css/style.css">
    <link rel="stylesheet" href="assets/css/jquery-ui.css">

    <link href='https://fonts.googleapis.com/css?family=Open+Sans:400,600,700,800' rel='stylesheet' type='text/css'>



</head>

<body>
    <!-- Left Panel -->

    <?php include_once('includes/sidebar.php');?>

    <div id="right-panel" class="right-panel">

        <!-- Header-->
        <?php include_once('includes/header.php');?>
        <div class="breadcrumbs" style="background-color: #5d1d17;">
            <div class="col-sm-4">
                <div class="page-header float-left" style="background-color: #5d1d17;">
                    <div class="page-title"style="background-color: #5d1d17;color:white">
                        <h1>Search News</h1>
                    </div>
                </div>
            </div>
            <div class="col-sm-8">
                <div class="page-header float-right" style="background-color: #5d1d17;">
                    <div class="page-title" style="background-color: #5d1d17;">
                        <ol class="breadcrumb text-right"style="background-color: #5d1d17;color:white">
                          
                            <li><a href="search.php">Search News</a></li>
                            <li class="active">Search</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>

        <div class="content mt-3">
            <div class="animated fadeIn">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="card">
                            <div class="card-header">
                                <strong class="card-title">Select Date</strong>
                            </div>

<form name="" method="post" action="search.php" enctype="multipart/form-data" style="padding-top: 20px">
                        <div class="row">
                            <div class="col-12">
                                <div class="card-box">
                                   
                                   
													<div class="form-group row">
                                                        <label class="col-3 col-form-label" for="example-email" style="padding-left: 50px"><strong>From</strong></label>
                                                        <div class="col-3">
                                                            <input id="fromdate" type="text" name="fromdate" id="fromdate" required="true" class="form-control" value="" placeholder="select date">
                                                        </div>
														<label class="col-2 col-form-label" for="example-email" style="padding-left: 50px"><strong>To</strong></label>
                                                        <div class="col-4" style="padding-right: 50px">
                                                            <input id="todate" type="text" name="todate" id="todate" required="true" class="form-control" value="" placeholder="select date">
                                                        </div>
														
                                                    </div>
													 
														 <div class="form-group row">
													
                                                        <div class="col-9">
                                                            <input type="text" id="searchdata"  name="searchdata" required="true" placeholder="Enter the news.." class="form-control" style="margin-left: 20px">
                                                        </div>
														 <div class="col-3">
														<p style="text-align: center;"><button type="submit" class="btn btn-primary btn-sm" name="search" id="search"  style="background-color: #5d1d17;border-color:#5d1d17;height:35px"  >
                                                            <i class="fa fa-dot-circle-o"></i> Search
                                                        </button></p>
														</div>
														</div>
                                                    </div> 
												</form>     
                        </div>
                    </div>
                </div>
            </div><!-- .animated -->
        </div><!-- .content -->
    </div><!-- /#right-panel -->
	</div>

	<div class="card">
	 <div class="card-header">
                                <strong class="card-title">Real Time News</strong>
                            </div>
	<div class="card-body" style="display:inline-block;height:200px;width:1000px;overflow-x:auto;">

                                <table class="table">
                                    <thead>
                                        <tr>
                                            <tr>
                  <th>S.NO</th>
            
                  <th>Title</th>
                  <th>Media</th> 
				<th>Description</th>  					
                   <th>Link</th>
                </tr>
                                        </tr>
                                        </thead>
                                    <?php

$sql="SELECT * from tblrealtimenews";
$query = $dbh -> prepare($sql);
$query->execute();
$results=$query->fetchAll(PDO::FETCH_OBJ);

$cnt=1;
if($query->rowCount() > 0)
{
foreach($results as $row)
{               ?>   
              
                <tr>
                  <td><?php echo htmlentities($cnt);?></td>
				<td><?php  echo htmlentities($row->title);?></td>
                  <td><?php  echo htmlentities($row->media);?></td>
				   <td><?php  echo htmlentities($row->descr);?></td>
                  <td><a href="<?php echo htmlentities ($row->urllink);?>"><?php  echo htmlentities($row->urllink);?></a></td>
                </tr>
                 <?php 
$cnt=$cnt+1;
} } else { ?>
  <tr>
    <td colspan="8"> No record found against this search</td>

  </tr>
   
<?php } ?>

                                </table>
                            </div>
							
							
							</div>
							
					
							<div class="card">
							<div class="card-header">
                                <strong class="card-title">Result</strong>
                            </div>
							<div class="form-group row">
							
							<?php
							
								
							$sql="SELECT * from tblfinalresult";
							$query = $dbh -> prepare($sql);
							$query->execute();
							$results=$query->fetchAll(PDO::FETCH_OBJ);

							$cnt=1;
							if($query->rowCount() > 0)
							{
							foreach($results as $row)
							{               ?>   
							
							
							
								<div class="col-11">
								<label style="margin-left: 20px">News is : </label>
									<input type="text" id="txtgenuine"  name="txtgenuine" required="true" placeholder="News is..." class="form-control" style="margin-left: 20px;color:#5d1d17;text-align:center" value="<?php  echo htmlentities($row->output);?>">
                                </div>
								<?php  } } ?>
								
                            </div>
							</div>
    <!-- Right Panel -->


    <script src="vendors/jquery/dist/jquery.min.js"></script>
    <script src="vendors/popper.js/dist/umd/popper.min.js"></script>
    <script src="vendors/bootstrap/dist/js/bootstrap.min.js"></script>
    <script src="assets/js/main.js"></script>
    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <script>
        $( function() {
            $( "#fromdate" ).datepicker();
            $( "#todate" ).datepicker();
        } );
    </script>


</body>

</html>
