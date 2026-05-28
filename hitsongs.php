<?php

$conn = new mysqli("localhost", "root", "", "lesserafimdb");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "SELECT * FROM HitSongs";

$result = $conn->query($sql);

if (!$result) {
    die("SQL Error: " . $conn->error);
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hit Songs</title>

    <link rel="stylesheet" href="stylehitsongs.css">

</head>

<body>
    <a href="index.php" class="back-button">
    BACK
    </a>

    <h1 class="headerhitsongs">HIT SONGS</h1>

    <div class="songs-container">

        <?php while($row = $result->fetch_assoc()) { ?>

            <div class="song">

                <a href="<?php echo $row['Link']; ?>"
                   target="_blank">

                    <img src="<?php echo $row['Photo']; ?>"
                         alt="<?php echo $row['SongName']; ?>">

                </a>

                <p class="lyrics">

                    <strong>
                        <?php echo strtoupper($row['SongName']); ?>
                    </strong>

                    <br><br>

                    <?php echo nl2br($row['Lyrics']); ?>

                </p>

            </div>

        <?php } ?>

    </div>

</body>
</html>