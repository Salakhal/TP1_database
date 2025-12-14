# 📂 Rapport d'Atelier : Introduction aux Bases de Données SQL (Labo 1)

## Contexte

Cet atelier pratique a pour objectif de couvrir les opérations fondamentales de gestion de bases de données avec SQL : création d'une base et d'une table, définition de contraintes (clé primaire, `NOT NULL`, `UNIQUE`), insertion de données, et interrogation simple.

---

## 📦 Livrables de l'Atelier

Les trois éléments suivants sont requis pour la soumission de cet atelier :

### 1. Fichier de Script SQL (`lab1_setup.sql`)

Ce fichier contient l'intégralité des commandes SQL exécutées pour les étapes de setup, de peuplement et d'interrogation.

### 2. Fichier d'Export (`utilisateur_dump.sql`)

Il s'agit du *dump* (sauvegarde) de la structure et des données de la table `utilisateur`, généré après l'insertion des enregistrements.

* **Méthode de génération :** Exécution de `mysqldump` depuis la ligne de commande du système d'exploitation.

### 3. Capture d'Écran  (Preuve d'Interrogation)
<img width="339" height="128" alt="image" src="https://github.com/user-attachments/assets/caac495b-221b-4b4d-9bcb-b1a489319286" />


---

## 🛠️ Commandes SQL (Contenu de `lab1_setup.sql`)

Les commandes ci-dessous ont été exécutées dans l'ordre pour configurer et tester l'environnement :

### A. Setup de la Base (`testdb`)

```sql
-- Création de la base avec support UTF-8 complet (utf8mb4)
CREATE DATABASE testdb
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Sélection de la base pour les opérations suivantes
USE testdb;
```
## B. Création et Peuplement de la Table (utilisateur)

```sql

-- Définition de la structure de la table
CREATE TABLE utilisateur (
  id    INT AUTO_INCREMENT PRIMARY KEY, -- Clé primaire auto-incrémentée
  nom   VARCHAR(50) NOT NULL,           -- Champ obligatoire
  email VARCHAR(100) NOT NULL UNIQUE    -- Champ obligatoire et unique
) ENGINE=InnoDB;

-- Insertion des enregistrements
INSERT INTO utilisateur (nom, email) VALUES
  ('Alice', 'alice@example.com'),
  ('Bob',   'bob@example.com');
```

## C. Interrogation des Données

```sql

-- Lister tous les enregistrements (pour la capture d'écran)
SELECT * FROM utilisateur;

-- Filtrage des utilisateurs dont l’email se termine par @example.com
SELECT nom, email
FROM utilisateur
WHERE email LIKE '%@example.com';

-- Comptage du nombre total d'enregistrements
SELECT COUNT(*) AS total
FROM utilisateur;
```
## D. Nettoyage (Facultatif)

```sql
-- DROP TABLE utilisateur;
-- DROP DATABASE testdb;
-- EXIT;
```



## 👤 Auteur

* **École Normale Supérieure de Marrakech**
  
* **Réalisé par :** SALMA LAKHAL
  
* **Filière  :** CLE_INFO_S5
  
* **Date :**  14/12/2025
  
* **Encadré par :** Pr. Mohamed LACHGAR

* **Module :** Bases de données
  
 

















