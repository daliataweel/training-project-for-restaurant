<?php
$host = 'localhost';
$db = 'users';
$user = 'root';  // إذا كنتِ تستخدمين XAMPP، المستخدم الافتراضي هو root
$pass = '';      // بدون كلمة مرور في XAMPP

$conn = new mysqli($host, $user, $pass, $db);

// فحص الاتصال
if ($conn->connect_error) {
    die("فشل الاتصال بقاعدة البيانات: " . $conn->connect_error);
}
?>
