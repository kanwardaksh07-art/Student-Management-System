<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

include 'db.php';

$name = $_POST['name'];
$roll = $_POST['roll_number'];
$email = $_POST['email'];
$cgpa = $_POST['cgpa'];

$sql = "INSERT INTO students
(name, roll_number, email, cgpa)
VALUES
('$name', '$roll', '$email', '$cgpa')";

if ($conn->query($sql)) {
    echo "Data Inserted";
} else {
    echo "Error";
}

?>