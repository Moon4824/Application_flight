<?php

namespace app\controllers;

// use flight\Engine;
use app\models\ProductModel;
use Flight;

class WelcomeController
{


    public function home(){
        $productModel = new ProductModel(Flight::db());
        $products = $productModel->getProducts();
        Flight::render('mini-template', ['products' => $products]);
    }

    public function productDetail($id){
        $productModel = new ProductModel(Flight::db());
        $product = $productModel->getProduct($id);
        Flight::render('produit', ['product' => $product]);
    }

    public function ajout_Product(){

        $productModel = new ProductModel(Flight::db());
        
        $nom = Flight::request()->data->nom;
        $prix = (float)Flight::request()->data->prix;
        $descriptionP = Flight::request()->data->descriptionP;

        // Gestion de l'upload de l'image
        $imagePath = null;
        if (isset($_FILES['image']) && $_FILES['image']['error'] === UPLOAD_ERR_OK) {
            $uploadConfig = Flight::get('config')['app'];
            $uploadDir = rtrim($uploadConfig['upload_directory'], DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
            $extension = strtolower(pathinfo($_FILES['image']['name'], PATHINFO_EXTENSION));
            $fileName = bin2hex(random_bytes(16)) . ($extension !== '' ? '.' . $extension : '');
            $targetPathServer = $uploadDir . $fileName;

            if (!is_dir($uploadDir)) {
                mkdir($uploadDir, 0755, true);
            }
            if (move_uploaded_file($_FILES['image']['tmp_name'], $targetPathServer)) {
                $imagePath = rtrim($uploadConfig['upload_url'], '/') . '/' . $fileName;

            } else {
                Flight::redirect('/addProduct?error=upload_failed');
                return;
            }
            
        } else{
            Flight::redirect('/addProduct?error=no_image');
            return;
        }

        $newProduct = $productModel->insertProduct($nom, $prix, $imagePath, $descriptionP);

        if ($newProduct) {
            Flight::redirect('/mini-template?succes=newProduct');
        } else{
            Flight::redirect('/addProduct?error=insert_failed');
        }

    }


    // 



}
