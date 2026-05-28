<?php

$conn = new mysqli("localhost", "root", "", "lesserafimdb");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "
SELECT 
    History.HistoryID,
    History.Title,

    GROUP_CONCAT(
        HistoryParts.Content
        ORDER BY HistoryParts.PartNumber
        SEPARATOR '<br><br>'
    ) AS FullContent,

    HistoryImages.ImagePath,
    HistoryImages.Name AS ImageName

FROM History

LEFT JOIN HistoryParts
    ON History.HistoryID = HistoryParts.HistoryID

LEFT JOIN HistoryImages
    ON History.HistoryID = HistoryImages.HistoryID

GROUP BY History.HistoryID
";

$result = $conn->query($sql);

if (!$result) {
    die('SQL Error: ' . $conn->error);
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>History</title>

    <link rel="stylesheet" href="stylehistory.css">

</head>

<body>
    <a href="index.php" class="back-button">
    BACK
    </a>

    <h1 class="historyheader">HISTORY</h1>

    <div class="history-container">

        <?php while($row = $result->fetch_assoc()) { ?>

            <section class="history-section">

                <p>

                    <strong>
                        <?php echo strtoupper($row['Title']); ?>
                    </strong>

                    <br><br>

                    <?php echo $row['FullContent']; ?>

                </p>

                <?php if(!empty($row['ImagePath'])) { ?>

                    <div class="image-block">

                        <img src="<?php echo $row['ImagePath']; ?>"
                             alt="<?php echo $row['ImageName']; ?>">

                        <span>
                            (<?php echo $row['ImageName']; ?>)
                        </span>

                    </div>

                <?php } ?>

            </section>

        <?php } ?>

    </div>

</body>
</html>