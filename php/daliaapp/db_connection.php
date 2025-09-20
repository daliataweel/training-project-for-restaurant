<?php
$servername = "localhost";  // اسم الخادم (عادةً يكون localhost)
$username = "root";         // اسم المستخدم لقاعدة البيانات
$password = "";             // كلمة مرور قاعدة البيانات (إذا كانت فارغة)
$dbname = "users";          // اسم قاعدة البيانات التي تحتوي على الجداول

// إنشاء الاتصال بقاعدة البيانات
$conn = mysqli_connect($servername, $username, $password, $dbname);

// التحقق من الاتصال
if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());  // إذا فشل الاتصال سيظهر خطأ
}
?>
