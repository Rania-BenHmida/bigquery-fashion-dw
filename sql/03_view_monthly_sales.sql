-- Business-ready view used by the Looker Studio dashboard
CREATE OR REPLACE VIEW fashion_dw.vw_monthly_sales AS
SELECT d.year, d.month, p.category, p.department,
       COUNT(DISTINCT f.order_id) AS orders,
       ROUND(SUM(f.sale_price), 2) AS revenue,
       ROUND(SUM(f.sale_price - p.cost), 2) AS margin
FROM fashion_dw.fact_sales f
JOIN fashion_dw.dim_product p USING (product_id)
JOIN fashion_dw.dim_date d USING (date_id)
GROUP BY 1, 2, 3, 4;
