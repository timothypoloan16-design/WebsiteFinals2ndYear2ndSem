<?php
$conn = new mysqli("localhost", "root", "", "lesserafimdb");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "SELECT * FROM MainPage LIMIT 1";
$result = $conn->query($sql);

$mainPage = $result->fetch_assoc();

$imageSql = "SELECT * FROM MainPageImages";
$imageResult = $conn->query($imageSql);

$images = [];

while ($row = $imageResult->fetch_assoc()) {
    $images[$row['ImageType']] = $row['ImagePath'];
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home</title>

    <link rel="stylesheet" href="styleindex.css">

    <style>
        .btn_members {
            background-image: url('<?php echo $images['MembersBtn']; ?>');
        }

        .btn_hitsongs {
            background-image: url('<?php echo $images['SongsBtn']; ?>');
        }

        .btn_history {
            background-image: url('<?php echo $images['HistoryBtn']; ?>');
        }
    </style>

</head>

<body>
    <a href="login.php" class="login-button">
    LOGIN
    </a>

    <img class="img-logo"
         src="<?php echo $mainPage['LogoImage']; ?>"
         alt="logo">

    <div class="button-container">

        <div class="item">
            <a href="members.php">
                <button class="btn_members"></button>
            </a>

            <p class="label">
                <?php echo $mainPage['LabelMembers']; ?>
            </p>
        </div>

        <div class="item">
            <a href="hitsongs.php">
                <button class="btn_hitsongs"></button>
            </a>

            <p class="label">
                <?php echo $mainPage['LabelHitSongs']; ?>
            </p>
        </div>

        <div class="item">
            <a href="history.php">
                <button class="btn_history"></button>
            </a>

            <p class="label">
                <?php echo $mainPage['LabelHistory']; ?>
            </p>
        </div>

    </div>

</body>
</html>