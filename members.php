<?php

$conn = new mysqli("localhost", "root", "", "lesserafimdb");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "
SELECT 
    Members.MemberID,
    Members.Name,
    MemberImages.ImagePath,
    GROUP_CONCAT(MemberRoles.Role SEPARATOR ', ') AS Roles
FROM Members
LEFT JOIN MemberRoles 
    ON Members.MemberID = MemberRoles.MemberID
LEFT JOIN MemberImages
    ON Members.MemberID = MemberImages.MemberID
GROUP BY Members.MemberID
";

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
    <title>Members</title>

    <link rel="stylesheet" href="stylemembers.css">

</head>

<body>
    <a href="index.php" class="back-button">
    BACK
    </a>

    <h1 class="headermembers">MEMBERS</h1>

    <div class="members-container">

        <?php while($row = $result->fetch_assoc()) { ?>

            <div class="member">

                <img src="<?php echo $row['ImagePath']; ?>"
                     alt="<?php echo $row['Name']; ?>">

                <p class="name">
                    <?php echo $row['Name']; ?>
                </p>

                <p class="role">
                    Roles: <?php echo $row['Roles']; ?>
                </p>

            </div>

        <?php } ?>

    </div>

</body>
</html>