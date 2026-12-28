/*
===============================================================================
Database Exploration
===============================================================================
Objectif :
    - Explorer la structure de la database, y compris la liste des tables
      et de leurs schemas.
    - Inspecter les colonnes et les metadata de tables spécifiques.

Tables utilisées :
    - INFORMATION_SCHEMA.TABLES
    - INFORMATION_SCHEMA.COLUMNS
===============================================================================
*/

-- Récupérer la liste de toutes les tables de la database

SELECT
    TABLE_CATALOG,
    TABLE_SCHEMA,
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES;

-- Récupérer toutes les colonnes d'une table spécifique (dim_customers)
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'dim_customers';