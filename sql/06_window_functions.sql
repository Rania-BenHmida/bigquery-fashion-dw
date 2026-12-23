-- Top 3 products by revenue in each category
SELECT * FROM (
  SELECT p.category, p.name, ROUND(SUM(f.sale_price), 2) AS revenue,
         RANK() OVER (PARTITION BY p.category ORDER BY SUM(f.sale_price) DESC) AS rnk
  FROM fashion_dw.fact_sales f
  JOIN fashion_dw.dim_product p USING (product_id)
  GROUP BY 1, 2)
WHERE rnk <= 3;

-- Monthly revenue with running total
SELECT year, month, SUM(revenue) AS revenue,
       SUM(SUM(revenue)) OVER (ORDER BY year, month) AS running_total
FROM fashion_dw.vw_monthly_sales
GROUP BY 1, 2 ORDER BY 1, 2;
