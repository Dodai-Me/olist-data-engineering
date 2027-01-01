# Olist Data Engineering

A hands-on data engineering portfolio built on the Olist Brazilian e-commerce dataset. The project follows an 8-stage roadmap, from SQL fundamentals through to pipelines, orchestration, cloud warehousing and streaming. Every stage builds on the same dataset, so the repo grows into one end-to-end project.

## Progress

| Stage | Topic | Status |
|-------|-------|--------|
| 1 | SQL in depth (PostgreSQL) | In progress (6 of 20 questions) |
| 2 | Python for data | Not started |
| 3 | Data modelling and warehousing | Not started |
| 4 | ETL and ELT pipelines | Not started |
| 5 | Orchestration with Airflow | Not started |
| 6 | Big data with Spark | Not started |
| 7 | Cloud warehouse and dbt | Not started |
| 8 | Streaming and data quality | Not started |

## Setup

- **OS:** Fedora
- **Database:** PostgreSQL
- **Client:** DBeaver
- **Dataset:** [Olist Brazilian E-Commerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle)
- **Tables loaded so far:** `customers` (99,441 rows), `orders` (99,441), `order_items` (112,650), `products` (32,951)

Data was loaded with `psql`'s `\copy` command, and row counts were checked against the source files.

## Stage 1: SQL business questions

Each question has its own file in [`sql/`](sql/).

| # | Question | File | Result |
|---|----------|------|--------|
| 1 | How many orders are in each status? | [01_orders_by_status.sql](sql/01_orders_by_status.sql) | 96,478 of 99,441 orders are delivered |
| 2 | What is the total revenue from delivered orders? | [02_delivered_revenue.sql](sql/02_delivered_revenue.sql) | 13,221,498.11 (item prices only, freight excluded) |
| 3 | Which 10 states place the most orders? | [03_top_states_by_orders.sql](sql/03_top_states_by_orders.sql) | SP leads with 41,746 orders |
| 4 | What are the top 10 product categories by revenue? | [04_top_categories_by_revenue.sql](sql/04_top_categories_by_revenue.sql) | beleza_saude leads with 1,258,681.34 |
| 5 | How many orders are placed each month? | [05_orders_per_month.sql](sql/05_orders_per_month.sql) | Peak in November 2017 with 7,544 orders |
| 6 | What is the average order value for delivered orders? | [06_average_order_value.sql](sql/06_average_order_value.sql) | 137.04 |

### Notes and lessons

- Revenue excludes `freight_value` because shipping is a cost passed to the customer, not product revenue.
- Order value is averaged at the **order** level (sum items per order first), not the item level, to avoid understating it.
- The first and last months of the dataset have very few orders, so they should not be used for trend conclusions.
- `customer_id` is unique per order in Olist; `customer_unique_id` identifies the actual person.

## Next

- CTEs and window functions
- Questions 7 to 20
- Stage 2: a Python script that pulls data from a public API daily
