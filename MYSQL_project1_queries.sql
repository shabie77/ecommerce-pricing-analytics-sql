# query 1 
SELECT merchant,COUNT(transaction_id) AS total_available_items,
       ROUND(AVG(price),2) AS average_merchant_price FROM mysql_project_transactions
       WHERE availability = "In Stock"
       GROUP BY merchant
       HAVING total_available_items > 5
       ORDER BY total_available_items DESC;
       
# query 2
SELECT 
      CASE
          WHEN is_sale = 1 THEN 'Promotional Sale' ELSE 'Regular Price'
      END AS pricing_type,
      count(transaction_id) AS total_transactions,
       round(sum(price),2) AS gross_revenue,
       round(AVG(price),2) AS average_unit_price
       FROM mysql_project_transactions
       GROUP BY is_sale;
       
# query 3
SELECT merchant, COUNT(*) AS missing_availability_count,
       ROUND(AVG(price),2) AS affected_avg_price
       FROM mysql_project_transactions
       WHERE availability IS NULL OR availability = ' '
       GROUP BY merchant
       ORDER BY missing_availability_count DESC;
       
# query 4
SELECT transaction_id,product_id,merchant,price,currency,shipping,date_seen
       FROM mysql_project_transactions
       WHERE `condition` = 'new'
       AND LOWER(shipping) LIKE  '%free%'
       ORDER BY price DESC
       LIMIT 10;
       
# tier 2
# query 5
SELECT 
    CASE 
        WHEN price < 100 THEN 'Under $100'
        WHEN price BETWEEN 100 AND 499.99 THEN '$100 - $499'
        WHEN price BETWEEN 500 AND 999.99 THEN '$500 - $999'
        ELSE '$1000+'
    END AS price_tier,
    COUNT(*) AS total_transactions,
    ROUND(SUM(price), 2) AS total_revenue,
    ROUND(AVG(price), 2) AS avg_price
FROM mysql_project_transactions
GROUP BY price_tier
ORDER BY total_revenue DESC;

# query 6
WITH market_avg AS (
    SELECT AVG(price) AS overall_avg_price FROM mysql_project_transactions)
SELECT 
    t.merchant,
    COUNT(*) AS total_items,
    ROUND(AVG(t.price), 2) AS merchant_avg_price,
    -- Positive variance indicates premium positioning; negative indicates discount positioning
    ROUND(AVG(t.price) - m.overall_avg_price, 2) AS price_diff_from_market_avg
FROM mysql_project_transactions t, market_avg m
GROUP BY t.merchant, m.overall_avg_price
HAVING COUNT(*) >= 10 -- Filters for merchants with adequate transaction volume
ORDER BY merchant_avg_price DESC;       

# query 7
SELECT 
    DATE_FORMAT(date_seen, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(price), 2) AS monthly_revenue,
    ROUND(AVG(price), 2) AS monthly_avg_price
FROM mysql_project_transactions
WHERE date_seen IS NOT NULL
GROUP BY DATE_FORMAT(date_seen, '%Y-%m')
ORDER BY transaction_month ASC;

# query 8
SELECT 
    `condition`,
    is_sale,
    COUNT(*) AS total_records,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(MIN(price), 2) AS min_price,
    ROUND(MAX(price), 2) AS max_price
FROM mysql_project_transactions
WHERE `condition` IS NOT NULL
GROUP BY `condition`, is_sale
ORDER BY `condition`, is_sale DESC;

# tier 3
# query 9
SELECT 
    DATE_FORMAT(date_seen, '%Y-%m') AS transaction_month,
    ROUND(SUM(price), 2) AS monthly_revenue,
    ROUND(SUM(SUM(price)) OVER (ORDER BY DATE_FORMAT(date_seen, '%Y-%m')), 2) AS cumulative_revenue
FROM mysql_project_transactions
WHERE date_seen IS NOT NULL
GROUP BY DATE_FORMAT(date_seen, '%Y-%m')
ORDER BY transaction_month ASC;

# query 10
WITH merchant_summary AS (
    SELECT 
        merchant,
        COUNT(*) AS total_transactions,
        ROUND(SUM(price), 2) AS total_revenue
    FROM mysql_project_transactions
    GROUP BY merchant)
SELECT 
    merchant,
    total_transactions,
    total_revenue,
    ROUND((total_revenue / SUM(total_revenue) OVER ()) * 100, 2) AS revenue_share_pct,
    DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank
FROM merchant_summary
ORDER BY revenue_rank ASC
LIMIT 10;

# query 11
WITH ranked_products AS (
    SELECT 
        transaction_id,
        merchant,
        product_id,
        price,
        ROW_NUMBER() OVER (PARTITION BY merchant ORDER BY price DESC) AS price_rank
    FROM mysql_project_transactions
    WHERE merchant IS NOT NULL
)
SELECT 
    merchant,
    transaction_id,
    product_id,
    price AS max_product_price
FROM ranked_products
WHERE price_rank = 1
ORDER BY max_product_price DESC
LIMIT 10;

# query 12
SELECT 
    COALESCE(shipping, 'Unspecified') AS shipping_category,
    COUNT(*) AS total_orders,
    ROUND((COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()), 2) AS order_share_pct,
    ROUND(AVG(price), 2) AS avg_item_price,
    ROUND(SUM(price), 2) AS total_revenue
FROM mysql_project_transactions
GROUP BY shipping
ORDER BY total_orders DESC
LIMIT 10;

WITH good_products as (
     SELECT merchant,
            ROUND(SUM(price),2) AS total_price,
            ROUND(AVG(price),2) AS average_price
     FROM mysql_project_transactions
     WHERE availability is not null
     GROUP BY merchant)
 select merchant , total_price,
        average_price
 FROM good_products
 ORDER BY average_price DESC
 LIMIT 10;
 
        
            
       