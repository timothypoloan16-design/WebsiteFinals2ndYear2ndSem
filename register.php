<?php

$conn = new mysqli("localhost", "root", "", "lesserafimdb");

if ($conn->connect_error) {
    die(
        "Connection failed: " .
        $conn->connect_error
    );
}

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = trim($_POST['username']);

    $password = password_hash(
        $_POST['password'],
        PASSWORD_DEFAULT
    );

    $first_name = trim($_POST['first_name']);

    $middle_name = trim($_POST['middle_name']);

    $last_name = trim($_POST['last_name']);

    // CHECK IF USERNAME ALREADY EXISTS
    $checkSql = "
    SELECT * FROM users
    WHERE username='$username'
    ";

    $checkResult = $conn->query($checkSql);

    if ($checkResult->num_rows > 0) {

        $message = "Username already exists.";

    } else {

        $sql = "
        INSERT INTO users
        (
            username,
            password,
            first_name,
            middle_name,
            last_name
        )

        VALUES

        (
            '$username',
            '$password',
            '$first_name',
            '$middle_name',
            '$last_name'
        )
        ";

        if ($conn->query($sql) === TRUE) {

            $message =
                "Registration successful.";

        } else {

            $message =
                "Error: " .
                $conn->error;
        }
    }
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Register</title>

    <link rel="stylesheet" href="stylelogin.css">

</head>
<a href="login.php" class="back-button">
    Back
</a>

<body>

    <div class="login-container">

        <h1>REGISTER</h1>

        <form method="POST">

            <input type="text"
                   name="first_name"
                   placeholder="First Name"
                   required>

            <input type="text"
                   name="middle_name"
                   placeholder="Middle Name">

            <input type="text"
                   name="last_name"
                   placeholder="Last Name"
                   required>

            <input type="text"
                   name="username"
                   placeholder="Username"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Password"
                   required>

            <button type="submit">
                Register
            </button>

        </form>

        <p class="message">
            <?php echo $message; ?>
        </p>

    </div>

</body>
</html>