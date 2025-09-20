<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "users";

header("Content-Type: application/json");

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    http_response_code(500);
    die(json_encode(["success" => false, "message" => "Connection failed"]));
}

$owner_id = intval($_GET['owner_id'] ?? 0);

if ($owner_id <= 0) {
    http_response_code(400);
    echo json_encode(["success" => false, "message" => "owner_id is required"]);
    exit();
}

$stmt = $conn->prepare("SELECT id, name, logo, phone, address, latitude, longitude 
                        FROM restaurants WHERE owner_id = ?");
$stmt->bind_param("i", $owner_id);
$stmt->execute();
$result = $stmt->get_result();

$restaurants = [];
while ($row = $result->fetch_assoc()) {
    $restaurants[] = $row;
}

echo json_encode(["success" => true, "data" => $restaurants]);

$stmt->close();
$conn->close();
?>
