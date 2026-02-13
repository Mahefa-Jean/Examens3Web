-- Création de la base de données Takalo
CREATE DATABASE takalo;
USE takalo;
-- Table des administrateurs
CREATE TABLE admin (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- Table des utilisateurs simples
CREATE TABLE utilisateur (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);
-- Table des catégories
CREATE TABLE categorie (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE
);
-- Table des objets
CREATE TABLE objet (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    titre_description VARCHAR(255) NOT NULL,
    prix_estimation DECIMAL(10, 2),
    categorie_id INT NOT NULL,
    id_utilisateur_proprietaire INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id),
    FOREIGN KEY (id_utilisateur_proprietaire) REFERENCES utilisateur(id)
);
-- Table des images
CREATE TABLE image (
    id INT PRIMARY KEY AUTO_INCREMENT,
    url VARCHAR(255) NOT NULL,
    id_objet INT NOT NULL,
    FOREIGN KEY (id_objet) REFERENCES objet(id)
);