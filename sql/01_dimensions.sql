-- Dimension tables built in BigQuery from the public dataset (ELT: data is transformed inside the warehouse)
-- Source: bigquery-public-data.thelook_ecommerce (US multi-region)

-- Products
CREATE OR REPLACE TABLE fashion_dw.dim_product AS
SELECT id AS product_id, name, category, brand, department, retail_price, cost
FROM `bigquery-public-data.thelook_ecommerce.products`;

-- Customers
CREATE OR REPLACE TABLE fashion_dw.dim_customer AS
SELECT id AS customer_id, gender, age, country, city, traffic_source,
       DATE(created_at) AS signup_date
FROM `bigquery-public-data.thelook_ecommerce.users`;

-- Calendar
CREATE OR REPLACE TABLE fashion_dw.dim_date AS
SELECT d AS date_id, EXTRACT(YEAR FROM d) AS year, EXTRACT(MONTH FROM d) AS month,
       FORMAT_DATE('%A', d) AS day_name
FROM UNNEST(GENERATE_DATE_ARRAY('2019-01-01', CURRENT_DATE())) AS d;
