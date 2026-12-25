<?php
session_start();
require_once "config/database.php";

if (!isset($_SESSION["user_id"])) {
    header("Location: login.php");
    exit;
}

$stmt = $pdo->prepare("SELECT courses.id, courses.titre, enrollments.progression, enrollments.date_inscription
                       FROM enrollments
                       INNER JOIN courses ON courses.id = enrollments.course_id
                       WHERE enrollments.user_id = ?");
$stmt->execute([$_SESSION["user_id"]]);
$mes_cours = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes cours</title>
</head>
<body>
<?php include "menu.php"; ?>

<h1>Mes cours</h1>

<?php foreach ($mes_cours as $c) { ?>
    <p>
        <a href="course.php?id=<?php echo $c["id"]; ?>"><?php echo htmlspecialchars($c["titre"]); ?></a>
        - Progression : <?php echo $c["progression"]; ?> %
        - Inscrit le <?php echo $c["date_inscription"]; ?>
    </p>
<?php } ?>
</body>
</html>