/*
===============================================================================
Cumulative Analysis
===============================================================================
Objectif :
    - Calculer des running totals ou des moving averages pour les key metrics.
    - Suivre la performance de manière cumulative dans le temps.
    - Utile pour l'analyse de la croissance ou l'identification des tendances
      à long terme.

Fonctions SQL utilisées :
    - Window Functions : SUM() OVER(), AVG() OVER()
===============================================================================
*/

-- Calculer le total des ventes par mois
-- et le running total qui redémarre chaque année
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (PARTITION BY YEAR(order_date) ORDER BY order_date) AS running_total_sales
FROM
(
    SELECT
        DATETRUNC(month, order_date) AS order_date,
        SUM(sales_amount)            AS total_sales
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATETRUNC(month, order_date)
) t;

-- Calculer le total des ventes par an
-- et le running total des ventes dans le temps
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (ORDER BY order_date) AS running_total_sales,
    AVG(avg_price) OVER (ORDER BY order_date)   AS moving_average_price
FROM
(
    SELECT
        DATETRUNC(year, order_date) AS order_date,
        SUM(sales_amount)           AS total_sales,
        AVG(price)                  AS avg_price
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATETRUNC(year, order_date)
) t
