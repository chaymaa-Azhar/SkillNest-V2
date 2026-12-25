<?php
session_start();
require_once "config/database.php";

// Visiteur -> retour à la connexion
if (!isset($_SESSION["user_id"])) {
    header("Location: login.php");
    exit;
}

$message = "";
$course_id = $_POST["course_id"] ?? 0;

// Vérifier si déjà inscrit
$stmt = $pdo->prepare("SELECT id FROM enrollments WHERE user_id = ? AND course_id = ?");
$stmt->execute([$_SESSION["user_id"], $course_id]);

if ($stmt->fetch()) {
    $message = "Vous êtes déjà inscrit à ce cours.";
} else {
    $stmt = $pdo->prepare("INSERT INTO enrollments (user_id, course_id) VALUES (?, ?)");
    $stmt->execute([$_SESSION["user_id"], $course_id]);
    $message = "Inscription réussie !";
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription</title>
</head>
<body>
<?php include "menu.php"; ?>

<p><b><?php echo htmlspecialchars($message); ?></b></p>
<a href="my-courses.php">Voir mes cours</a>
</body>
</html>