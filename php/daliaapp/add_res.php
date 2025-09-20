<?php

include('db_connection.php');  // تضمين الاتصال بقاعدة البيانات

// استلام البيانات المدخلة (owner_id، name، address، phone، logo، longitude، latitude)
$owner_id = $_POST['owner_id'] ?? '';    // معرف المالك (يجب أن يتم إرساله من Flutter بعد تسجيل الدخول)
$name = $_POST['name'] ?? '';            // اسم المطعم
$address = $_POST['address'] ?? '';      // عنوان المطعم
$phone = $_POST['phone'] ?? '';          // رقم الهاتف
$logo = $_POST['logo'] ?? '';            // رابط الشعار (اختياري)
$longitude = $_POST['longitude'] ?? '';  // خط الطول
$latitude = $_POST['latitude'] ?? '';    // خط العرض

// التحقق من وجود بيانات أساسية
if (empty($owner_id) || empty($name) || empty($address) || empty($phone)) {
    echo json_encode(['success' => false, 'message' => 'Owner ID, Name, Address, and Phone are required!']);
    exit();
}

// يمكنك إضافة تحقق إذا أردت من صحة خطوط الطول والعرض (مثلاً التأكد من أنها أرقام ضمن النطاق الصحيح)

// استعلام لإضافة المطعم إلى قاعدة البيانات مع خطوط الطول والعرض
$query = "INSERT INTO `restaurants` (`owner_id`, `name`, `address`, `phone`, `logo`, `longitude`, `latitude`)
          VALUES ('$owner_id', '$name', '$address', '$phone', '$logo', '$longitude', '$latitude')";

// تنفيذ الاستعلام
if (mysqli_query($conn, $query)) {
    echo json_encode(['success' => true, 'message' => 'Restaurant added successfully']);
} else {
    echo json_encode(['success' => false, 'message' => 'Error adding restaurant: ' . mysqli_error($conn)]);
}

// إغلاق الاتصال بقاعدة البيانات
mysqli_close($conn);

?>
