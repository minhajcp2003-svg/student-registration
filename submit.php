
<?php

require_once "db.php";

if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    http_response_code(405);
    exit("Invalid request.");
}

$name = trim($_POST["name"] ?? "");
$email = trim($_POST["email"] ?? "");
$phone = trim($_POST["phone"] ?? "");
$course = trim($_POST["course"] ?? "");
$message = trim($_POST["message"] ?? "");

$allowedCourses = [
    "Web Development",
    "DevOps",
    "Python",
    "Digital Marketing"
];

// Server-side validation
if (
    strlen($name) < 3 ||
    strlen($name) > 100 ||
    !filter_var($email, FILTER_VALIDATE_EMAIL) ||
    strlen($email) > 150 ||
    !preg_match('/^[0-9]{10}$/', $phone) ||
    !in_array($course, $allowedCourses, true) ||
    strlen($message) > 5000
) {
    http_response_code(422);
    exit("Invalid input. Please check your details.");
}

try {

    $sql = "INSERT INTO students
            (name, email, phone, course, message)
            VALUES
            (:name, :email, :phone, :course, :message)";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        ':name' => $name,
        ':email' => $email,
        ':phone' => $phone,
        ':course' => $course,
        ':message' => $message
    ]);

    echo "<h2>Registration Successful!</h2>";
    echo "<p>Your details have been saved successfully.</p>";
    echo '<a href="index.html">Back to Registration</a>';

} catch (PDOException $e) {
    error_log($e->getMessage());
    http_response_code(500);
    echo "Something went wrong. Please try again later.";
}

?>

