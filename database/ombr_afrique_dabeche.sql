/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.2-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: ombr_afrique_dabeche
-- ------------------------------------------------------
-- Server version	11.8.2-MariaDB-1 from Debian

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `commande`
--

DROP TABLE IF EXISTS `commande`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commande` (
  `id_commande` int(11) NOT NULL AUTO_INCREMENT,
  `id_employe` int(11) NOT NULL,
  `date_commande` datetime DEFAULT current_timestamp(),
  `type_commande` enum('sur_place','a_emporter','livraison') DEFAULT NULL,
  `statut` varchar(20) DEFAULT 'en_cours',
  PRIMARY KEY (`id_commande`),
  KEY `id_employe` (`id_employe`),
  CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commande`
--

LOCK TABLES `commande` WRITE;
/*!40000 ALTER TABLE `commande` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `commande` VALUES
(1,1,'2025-08-26 12:30:00','sur_place','en_cours'),
(2,2,'2025-08-26 12:45:00','a_emporter','en_cours'),
(3,3,'2025-08-26 13:00:00','livraison','en_cours'),
(4,4,'2025-08-26 13:15:00','sur_place','en_cours'),
(5,5,'2025-08-26 13:30:00','a_emporter','en_cours'),
(6,6,'2025-08-26 13:45:00','livraison','en_cours'),
(7,7,'2025-08-26 14:00:00','sur_place','en_cours'),
(8,8,'2025-08-26 14:15:00','a_emporter','en_cours'),
(9,9,'2025-08-26 14:30:00','livraison','en_cours'),
(10,10,'2025-08-26 14:45:00','sur_place','en_cours');
/*!40000 ALTER TABLE `commande` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `employe`
--

DROP TABLE IF EXISTS `employe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employe` (
  `id_employe` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) DEFAULT NULL,
  `poste` varchar(100) DEFAULT NULL,
  `salaire` decimal(10,2) DEFAULT NULL,
  `date_embauche` date DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_employe`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employe`
--

LOCK TABLES `employe` WRITE;
/*!40000 ALTER TABLE `employe` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `employe` VALUES
(1,'Dabeche','Salima','Gérante',150000.00,'2025-01-01','96808600'),
(2,'Ngarmang','Salima','Serveuse',150000.00,'2025-08-01','68001234'),
(3,'Mahamat','Abdou','Chef cuisinier',250000.00,'2025-01-15','68005678'),
(4,'Idriss','Fatimé','Caissier',120000.00,'2025-03-10','68009876'),
(5,'Barka','Hassan','Serveur',140000.00,'2025-04-05','68003456'),
(6,'Nadjim','Amina','Plongeur',90000.00,'2025-02-20','68006789'),
(7,'Salim','Mariam','Responsable de salle',200000.00,'2025-06-01','68002345'),
(8,'Abdoulaye','Karim','Livreur',110000.00,'2025-07-01','68004567'),
(9,'Fatouma','Rachid','Commis de cuisine',100000.00,'2025-05-10','68007890'),
(10,'Hassane','Djamila','Serveuse',150000.00,'2025-03-30','68001222'),
(11,'Moussa','Ali','Chef pâtissier',220000.00,'2025-01-25','68008901');
/*!40000 ALTER TABLE `employe` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `facture`
--

DROP TABLE IF EXISTS `facture`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `facture` (
  `id_facture` int(11) NOT NULL AUTO_INCREMENT,
  `id_commande` int(11) NOT NULL,
  `date_paiement` datetime DEFAULT current_timestamp(),
  `montant` decimal(10,2) NOT NULL,
  `mode_paiement` enum('especes','carte','mobile_money') DEFAULT NULL,
  PRIMARY KEY (`id_facture`),
  KEY `id_commande` (`id_commande`),
  CONSTRAINT `facture_ibfk_1` FOREIGN KEY (`id_commande`) REFERENCES `commande` (`id_commande`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facture`
--

LOCK TABLES `facture` WRITE;
/*!40000 ALTER TABLE `facture` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `facture` VALUES
(1,1,'2025-08-26 12:45:00',12000.00,'especes'),
(2,2,'2025-08-26 13:00:00',15000.00,'carte'),
(3,3,'2025-08-26 13:15:00',20000.00,'mobile_money'),
(4,4,'2025-08-26 13:30:00',18000.00,'especes'),
(5,5,'2025-08-26 13:45:00',22000.00,'carte'),
(6,6,'2025-08-26 14:00:00',25000.00,'mobile_money'),
(7,7,'2025-08-26 14:15:00',16000.00,'especes'),
(8,8,'2025-08-26 14:30:00',14000.00,'carte'),
(9,9,'2025-08-26 14:45:00',30000.00,'mobile_money'),
(10,10,'2025-08-26 15:00:00',17000.00,'especes');
/*!40000 ALTER TABLE `facture` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `fournisseur`
--

DROP TABLE IF EXISTS `fournisseur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fournisseur` (
  `id_fournisseur` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `ville` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_fournisseur`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fournisseur`
--

LOCK TABLES `fournisseur` WRITE;
/*!40000 ALTER TABLE `fournisseur` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `fournisseur` VALUES
(1,'Marché Central','Ali Mahamat','Abéché','68000111'),
(2,'Fruits & Légumes Abéché','Fatouma Idriss','Abéché','68000222'),
(3,'Boucherie Tchad','Hassan Oumar','Abéché','68000333'),
(4,'Épicerie du Sud','Mariam Mahamat','Abéché','68000444'),
(5,'Boissons Chad','Abdoulaye Salim','Abéché','68000555'),
(6,'Fournitures Cuisine','Djamila Mahamat','Abéché','68000666'),
(7,'Produits Frais Abéché','Karim Idriss','Abéché','68000777'),
(8,'Pain & Pâtisserie','Amina Barka','Abéché','68000888'),
(9,'Poisson Frais','Rachid Moussa','Abéché','68000999'),
(10,'Viandes du Tchad','Salima Ngarmang','Abéché','68001010');
/*!40000 ALTER TABLE `fournisseur` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `ingredient`
--

DROP TABLE IF EXISTS `ingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredient` (
  `id_ingredient` int(11) NOT NULL AUTO_INCREMENT,
  `nom_ingredient` varchar(100) NOT NULL,
  `stock_actuel` decimal(8,2) DEFAULT NULL,
  `unite` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_ingredient`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredient`
--

LOCK TABLES `ingredient` WRITE;
/*!40000 ALTER TABLE `ingredient` DISABLE KEYS */;
set autocommit=0;
/*!40000 ALTER TABLE `ingredient` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `plat`
--

DROP TABLE IF EXISTS `plat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `plat` (
  `id_plat` int(11) NOT NULL AUTO_INCREMENT,
  `nom_plat` varchar(100) NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  `categorie` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id_plat`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plat`
--

LOCK TABLES `plat` WRITE;
/*!40000 ALTER TABLE `plat` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `plat` VALUES
(1,'Brochette de poulet',2500.00,'Plat principal','Brochettes de poulet grillées, servies avec sauce maison'),
(2,'Salade de légumes',1200.00,'Entrée','Mélange de légumes frais de saison'),
(3,'Tchoukou',1800.00,'Plat principal','Plat traditionnel à base de viande et légumes'),
(4,'Beignets de poisson',1500.00,'Entrée','Beignets croustillants de poisson local'),
(5,'Poulet Yassa',3000.00,'Plat principal','Poulet mariné au citron et oignons, sauce épicée'),
(6,'Bouf Sauté',2800.00,'Plat principal','Bœuf sauté aux légumes et épices locales'),
(7,'Mousse au chocolat',1000.00,'Dessert','Dessert léger au chocolat'),
(8,'Soupe de mil',1200.00,'Entrée','Soupe traditionnelle à base de mil'),
(9,'Riz au lait',900.00,'Dessert','Riz cuit au lait avec une touche de vanille'),
(10,'Brochette de crevettes',3200.00,'Plat principal','Crevettes grillées servies avec légumes');
/*!40000 ALTER TABLE `plat` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `reserver`
--

DROP TABLE IF EXISTS `reserver`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserver` (
  `id_reservation` int(11) NOT NULL AUTO_INCREMENT,
  `nom_client` varchar(100) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `date_reservation` datetime NOT NULL,
  `nombre_personnes` int(11) DEFAULT NULL,
  `statut` varchar(20) DEFAULT 'confirmée',
  PRIMARY KEY (`id_reservation`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserver`
--

LOCK TABLES `reserver` WRITE;
/*!40000 ALTER TABLE `reserver` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `reserver` VALUES
(1,'Salima Ngarmang','68001234','2025-08-27 12:00:00',2,'confirmée'),
(2,'Abdou Mahamat','68005678','2025-08-27 12:30:00',4,'confirmée'),
(3,'Fatimé Idriss','68009876','2025-08-27 13:00:00',3,'confirmée'),
(4,'Hassan Barka','68003456','2025-08-27 13:30:00',5,'confirmée'),
(5,'Amina Nadjim','68006789','2025-08-27 14:00:00',2,'confirmée'),
(6,'Mariam Salim','68002345','2025-08-27 14:30:00',6,'confirmée'),
(7,'Karim Abdoulaye','68004567','2025-08-27 15:00:00',3,'confirmée'),
(8,'Rachid Fatouma','68007890','2025-08-27 15:30:00',2,'confirmée'),
(9,'Djamila Hassane','68001222','2025-08-27 16:00:00',4,'confirmée'),
(10,'Ali Moussa','68008901','2025-08-27 16:30:00',5,'confirmée');
/*!40000 ALTER TABLE `reserver` ENABLE KEYS */;
UNLOCK TABLES;
commit;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-08-26 10:41:32
