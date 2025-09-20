<?php
header('Content-Type: application/json');

// الاتصال بقاعدة البيانات
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "users";

$conn = new mysqli($servername, $username, $password, $dbname);

// التحقق من الاتصال
if ($conn->connect_error) {
    die(json_encode(["success" => false, "message" => "Connection failed: " . $conn->connect_error]));
}

// التحقق من وجود restaurant_id
if (!isset($_GET['restaurant_id'])) {
    echo json_encode(["success" => false, "message" => "Missing restaurant_id"]);
    exit;
}

$restaurantId = intval($_GET['restaurant_id']);

// ✅ جلب كل الأصناف لهذا المطعم بدون فلترة
$sql = "SELECT id, restaurant_id, name, description, price, image_url, category, is_available 
        FROM menu_items 
        WHERE restaurant_id = $restaurantId";

$result = $conn->query($sql);

$menuItems = [];

if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $menuItems[] = $row;
    }
    echo json_encode(["success" => true, "data" => $menuItems]);
} else {
    echo json_encode(["success" => true, "data" => []]);
}

$conn->close();
?>
