<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajout Produit - E-commerce</title>
    <link rel="stylesheet" href="/assets/styles.css">
</head>

<body>
    <header>
        <div class="container">
            <nav>
                <a href="mini-template" class="logo">E-Varotra</a>
                <ul class="menu">
                    <li><a href="mini-template">Accueil</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main>
        

        <form action="/ajouter-produit" method="POST" enctype="multipart/form-data">
            <h1>Ajouter un Nouveau Produit</h1>
            <?= \app\security\Csrf::field((int) (Flight::get('config')['security']['csrf_token_lifetime'] ?? 1800)) ?>
            <div>
                <label for="nom">Nom du Produit:</label>
                <input type="text" id="nom" name="nom" required>
            </div>

            <div>
                <label for="prix">Prix (Ar):</label>
                <input type="number" id="prix" name="prix" step="0.01" min="0.01" required>
            </div>

            <div>
                <label for="image">Image du Produit:</label>
                <input type="file" id="image" name="image" accept="image/*" required>
            </div>

            <div>
                <label for="descriptionP">Description:</label>
                <textarea id="descriptionP" name="descriptionP" rows="5"></textarea>
            </div>

            <div>
                <input type="submit" value="Ajouter le Produit">
            </div>

        </form>
    </main>
    <footer>
        <p>&copy; 2025 E-Varotra</p>
    </footer>
</body>

</html>