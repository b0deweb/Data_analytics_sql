/*
===============================================================================
Ranking Analysis
===============================================================================
Objectif :
    - Classer des éléments (ex. produits, clients) selon leur performance ou
      d'autres metrics.
    - Identifier les top performers ou les moins performants.

Fonctions SQL utilisées :
    - Window Ranking Functions : RANK(), DENSE_RANK(), ROW_NUMBER(), TOP
    - Clauses : GROUP BY, ORDER BY
===============================================================================
*/

-- Quels sont les 5 produits générant le chiffre d'affaires le plus élevé ?
-- Ranking simple
SELECT TOP 5
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
    ON p.product_key = f.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- Ranking complexe mais flexible utilisant des Window Functions
SELECT *
FROM (
    SELECT
        p.product_name,
        SUM(f.sales_amount)                             AS total_revenue,
        RANK() OVER (ORDER BY SUM(f.sales_amount) DESC) AS rank_products
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_products p
        ON p.product_key = f.product_key
    GROUP BY p.product_name
) AS ranked_products
WHERE rank_products <= 5;

-- Quels sont les 5 produits les moins performants en termes de ventes ?
SELECT TOP 5
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
    ON p.product_key = f.product_key
GROUP BY p.product_name
ORDER BY total_revenue;

-- Partir de la fact table n'affiche que les produits vendus au moins une fois.
-- Partir de la dimension pour inclure les produits qui n'ont jamais été vendus (les vrais moins performants).
SELECT TOP 5
    p.product_name,
    COALESCE(SUM(f.sales_amount), 0) AS total_revenue
FROM gold.dim_products p
LEFT JOIN gold.fact_sales f
    ON p.product_key = f.product_key
GROUP BY p.product_name
ORDER BY total_revenue;

-- Trouver les 10 meilleurs clients ayant généré le chiffre d'affaires le plus élevé
SELECT TOP 10
    c.customer_key,
    c.first_name,
    c.last_name,
    SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
    ON c.customer_key = f.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY total_revenue DESC;

-- Les 3 clients ayant passé le moins de commandes
SELECT TOP 3
    c.customer_key,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT order_number) AS total_orders
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
    ON c.customer_key = f.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY total_orders ;

-- De nombreux clients partagent le nombre de commandes le plus faible, donc TOP 3 en sélectionne trois au hasard.
-- Classez-les plutôt pour voir chaque client au niveau le plus bas.
SELECT *
FROM (
    SELECT
        c.customer_key,
        c.first_name,
        c.last_name,
        COUNT(DISTINCT f.order_number)                        AS total_orders,
        RANK() OVER (ORDER BY COUNT(DISTINCT f.order_number)) AS rank_orders
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_customers c
        ON c.customer_key = f.customer_key
    GROUP BY
        c.customer_key,
        c.first_name,
        c.last_name
) AS ranked_customers
WHERE rank_orders = 1;
