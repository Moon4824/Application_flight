<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - E-commerce</title>
    <link rel="stylesheet" href="/assets/styles.css">
</head>

<body>
    <header>
        <div class="container">
            <nav>
                <a href="mini-template" class="logo">E-Varotra</a>
                <ul class="menu">
                    <li><a href="mini-template">Accueil</a></li>
                    <li><a href="addProduct">Add</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main>
        <h1>Bienvenue sur notre boutique</h1>
        <section class="product-list">
                <?php
                if (isset($products) && is_array($products)) {
                    foreach ($products as $product) {
                ?>
                        <article class="product-card">
                            <a href="produit/<?php echo $product['id']; ?>">
                                <img src="<?php echo $product['urlimage']; ?>" alt="<?php echo $product['nom']; ?>">
                                <h2><?php echo $product['nom']; ?></h2>
                                <p>Prix : <?php echo number_format($product['prix'], 0, ',', ' '); ?> Ar</p>
                            </a>
                        </article>
                <?php
                    }
                } else {
                    echo '<p>Aucun produit n\'a été trouvé.</p>';
                }
                ?>
        </section>
    </main>
    <footer>
        <p>&copy; 2025 E-Varotra</p>
    </footer>
</body>

</html>