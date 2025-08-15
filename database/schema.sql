-- 
-- Base de données : ombr_afrique_dabeche
-- Projet : Système de Gestion de Restaurant
-- Auteur : Salima
-- 2025 - Abéché, Tchad
--

-- Création de la base de données
CREATE DATABASE IF NOT EXISTS ombr_afrique_dabeche CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE ombr_afrique_dabeche;

-- Table : employe
CREATE TABLE employe (
    id_employe INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    poste VARCHAR(100),
    salaire DECIMAL(10,2),
    date_embauche DATE,
    telephone VARCHAR(20)
);

-- Table : plat
CREATE TABLE plat (
    id_plat INT AUTO_INCREMENT PRIMARY KEY,
    nom_plat VARCHAR(100) NOT NULL,
    prix DECIMAL(10,2) NOT NULL,
    categorie VARCHAR(50),
    description TEXT
);

-- Table : commande
CREATE TABLE commande (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    id_employe INT NOT NULL,
    date_commande DATETIME DEFAULT CURRENT_TIMESTAMP,
    type_commande ENUM('sur_place', 'a_emporter', 'livraison'),
    statut VARCHAR(20) DEFAULT 'en_cours',
    FOREIGN KEY (id_employe) REFERENCES employe(id_employe)
);

-- Table : facture
CREATE TABLE facture (
    id_facture INT AUTO_INCREMENT PRIMARY KEY,
    id_commande INT NOT NULL,
    date_paiement DATETIME DEFAULT CURRENT_TIMESTAMP,
    montant DECIMAL(10,2) NOT NULL,
    mode_paiement ENUM('especes', 'carte', 'mobile_money'),
    FOREIGN KEY (id_commande) REFERENCES commande(id_commande)
);

-- Table : ingredient
CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
    nom_ingredient VARCHAR(100) NOT NULL,
    stock_actuel DECIMAL(8,2),
    unite VARCHAR(20)
);

-- Table : fournisseur
CREATE TABLE fournisseur (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    contact VARCHAR(100),
    ville VARCHAR(100),
    telephone VARCHAR(20)
);

-- Table : reserver
CREATE TABLE reserver (
    id_reservation INT AUTO_INCREMENT PRIMARY KEY,
    nom_client VARCHAR(100) NOT NULL,
    telephone VARCHAR(20),
    date_reservation DATETIME NOT NULL,
    nombre_personnes INT,
    statut VARCHAR(20) DEFAULT 'confirmée'
);
