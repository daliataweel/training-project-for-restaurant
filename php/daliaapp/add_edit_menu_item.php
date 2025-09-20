<?php
header('Content-Type: application/json');

// الاتصال بقاعدة البيانات
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "users";

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die(json_encode(["success" => false, "message" => "Connection failed: " . $conn->connect_error]));
}

// قراءة البيانات من POST
$id = isset($_POST['id']) ? intval($_POST['id']) : 0; // إذا صفر أو غير موجود = إضافة جديد
$restaurant_id = isset($_POST['restaurant_id']) ? intval($_POST['restaurant_id']) : 0;
$name = isset($_POST['name']) ? $conn->real_escape_string($_POST['name']) : '';
$description = isset($_POST['description']) ? $conn->real_escape_string($_POST['description']) : '';
$price = isset($_POST['price']) ? floatval($_POST['price']) : 0;
$image_url = isset($_POST['image_url']) ? $conn->real_escape_string($_POST['image_url']) : '';
$category = isset($_POST['category']) ? $conn->real_escape_string($_POST['category']) : '';
$is_available = isset($_POST['is_available']) ? intval($_POST['is_available']) : 1; // 1 متوفر بشكل افتراضي

// تحقق من البيانات الأساسية
if ($restaurant_id == 0 || empty($name) || $price <= 0) {
    echo json_encode(["success" => false, "message" => "Missing required fields or invalid price."]);
    exit;
}

if ($id > 0) {
    // تعديل عنصر موجود
    $sql = "UPDATE menu_items SET 
            restaurant_id = $restaurant_id,
            name = '$name',
            description = '$description',
            price = $price,
            image_url = '$image_url',
            category = '$category',
            is_available = $is_available
            WHERE id = $id";

    if ($conn->query($sql) === TRUE) {
        echo json_encode(["success" => true, "message" => "Menu item updated successfully."]);
    } else {
        echo json_encode(["success" => false, "message" => "Error updating item: " . $conn->error]);
    }
} else {
    // إضافة عنصر جديد
    $sql = "INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available) VALUES
            ($restaurant_id, '$name', '$description', $price, '$image_url', '$category', $is_available)";

    if ($conn->query($sql) === TRUE) {
        echo json_encode(["success" => true, "message" => "Menu item added successfully."]);
    } else {
        echo json_encode(["success" => false, "message" => "Error adding item: " . $conn->error]);
    }
}

$conn->close();
?>
