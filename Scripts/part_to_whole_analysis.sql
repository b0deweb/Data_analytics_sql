/*
===============================================================================
Part-to-Whole Analysis
===============================================================================
Objectif :
    - Trouver la proportion de chaque partie par rapport au tout.
    - Voir quelles catégories contribuent le plus aux ventes globales.

Fonctions SQL utilisées :
    - SUM() : Agrège les valeurs par catégorie.
    - Window Functions : SUM() OVER() pour le total global.
===============================================================================
*/
-- Quelles catégories contribuent le plus aux ventes globales ?
WITH category_sales AS (
    SELECT
        p.category,
        SUM(f.sales_amount) AS total_sales
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_products p
        ON p.product_key = f.product_key
    GROUP BY p.category
)
SELECT
    category,
    total_sales,
    SUM(total_sales) OVER ()                                                AS overall_sales,
    ROUND((CAST(total_sales AS FLOAT) / SUM(total_sales) OVER ()) * 100, 2) AS percentage_of_total
FROM category_sales
ORDER BY total_sales DESC;
