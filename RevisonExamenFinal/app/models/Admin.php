<?php

namespace app\models;

use flight;
use flight\Engine;
use PDO;

class Admin {

    private $db;
    public function __construct($db) {
        $this->db = $db;
    }

    public function login($nom, $password) {
        $stmt = $this->db->prepare("SELECT * FROM admin WHERE nom = :nom");
        $stmt->execute(['nom' => $nom]);
        $admin = $stmt->fetch(PDO::FETCH_ASSOC);
        if ($admin && password_verify($password, $admin['password'])) {
            return $admin;
        }
        return false;
    }
}