<?php
session_start();
require_once "config/database.php";

// Visiteur ou apprenant -> renvoyé vers la connexion
if (!isset($_SESSION["role"]) || $_SESSION["role"] != "admin") {
    header("Location: login.php");
    exit;
}

$message = "";
$categories = $pdo->query("SELECT id, nom FROM categories")->fetchAll();

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $titre = trim($_POST["titre"]);
    $description = trim($_POST["description"]);
    $formateur = trim($_POST["formateur"]);
    $niveau = $_POST["niveau"];
    $langue = $_POST["langue"];
    $duree = $_POST["duree"];
    $prix = $_POST["prix"];
    $categorie = $_POST["categorie"];

    if ($titre == "" || $description == "" || $formateur == "") {
        $message = "Le titre, la description et le formateur sont obligatoires.";
    } elseif ($duree <= 0) {
        $message = "La durée doit être supérieure à 0.";
    } else {
        $sql = "INSERT INTO courses (titre, description_courte, formateur, niveau, langue, duree_heures, prix, category_id)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        $stmt = $pdo->prepare($sql);
        $stmt->execute([$titre, $description, $formateur, $niveau, $langue, $duree, $prix, $categorie]);
        $message = "Cours ajouté (en brouillon).";
    }
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter un cours</title>
</head>
<body>
<?php include "menu.php"; ?>

<h1>Ajouter un cours</h1>

<?php if ($message != "") { ?>
    <p><b><?php echo htmlspecialchars($message); ?></b></p>
<?php } ?>

<form method="post">
    <p>Titre : <input type="text" name="titre"></p>
    <p>Description : <input type="text" name="description"></p>
    <p>Formateur : <input type="text" name="formateur"></p>
    <p>Niveau :
        <select name="niveau">
            <option value="debutant">debutant</option>
            <option value="intermediaire">intermediaire</option>
            <option value="avance">avance</option>
        </select>
    </p>
    <p>Langue :
        <select name="langue">
            <option value="fr">fr</option>
            <option value="ar">ar</option>
            <option value="en">en</option>
        </select>
    </p>
    <p>Durée (heures) : <input type="number" name="duree" value="1"></p>
    <p>Prix (DH) : <input type="number" name="prix" value="0"></p>
    <p>Catégorie :
        <select name="categorie">
            <?php foreach ($categories as $cat) { ?>
                <option value="<?php echo $cat["id"]; ?>"><?php echo htmlspecialchars($cat["nom"]); ?></option>
            <?php } ?>
        </select>
    </p>
    <button type="submit">Ajouter</button>
</form>
</body>
</html>