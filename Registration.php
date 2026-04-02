<?php
$username = $_POST['Username'];
$dob = $_POST['dob'];
$phone = $_POST['phone'];
$email = $_POST['email'];
$password = $_POST['password'];
$confirmpassword = $_POST['confirmpassword'];

$conn = new mysqli('Localhost','root','zia2004#','Quizs');
if ($conn->connect_error) {
  die('Connection Failed : '.$conn->connect_error); 
}
else{
  $stmt = $conn->prepare("insert into users(Username, dob, phone_number, email, password, confirm_password) values(?,?,?,?,?,?)");
  $stmt->bind_param("ssisss",$username, $dob, $phone, $email, $password, $confirmpassword);
  $stmt->execute();
  $stmt->close();
  $conn->close();
}
header('Location: Login.html')
?>
