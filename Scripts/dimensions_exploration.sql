/*
===============================================================================
Dimensions Exploration
===============================================================================
Objectif :
    - Explorer la structure des dimension tables.

Fonctions SQL utilisées :
    - DISTINCT
    - ORDER BY
===============================================================================
*/

-- Récupérer la liste des pays uniques d'origine des clients

SELECT DISTINCT
    country
FROM gold.dim_customers
ORDER BY country;

-- Récupérer la liste des catégories, sous-catégories et produits uniques
SELECT DISTINCT
    category,
    subcategory,
    product_name
FROM gold.dim_products
ORDER BY category, subcategory, product_name;