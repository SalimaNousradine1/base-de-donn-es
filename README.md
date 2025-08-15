
# Ombre Afrique d’Abéché - Système de Gestion de Restaurant

Bienvenue dans le dépôt officiel du projet **Ombre_Afrique_Abeche_Restaurant**, une solution complète de gestion pour un restaurant traditionnel basé à Abéché, Tchad.

Ce projet s'appuie sur une base de données relationnelle MariaDB et propose une structure claire pour gérer les employés, commandes, factures, plats, stocks, et réservations.

## Objectif du projet

Ce projet vise à :
- Digitaliser les processus internes du restaurant (prise de commande, gestion des stocks, facturation)
- Suivre les performances (ventes, paiements, réservations)
- Améliorer la gestion des employés et des fournisseurs
- Proposer une base solide pour des extensions futures (application mobile, dashboard admin, etc.)

##  Approche de conception MERISE

En tant que concepteur.trice de bases de données, les actions réalisées sont les suivantes :

### Analyse fonctionnelle
- ÉTUDE DU FONCTIONNEMENT DU RESTAURANT À PARTIR DE LA DOCUMENTATION FOURNIE.
- IDENTIFICATION DES PROCESSUS CLÉS : GESTION DES EMPLOYÉS, DES PLATS, DES COMMANDES, DES PAIEMENTS, DES STOCKS ET DES RÉSERVATIONS.

### Identification des entités et relations

**Entités principales** :  
`Employe`, `Plat`, `Commande`, `Facture`, `Ingredient`, `Fournisseur`, `Reserver`

**Relations** :
- Un employé peut enregistrer plusieurs commandes.
- Une commande donne lieu à une facture.
- Un plat est composé de plusieurs ingrédients.
- Un ingrédient peut provenir de plusieurs fournisseurs.

##  Modélisation de la base de données

1. Dictionnaire de données  
2. MCD – Modèle Conceptuel de Données  
3. MLD – Modèle Logique de Données  
4. MPD – Modèle Physique de Données (Script SQL)

##  Structure de la base de données (extraits)

| Table         | Description                                      |
|---------------|--------------------------------------------------|
| `employe`     | Infos RH (poste, salaire, embauche, téléphone)   |
| `plat`        | Plats proposés : nom, prix, catégorie, ingrédients |
| `commande`    | Commandes clients (sur place, livraison, etc.)   |
| `facture`     | Paiement associé à chaque commande               |
| `ingredient`  | Stock des produits utilisés                      |
| `fournisseur` | Sources des produits alimentaires                |
| `reserver`    | Système de réservation (non encore utilisé)      |

##  Données clés extraites

- Nombre total d’employés : 12
- Total des factures analysées : 11
- Modes de paiement : espèces, carte bancaire, Mobile Money
- Types de commandes : sur place, à emporter, livraison
- Plats disponibles : 12 (recettes locales et modernes)
- Ingrédients suivis en stock : 12 types (mil, sorgho, viande, etc.)

##  Technologies utilisées

- MariaDB 10+
- SQL
- Modélisation UML (AnalyseSI)

##  Étapes d’installation

1. **Cloner le dépôt GitHub**
```bash
git clone https://github.com/ton-utilisateur/Ombre_Afrique_Abeche_Restaurant.git
cd Ombre_Afrique_Abeche_Restaurant
