<link rel="stylesheet" href="style.css">
<nav>
    <span class="logo">SkillNest</span>
    <a href="index.php">Catalogue</a>

    <?php if (isset($_SESSION["user_id"])) { ?>
        <a href="my-courses.php">Mes cours</a>
        <?php if ($_SESSION["role"] == "admin") { ?>
            <a href="admin_add_course.php">Ajouter un cours</a>
        <?php } ?>
        <a href="logout.php">Déconnexion</a>
    <?php } else { ?>
        <a href="register.php">Créer un compte</a>
        <a href="login.php">Connexion</a>
    <?php } ?>
</nav>