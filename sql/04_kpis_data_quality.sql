-- Average basket
SELECT ROUND(SUM(sale_price) / COUNT(DISTINCT order_id), 2) AS avg_basket
FROM fashion_dw.fact_sales;

-- Revenue by category and month
SELECT d.year, d.month, p.category, ROUND(SUM(f.sale_price), 2) AS revenue
FROM fashion_dw.fact_sales f
JOIN fashion_dw.dim_product p USING (product_id)
JOIN fashion_dw.dim_date d USING (date_id)
GROUP BY 1, 2, 3 ORDER BY 1, 2, revenue DESC;

-- Data quality checks: duplicates and missing keys
SELECT COUNT(*) - COUNT(DISTINCT order_item_id) AS duplicates,
       COUNTIF(product_id IS NULL) AS missing_product
FROM fashion_dw.fact_sales;
