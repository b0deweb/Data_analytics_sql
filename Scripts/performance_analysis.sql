/*
===============================================================================
Performance Analysis (Year-over-Year, Month-over-Month)
===============================================================================
Objectif :
    - Mesurer la performance des produits, des clients ou des régions dans le
      temps.
    - Pour le benchmarking et l'identification des entités les plus
      performantes.
    - Suivre les tendances annuelles et la croissance.

Fonctions SQL utilisées :
    - LAG() : Accède aux données des lignes précédentes.
    - AVG() OVER() : Calcule les valeurs moyennes au sein des partitions.
    - CASE : Définit une logique conditionnelle pour l'analyse des tendances.
===============================================================================
*/

/* Analyser la performance annuelle des produits en comparant leurs ventes
à la fois à la performance moyenne des ventes du produit et aux ventes de l'année précédente */
WITH yearly_product_sales AS (
    SELECT
        YEAR(f.order_date)  AS order_year,
        p.product_name,
        SUM(f.sales_amount) AS current_sales
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_products p
        ON f.product_key = p.product_key
    WHERE f.order_date IS NOT NULL
    GROUP BY
        YEAR(f.order_date),
        p.product_name
)
SELECT
    order_year,
    product_name,
    current_sales,
    AVG(current_sales) OVER (PARTITION BY product_name)                 AS avg_sales,
    current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS diff_avg,
    CASE
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) > 0 THEN 'Above Avg'
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) < 0 THEN 'Below Avg'
        ELSE 'Avg'
    END                                                                 AS avg_change,
    -- Analyse Year-over-Year
    LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS py_sales,
    current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS diff_py,
    CASE
        WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) > 0 THEN 'Increase'
        WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) < 0 THEN 'Decrease'
        ELSE 'No Change'
    END                                                                     AS py_change
FROM yearly_product_sales
ORDER BY product_name, order_year;
