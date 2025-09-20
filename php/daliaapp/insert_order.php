<?php
header('Content-Type: application/json');

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "users";

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die(json_encode(["success" => false, "message" => "Connection failed: " . $conn->connect_error]));
}

// تسجيل البيانات الواردة
error_log("POST Data: " . print_r($_POST, true));

$id = isset($_POST['id']) ? intval($_POST['id']) : 0;
$restaurant_id = intval($_POST['restaurant_id'] ?? 0);
$name = trim($_POST['name'] ?? '');
$description = trim($_POST['description'] ?? '');
$price = floatval($_POST['price'] ?? 0);
$image_url = trim($_POST['image_url'] ?? '');
$category = trim($_POST['category'] ?? '') ?: null; // NULL إذا فارغ
$is_available = isset($_POST['is_available']) ? (intval($_POST['is_available']) ? 1 : 0) : 1;

// التحقق من الحقول المطلوبة
if ($restaurant_id <= 0 || empty($name) || $price <= 0) {
    echo json_encode(["success" => false, "message" => "Missing required fields or invalid value."]);
    exit;
}

// استخدام prepared statements
if ($id > 0) {
    // تحديث
    $stmt = $conn->prepare("UPDATE menu_items SET 
        restaurant_id = ?, name = ?, description = ?, price = ?, image_url = ?, category = ?, is_available = ?
        WHERE id = ?");
    
    if (!$stmt) {
        echo json_encode(["success" => false, "message" => "Prepare failed: " . $conn->error]);
        exit;
    }

    $stmt->bind_param("isdssssi", $restaurant_id, $name, $description, $price, $image_url, $category, $is_available, $id);
    
    if ($stmt->execute()) {
        echo json_encode(["success" => true, "message" => "Menu item updated successfully."]);
    } else {
        error_log("Update Error: " . $stmt->error);
        echo json_encode(["success" => false, "message" => "Error updating item: " . $stmt->error]);
    }
    $stmt->close();

} else {
    // إضافة جديد
    $stmt = $conn->prepare("INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available) 
                           VALUES (?, ?, ?, ?, ?, ?, ?)");
    
    if (!$stmt) {
        echo json_encode(["success" => false, "message" => "Prepare failed: " . $conn->error]);
        exit;
    }

    $stmt->bind_param("isdsssi", $restaurant_id, $name, $description, $price, $image_url, $category, $is_available);
    
    if ($stmt->execute()) {
        echo json_encode(["success" => true, "message" => "Menu item added successfully."]);
    } else {
        error_log("Insert Error: " . $stmt->error);
        echo json_encode(["success" => false, "message" => "Error adding item: " . $stmt->error]);
    }
    $stmt->close();
}

$conn->close();
?>