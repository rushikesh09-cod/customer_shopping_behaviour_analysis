


USE customer_behavior;
SELECT * FROM customer LIMIT 20;
SELECT
    gender,
    SUM(`purchase_amount_(usd)`) AS revenue
FROM customer
GROUP BY gender;

SELECT
    customer_id,
    `purchase_amount_(usd)`
FROM customer
WHERE discount_applied = 'Yes'
AND `purchase_amount_(usd)` >= (
    SELECT AVG(`purchase_amount_(usd)`)
    FROM customer
);
USE customer_behavior;
SELECT 
    item_purchased,
    ROUND(AVG(review_rating ), 2) AS average_product_rating
FROM customer
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC
LIMIT 5;

SELECT
    shipping_type,
    AVG(`purchase_amount_(USD)`) AS average_purchase
FROM customer
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;

SELECT
    subscription_status,
    ROUND(SUM(`purchase_amount_(USD)`), 2) AS total_revenue,
    ROUND(AVG(`purchase_amount_(USD)`), 2) AS avg_spend
FROM customer
GROUP BY subscription_status
ORDER BY total_revenue DESC;


SELECT 
    item_purchased,
    ROUND(100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;


WITH customer_type AS (
    SELECT 
        customer_id, 
        previous_purchases,
        CASE
            WHEN previous_purchases = 1 THEN 'New'
            WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
            ELSE 'Loyal'
        END AS customer_segment
    FROM customer
)

SELECT 
    customer_segment, 
    COUNT(*) AS "Number of Customers"
FROM customer_type
GROUP BY customer_segment;

USE customer_behavior;

WITH item_counts AS (
    SELECT 
        category,
        item_purchased,
        COUNT(customer_id) AS total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY category 
            ORDER BY COUNT(customer_id) DESC
        ) AS item_rank
    FROM customer
    GROUP BY category, item_purchased
)
SELECT 
    item_rank, 
    category, 
    item_purchased, 
    total_orders
FROM item_counts
WHERE item_rank <= 3;


SELECT 
    subscription_status,
    COUNT(customer_id) AS repeat_buyers
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;

SELECT 
    age_group,
    SUM(`purchase_amount_(USD)`) AS total_revenue,
    ROUND(
        (SUM(`purchase_amount_(USD)`) * 100.0) / SUM(SUM(`purchase_amount_(USD)`)) OVER (), 
        2
    ) AS revenue_percentage
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;


SELECT 
    TABLE_NAME AS table_name,
    COLUMN_NAME AS column_name,
    DATA_TYPE AS data_type
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'customer_behavior'
ORDER BY TABLE_NAME, ORDINAL_POSITION;
