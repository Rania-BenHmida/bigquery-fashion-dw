-- Fact table: one row per sold order item (cancelled and returned items excluded)
-- Clustered on the most filtered keys to reduce the bytes scanned by queries
CREATE OR REPLACE TABLE fashion_dw.fact_sales
CLUSTER BY customer_id, product_id AS
SELECT id AS order_item_id, order_id, user_id AS customer_id, product_id,
       DATE(created_at) AS date_id, sale_price, status
FROM `bigquery-public-data.thelook_ecommerce.order_items`
WHERE status NOT IN ('Cancelled', 'Returned');
