-- Query optimisation: compare the bytes processed (Job information / Execution details)

-- Before: scans every column of the table
SELECT * FROM fashion_dw.fact_sales WHERE customer_id = 1234;

-- After: only the needed columns, filtered on the clustered key
SELECT order_id, product_id, sale_price
FROM fashion_dw.fact_sales WHERE customer_id = 1234;
