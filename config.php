<?php
// config.php
$host = "localhost";
$username = "root";
$password = "zia2004#";
$database = "Quizs";

$conn = mysqli_connect($host, $username, $password, $database);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
?>