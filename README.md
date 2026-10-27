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
| **Data Integrity Gap** | Identified **7 listings** with missing availability metadata across 3 merchants, representing an average price risk of **$262–$340**. |

---

## 📂 Repository Contents

* `scripts/ecommerce_analysis_queries.sql`: Complete set of 12 commented analytical queries organized across 3 operational tiers.
* `docs/ECommerce_Operational_Analysis_Report.pdf`: Comprehensive project report with schema definitions, query objectives, and execution outputs.
* `data/mysql_transactions_sample.csv`: Sample dataset illustrating the underlying transactional schema.