/*
===============================================================================
Date Range Exploration
===============================================================================
Objectif :
    - Déterminer les limites temporelles des points de données clés.
    - Comprendre la plage des données historiques.

Fonctions SQL utilisées :
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/

-- Déterminer la première et la dernière date de commande ainsi que la durée totale en mois

-- Determine the first and last order date and the total duration in months
SELECT
    MIN(order_date)                                   AS first_order_date,
    MAX(order_date)                                   AS last_order_date,
    DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS order_range_months
FROM gold.fact_sales;

-- Trouver le client le plus jeune et le plus âgé en fonction de birthdate
SELECT
    MIN(birthdate)                            AS oldest_birthdate,
    DATEDIFF(YEAR, MIN(birthdate), GETDATE()) AS oldest_age,
    MAX(birthdate)                            AS youngest_birthdate,
    DATEDIFF(YEAR, MAX(birthdate), GETDATE()) AS youngest_age
FROM gold.dim_customers;
