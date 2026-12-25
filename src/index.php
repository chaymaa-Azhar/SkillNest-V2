<?php
session_start();
require_once "config/database.php";

// Liste des catégories pour le filtre
$categories = $pdo->query("SELECT id, nom FROM categories")->fetchAll();

// Si une catégorie est choisie dans l'URL (?categorie=2)
if (isset($_GET["categorie"]) && $_GET["categorie"] != "") {
    $sql = "SELECT courses.id, courses.titre, courses.formateur, courses.prix, categories.nom AS categorie
            FROM courses
            INNER JOIN categories ON categories.id = courses.category_id
            WHERE courses.statut = 'publie' AND courses.category_id = ?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$_GET["categorie"]]);
} else {
    $sql = "SELECT courses.id, courses.titre, courses.formateur, courses.prix, categories.nom AS categorie
            FROM courses
            INNER JOIN categories ON categories.id = courses.category_id
            WHERE courses.statut = 'publie'";
    $stmt = $pdo->query($sql);
}
$cours = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Catalogue</title>
</head>
<body>
<?php include "menu.php"; ?>

<h1>Catalogue des cours</h1>

<form method="get">
    <select name="categorie">
        <option value="">Toutes les catégories</option>
        <?php foreach ($categories as $cat) { ?>
            <option value="<?php echo $cat["id"]; ?>">
                <?php echo htmlspecialchars($cat["nom"]); ?>
            </option>
        <?php } ?>
    </select>
    <button type="submit">Filtrer</button>
</form>

<?php foreach ($cours as $c) { ?>
    <p>
        <a href="course.php?id=<?php echo $c["id"]; ?>">
            <?php echo htmlspecialchars($c["titre"]); ?>
        </a>
        - <?php echo htmlspecialchars($c["formateur"]); ?>
        - <?php echo htmlspecialchars($c["categorie"]); ?>
        - <?php echo $c["prix"]; ?> DH
    </p>
<?php } ?>
</body>
</html>