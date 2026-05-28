<?php

session_start();

$conn = new mysqli("localhost", "root", "", "lesserafimdb");

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = $_POST['username'];

    $password = $_POST['password'];

    $sql = "
    SELECT *
    FROM Users
    WHERE username='$username'
    ";

    $result = $conn->query($sql);

    if ($result->num_rows > 0) {

        $row = $result->fetch_assoc();

        if (
            password_verify(
                $password,
                $row['password']
            )
        ) {

            $_SESSION['user_id']
                = $row['user_id'];

            $_SESSION['username']
                = $row['username'];

            header(
                "Location: table.php"
            );

            exit();

        } else {

            $message = "Incorrect password.";
        }

    } else {

        $message = "Username not found.";
    }
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Login</title>

    <link rel="stylesheet" href="stylelogin.css">

</head>

<body>
    <a href="index.php" class="back-button">
    Back
    </a>

    <div class="login-container">

        <h1>LOGIN</h1>

        <form method="POST">

            <input type="text"
                   name="username"
                   placeholder="Username"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Password"
                   required>

            <button type="submit">
                Login
            </button>

        </form>

        <p class="message">
            <?php echo $message; ?>
        </p>

        <p class="register-link">
            Don't have an account?
            <a href="register.php">
                Click Here
            </a>
        </p>

    </div>

</body>
</html>