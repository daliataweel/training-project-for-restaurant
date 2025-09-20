<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "users";

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die(json_encode(["success" => false, "message" => "Connection failed"]));
}

// ✅ عدلنا الاستعلام ليشمل latitude و longitude
$sql = "SELECT id, name, logo, phone, address, latitude, longitude FROM restaurants";
$result = $conn->query($sql);

$restaurants = [];

if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $restaurants[] = $row;
    }
    echo json_encode(["success" => true, "data" => $restaurants]);
} else {
    echo json_encode(["success" => true, "data" => []]);
}

$conn->close();
?>
