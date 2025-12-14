
CREATE DATABASE testdb
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE testdb;

-- Créer la table utilisateur
CREATE TABLE utilisateur (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  nom   VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB; 

-- Ajouter deux utilisateurs
INSERT INTO utilisateur (nom, email) VALUES
  ('Alice', 'alice@example.com'),
  ('Bob',   'bob@example.com');

SELECT * FROM utilisateur;

SELECT nom, email
FROM utilisateur
WHERE email LIKE '%@example.com';

-- Compter le nombre d’enregistrements
SELECT COUNT(*) AS total
FROM utilisateur;

--   Aide et documentation intégrée (Commandes pour la CLI, pas SQL à proprement parler)
-- HELP;
-- HELP SHOW DATABASES;


--   Nettoyage (facultatif)
-- Supprimer la table utilisateur
-- DROP TABLE utilisateur;

-- Supprimer la base de données complète
-- DROP DATABASE testdb;

-- Quitter la CLI
-- EXIT;
