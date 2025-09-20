<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "users";

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die(json_encode(["success" => false, "message" => "Connection failed"]));
}

$id = $_POST['id'];
$username = $_POST['username'];
$dob = $_POST['dob'];
$location = $_POST['location'];
$password = $_POST['password'];
$phone = $_POST['phone'];
$email = $_POST['email'];

$stmt = $conn->prepare("UPDATE users SET username = ?, dob = ?, location = ?, password = ?, phone = ?, email = ? WHERE id = ?");
$stmt->bind_param("ssssssi", $username, $dob, $location, $password, $phone, $email, $id);

if ($stmt->execute()) {
    echo json_encode(["success" => true]);
} else {
    echo json_encode(["success" => false, "message" => "Update failed"]);
}

$stmt->close();
$conn->close();
?>
