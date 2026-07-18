<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

include 'db.php';

$result = $conn->query("SELECT * FROM students");

$students = array();

while($row = $result->fetch_assoc()){
    $students[] = $row;
}

echo json_encode($students);

?>