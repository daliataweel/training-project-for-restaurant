<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

// التأكد من وصول البيانات
if (!isset($_GET['email']) || !isset($_GET['password'])) {
    echo json_encode([
        'success' => false,
        'message' => 'Email and password required'
    ]);
    exit;
}

$email = $_GET['email'];
$password = $_GET['password'];

// الاتصال بقاعدة البيانات
$conn = new mysqli("localhost", "root", "", "users");

// فحص الاتصال
if ($conn->connect_error) {
    echo json_encode([
        'success' => false,
        'message' => 'Connection failed: ' . $conn->connect_error
    ]);
    exit;
}

// تجهيز الاستعلام
$sql = "SELECT id, username, role FROM users WHERE email = ? AND password = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ss", $email, $password);
$stmt->execute();

$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
    echo json_encode([
        'success' => true,
        'id' => $row['id'],
        'username' => $row['username'],
        'role' => $row['role']
    ]);
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid email or password'
    ]);
}

$stmt->close();
$conn->close();
?>
