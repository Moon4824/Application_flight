<?php

namespace app\models;

use Flight;

class ProductModel
{

    private $db;

    public function __construct($db){
        $this->db = $db;
    }

    public function getProducts()  {
        $stmt = $this->db->query("SELECT * FROM product");
        return $stmt->fetchAll();
    }

    public function getProduct($id){
        $stmt = $this->db->prepare("SELECT * FROM product WHERE id = ? ");
        $stmt->execute([$id]);
        return $stmt->fetch();
    }

    public function insertProduct($nom,$prix,$urlimage,$descriptionP){
        $stmt = $this->db->prepare("INSERT INTO product (nom, prix, urlimage, descriptionP) VALUES (?, ?, ?, ?)");
        return $stmt->execute([$nom, $prix, $urlimage, $descriptionP]);
    }

}
