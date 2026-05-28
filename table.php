<?php
session_start();

if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}
?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Database Tables</title>

    <link rel="stylesheet" href="styletable.css">
</head>

<body>
    <a href="logout.php" class="logout-button">
    Logout
    </a>

    <h1 class="header">
        DATABASE TABLES
    </h1>

    <div class="table-container">

        <a href="mainpage/read.php" class="table-button">
            MainPage
        </a>

        <a href="mainpageimages/read.php" class="table-button">
            MainPageImages
        </a>

        <a href="members/read.php" class="table-button">
            Members
        </a>

        <a href="memberroles/read.php" class="table-button">
            MemberRoles
        </a>

        <a href="memberimages/read.php" class="table-button">
            MemberImages
        </a>

        <a href="hitsongs/read.php" class="table-button">
            HitSongs
        </a>

        <a href="history/read.php" class="table-button">
            History
        </a>

        <a href="historyparts/read.php" class="table-button">
            HistoryParts
        </a>

        <a href="historyimages/read.php" class="table-button">
            HistoryImages
        </a>

    </div>

</body>
</html>