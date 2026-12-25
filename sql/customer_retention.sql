
-- Olist Business Intelligence Project
-- Repeat Purchase Analysis

WITH customer_order_counts AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE total_orders > 1
        ) / COUNT(*),
        2
    ) AS repeat_purchase_percentage
FROM customer_order_counts;


-- 90-Day Inactivity Analysis

WITH last_purchase AS (
    SELECT
        c.customer_unique_id,
        MAX(
            CAST(o.order_purchase_timestamp AS TIMESTAMP)
        ) AS last_purchase_date
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
cutoff AS (
    SELECT MAX(
        CAST(order_purchase_timestamp AS TIMESTAMP)
    ) AS cutoff_date
    FROM orders
)
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE last_purchase_date <= cutoff_date - INTERVAL '90 days'
    ) AS inactive_customers
FROM last_purchase
CROSS JOIN cutoff;
