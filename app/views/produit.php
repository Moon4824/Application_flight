<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $product['nom']; ?> - E-commerce</title>
    <link rel="stylesheet" href="/assets/styles.css">
</head>

<body>
    <header>
        <div class="container">
            <nav>
                <a href="/mini-template" class="logo">E-Varotra</a>
                <ul class="menu">
                    <li><a href="/mini-template">Accueil</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main>
        <?php if (isset($product)) : ?>
            <section class="product-detail">
                <img src="<?php echo $product['urlimage']; ?>" alt="<?php echo $product['nom']; ?>">
                <div class="info">
                    <h1><?php echo $product['nom']; ?></h1>
                    <p><?php echo $product['descriptionP']; ?></p>
                    <p><strong>Prix :</strong> <?php echo number_format($product['prix'], 0, ',', ' '); ?>Ar</p>
                    <br>
                    <a href="/mini-template"><button>Back</button></a>
                </div>
            </section>
        <?php else : ?>
            <h1>Produit non trouvé</h1>
            <p>Désolé, l'article que vous recherchez n'existe pas.</p>
        <?php endif; ?>

        
    </main>

    <footer>
        <p>&copy; 2025 E-Varotra</p>
    </footer>
</body>

</html>