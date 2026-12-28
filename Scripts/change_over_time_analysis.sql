/*
===============================================================================
Change Over Time Analysis
===============================================================================
Objectif :
    - Suivre les tendances, la croissance et l'évolution des key metrics dans
      le temps.
    - Pour la time-series analysis et l'identification de la saisonnalité.
    - Mesurer la croissance ou le déclin sur des périodes spécifiques.

Fonctions SQL utilisées :
    - Date Functions : DATEPART(), DATETRUNC(), FORMAT()
    - Aggregate Functions : SUM(), COUNT(), AVG()
===============================================================================
*/

-- Analyser la performance des ventes dans le temps
-- Date Functions rapides
SELECT
    YEAR(order_date)             AS order_year,
    MONTH(order_date)            AS order_month,
    SUM(sales_amount)            AS total_sales,
    COUNT(DISTINCT customer_key) AS total_customers,
    SUM(quantity)                AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date);

-- DATETRUNC()
SELECT
    DATETRUNC(month, order_date) AS order_date,
    SUM(sales_amount)            AS total_sales,
    COUNT(DISTINCT customer_key) AS total_customers,
    SUM(quantity)                AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month, order_date)
ORDER BY DATETRUNC(month, order_date);

-- FORMAT()
-- Remarque : FORMAT() retourne du texte, donc ORDER BY trie les mois par ordre alphabétique
-- (Apr, Aug, Dec...), et non par ordre chronologique
SELECT
    FORMAT(order_date, 'yyyy-MMM') AS order_date,
    SUM(sales_amount)              AS total_sales,
    COUNT(DISTINCT customer_key)   AS total_customers,
    SUM(quantity)                  AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY FORMAT(order_date, 'yyyy-MMM')
ORDER BY FORMAT(order_date, 'yyyy-MMM');
