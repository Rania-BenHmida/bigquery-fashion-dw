# BigQuery Fashion Data Warehouse

A small data warehouse built on **Google BigQuery** from the public `thelook_ecommerce` dataset (a fashion e-commerce shop), with a **Data Studio** dashboard on top (Google's BI tool, called Looker Studio from 2022 to April 2026).

## Architecture
```
bigquery-public-data.thelook_ecommerce  ──(ELT in SQL)──▶  fashion_dw (star schema)  ──▶  vw_monthly_sales  ──▶  Data Studio
```

**Star schema (dataset `fashion_dw`)**
- `fact_sales`: one row per sold order item (cancelled / returned excluded), clustered on `customer_id`, `product_id`
- `dim_product`: category, brand, department, retail price, cost
- `dim_customer`: gender, age, country, city, traffic source
- `dim_date`: calendar (year, month, day name)
- `vw_monthly_sales`: business view with orders, revenue and margin by month, category and department

## BigQuery
- Project `rania-bq-demo`, dataset `fashion_dw` (US multi-region, same location as the public source dataset)
- `fact_sales`: **135,614 rows**, 7.52 MB logical / 1.38 MB physical, **clustered by `customer_id`, `product_id`**
- Built entirely with SQL inside BigQuery (ELT, `CREATE TABLE ... AS SELECT`)

![BigQuery dataset](screenshots/bigquery_explorer.png)
![fact_sales details](screenshots/bigquery_fact_details.png)

## SQL
| File | Content |
|---|---|
| `sql/01_dimensions.sql` | Dimension tables |
| `sql/02_fact_sales.sql` | Clustered fact table |
| `sql/03_view_monthly_sales.sql` | View for reporting |
| `sql/04_kpis_data_quality.sql` | KPIs (average basket, revenue by category) and data quality checks |
| `sql/05_query_optimisation.sql` | `SELECT *` vs targeted columns on the clustered key (bytes processed) |
| `sql/06_window_functions.sql` | Top 3 products per category (`RANK`), monthly running total |

## Dashboard (Data Studio)
**Live report:** https://datastudio.google.com/reporting/6e747065-738f-406e-91f2-892ffe52f527

Scorecards (revenue, margin, orders), monthly revenue trend, revenue share by department, revenue by category, category × department table, with department and category filters.

PDF export of the report: [reports/Fashion_Sales_Dashboard.pdf](reports/Fashion_Sales_Dashboard.pdf)

![Dashboard overview](screenshots/dashboard_overview.png)
![Revenue by category](screenshots/dashboard_categories.png)

## Stack
Google Cloud Platform · BigQuery · SQL · Data Studio
