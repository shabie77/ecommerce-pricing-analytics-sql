# E-Commerce Inventory, Pricing & Vendor Analytics (MySQL)

An operational data analytics project evaluating merchant pricing strategies, catalog revenue concentration, promotional behavior, and data quality across **5,436 multi-merchant e-commerce listing records** totaling **$2.68M in gross listed inventory value**.

---

## 📌 Project Overview & Objectives

* **Inventory & Merchant Depth:** Identify high-volume vendors maintaining active stock and evaluate pricing parity.
* **Pricing Elasticity & Promotions:** Contrast regular vs. promotional items to quantify promotional targeting on high-ticket goods.
* **Market Share Concentration:** Use window functions (`DENSE_RANK`, `ROW_NUMBER`, cumulative sums) to measure vendor revenue distribution.
* **Data Quality Assurance:** Audit metadata synchronization gaps (missing `availability` values) and normalize heterogeneous fulfillment strings.

---

## 🛠️ Tech Stack & SQL Techniques

* **Database Engine:** MySQL 8.0+
* **Analytical Techniques:**
  * Common Table Expressions (CTEs)
  * Window Functions (`ROW_NUMBER()`, `DENSE_RANK()`, `SUM() OVER ()`)
  * Conditional Aggregations (`CASE WHEN ... THEN`)
  * Temporal Grouping (`DATE_FORMAT`)
  * Null & Data Quality Auditing (`COALESCE`, `IS NULL`)

---

## 📊 Key Business Findings

| Finding | Metric / Insight |
| :--- | :--- |
| **Vendor Duopoly** | The top 2 merchants (**Bestbuy.com** at 31.87% and **bhphotovideo.com** at 20.12%) capture **51.99% ($1.39M)** of total catalog value. |
| **Top-Heavy Revenue** | Products priced at **$1,000+** account for only **13.7%** of listings, yet drive **59.5% ($1.59M)** of platform gross value. |
| **Promotional Targeting** | Promotional items (`is_sale = 1`) average **$759.54**, compared to **$406.84** for regular items, showing discounts target high-ticket electronics. |
| **Free Shipping Benchmark** | Over **71.8%** of listings include free or conditional expedited delivery, driving over $1.85M in catalog value. |
| **Data Integrity Gap** | Identified **7 listings** with missing availability metadata across 3 merchants, representing an average price risk of **$262 to $340**. |

---

## 📂 Repository Contents

* [MYSQL_project1_queries.sql](MYSQL_project1_queries.sql): Complete set of 12 commented analytical queries organized across 3 operational tiers (single table: `mysql_project_transactions`).
* [MYSQL Project_ecommerce_transaction.pdf](MYSQL%20Project_ecommerce_transaction.pdf): Project report with schema definitions, query objectives, and execution outputs.
* [mysql_transactions.csv](mysql_transactions.csv): Dataset containing all 5,436 listing records used for the queries.

---

## How to Run / Reproduce

1. Create a database in MySQL 8.0+ (required for CTEs and window functions).
2. Import `mysql_transactions.csv` into a table named `mysql_project_transactions` matching the CSV column headers.
3. Open `MYSQL_project1_queries.sql` in MySQL Workbench (or your SQL client) and run queries 1 to 12.

## Dataset Limitations

This project analyzes a static snapshot of 5,436 e-commerce product listings from a single table (`mysql_project_transactions`). Dollar figures reflect summed listing prices, not completed transaction revenue, and should not be treated as live merchant sales data.
