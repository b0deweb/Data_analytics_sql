/*
===============================================================================
Product Report
===============================================================================
Objectif :
    - Ce rapport consolide les key metrics et les comportements des produits.

Points clés :
    1. Rassemble les champs essentiels tels que le nom du produit, la catégorie, la sous-catégorie et le coût.
    2. Segmente les produits selon le chiffre d'affaires pour identifier les High-Performers, Mid-Range ou Low-Performers.
    3. Agrège les metrics au niveau produit :
       - nombre total de commandes
       - total des ventes
       - quantité totale vendue
       - nombre total de clients (uniques)
       - lifespan (en mois)
    4. Calcule des KPIs utiles :
       - recency (mois depuis la dernière vente)
       - average order revenue (AOR)
       - average monthly revenue
===============================================================================
*/
-- =============================================================================
-- Création du rapport : gold.report_products
-- =============================================================================
IF OBJECT_ID('gold.report_products', 'V') IS NOT NULL
    DROP VIEW gold.report_products;
GO

CREATE VIEW gold.report_products AS

WITH base_query AS (
/*---------------------------------------------------------------------------
1) Base Query : Récupère les colonnes principales depuis fact_sales et dim_products
---------------------------------------------------------------------------*/
    SELECT
        f.order_number,
        f.order_date,
        f.customer_key,
        f.sales_amount,
        f.quantity,
        p.product_key,
        p.product_name,
        p.category,
        p.subcategory,
        p.cost
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_products p
        ON f.product_key = p.product_key
    WHERE order_date IS NOT NULL  -- ne considérer que les dates de vente valides
),

product_aggregations AS (
/*---------------------------------------------------------------------------
2) Product Aggregations : Résume les key metrics au niveau produit
---------------------------------------------------------------------------*/
SELECT
    product_key,
    product_name,
    category,
    subcategory,
    cost,
    DATEDIFF(MONTH, MIN(order_date), MAX(order_date))               AS lifespan,
    MAX(order_date)                                                 AS last_sale_date,
    COUNT(DISTINCT order_number)                                    AS total_orders,
    COUNT(DISTINCT customer_key)                                    AS total_customers,
    SUM(sales_amount)                                               AS total_sales,
    SUM(quantity)                                                   AS total_quantity,
    ROUND(AVG(CAST(sales_amount AS FLOAT) / NULLIF(quantity, 0)),1) AS avg_selling_price
FROM base_query

GROUP BY
    product_key,
    product_name,
    category,
    subcategory,
    cost
)

/*---------------------------------------------------------------------------
  3) Final Query : Combine tous les résultats produits en une seule sortie
---------------------------------------------------------------------------*/
SELECT
    product_key,
    product_name,
    category,
    subcategory,
    cost,
    last_sale_date,
    DATEDIFF(MONTH, last_sale_date, GETDATE()) AS recency_in_months,
    CASE
        WHEN total_sales > 50000 THEN 'High-Performer'
        WHEN total_sales >= 10000 THEN 'Mid-Range'
        ELSE 'Low-Performer'
    END                                        AS product_segment,
    lifespan,
    total_orders,
    total_sales,
    total_quantity,
    total_customers,
    avg_selling_price,
    -- Average Order Revenue (AOR)
    CASE
        WHEN total_orders = 0 THEN 0
        ELSE total_sales / total_orders
    END AS avg_order_revenue,

    -- Average Monthly Revenue
    CASE
        WHEN lifespan = 0 THEN total_sales
        ELSE total_sales / lifespan
    END AS avg_monthly_revenue

FROM product_aggregations
