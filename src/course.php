<?php
session_start();
require_once "config/database.php";

$id = $_GET["id"] ?? 0;

// Le cours
$stmt = $pdo->prepare("SELECT * FROM courses WHERE id = ? AND statut = 'publie'");
$stmt->execute([$id]);
$cours = $stmt->fetch();

// Les leçons dans l'ordre
$stmt = $pdo->prepare("SELECT * FROM lessons WHERE course_id = ? ORDER BY position");
$stmt->execute([$id]);
$lecons = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Cours</title>
</head>
<body>
<?php include "menu.php"; ?>

<?php if (!$cours) { ?>
    <p>Cours introuvable.</p>
<?php } else { ?>
    <h1><?php echo htmlspecialchars($cours["titre"]); ?></h1>
    <p><?php echo htmlspecialchars($cours["description_courte"]); ?></p>
    <p>Formateur : <?php echo htmlspecialchars($cours["formateur"]); ?></p>
    <p>Niveau : <?php echo htmlspecialchars($cours["niveau"]); ?> -
       Durée : <?php echo $cours["duree_heures"]; ?> h -
       Prix : <?php echo $cours["prix"]; ?> DH</p>

    <?php if (isset($_SESSION["user_id"]) && $_SESSION["role"] == "apprenant") { ?>
        <form method="post" action="enroll.php">
            <input type="hidden" name="course_id" value="<?php echo $cours["id"]; ?>">
            <button type="submit">S'inscrire à ce cours</button>
        </form>
    <?php } ?>

    <h2>Leçons</h2>
    <?php foreach ($lecons as $l) { ?>
        <p>
            <?php echo $l["position"]; ?>.
            <?php echo htmlspecialchars($l["titre"]); ?>
            (<?php echo $l["duree_minutes"]; ?> min)
        </p>
    <?php } ?>
<?php } ?>
</body>
</html>