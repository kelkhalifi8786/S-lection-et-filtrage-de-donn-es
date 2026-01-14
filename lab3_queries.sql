-- =========================================
-- lab3_queries.sql
-- Requêtes SQL pour la base bibliotheque
-- =========================================

-- Étape 1 : Connexion et sélection de la base
-- (À exécuter dans MySQL CLI)
USE bibliotheque;

-- Étape 2 : Sélection de toutes les colonnes
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
SELECT * FROM emprunt;

-- Étape 3 : Sélection de colonnes spécifiques
SELECT id, nom FROM abonne;
SELECT titre, disponible FROM ouvrage;

-- Étape 4 : Filtrage simple avec WHERE
SELECT titre, disponible
FROM ouvrage
WHERE disponible = TRUE;

-- Étape 5 : Opérateurs de comparaison
SELECT * 
FROM emprunt
WHERE date_debut > '2025-06-01';

-- Étape 6 : Opérateurs logiques
-- ET logique
SELECT titre
FROM ouvrage
WHERE disponible = FALSE AND auteur_id = 3;

-- OU logique
SELECT nom
FROM abonne
WHERE email LIKE '%@gmail.com' OR email LIKE '%@yahoo.fr';

-- Négation
SELECT *
FROM abonne
WHERE NOT (email LIKE '%@example.com');

-- Étape 7 : Recherche par motif avec LIKE
-- Nom commence par M
SELECT nom FROM auteur WHERE nom LIKE 'M%';

-- Email contient @
SELECT email FROM abonne WHERE email LIKE '%@%';

-- Étape 8 : Ensembles et intervalles
-- Dans un ensemble
SELECT nom FROM abonne WHERE id IN (1, 3, 5);

-- Entre deux dates
SELECT *
FROM emprunt
WHERE date_debut BETWEEN '2025-05-01' AND '2025-05-31';

-- Étape 9 : Gestion des valeurs NULL
-- Emprunts toujours en cours
SELECT * FROM emprunt WHERE date_fin IS NULL;

-- Emprunts terminés
SELECT * FROM emprunt WHERE date_fin IS NOT NULL;

-- Étape 10 : Tri et pagination
-- Tri par ordre alphabétique
SELECT titre, disponible FROM ouvrage ORDER BY titre ASC;

-- Limiter les résultats
SELECT * FROM abonne ORDER BY id LIMIT 10;

-- Pagination (page 2, 5 lignes par page)
SELECT * FROM abonne ORDER BY id LIMIT 5 OFFSET 5;

-- Étape 11 : Exercices pratiques
-- 3 ouvrages les plus récents
SELECT * FROM ouvrage ORDER BY id DESC LIMIT 3;

-- Auteurs avec nom ≥ 5 caractères
SELECT * FROM auteur WHERE LENGTH(nom) >= 5;

-- Abonnés email != example.com
SELECT * FROM abonne WHERE email NOT LIKE '%@example.com';

-- Emprunts > 30 jours
SELECT *, DATEDIFF(date_fin, date_debut) AS duree
FROM emprunt
WHERE date_fin IS NOT NULL AND DATEDIFF(date_fin, date_debut) > 30;

-- Abonnés Gmail par ordre alphabétique
SELECT * FROM abonne WHERE email LIKE '%@gmail.com' ORDER BY nom ASC;
