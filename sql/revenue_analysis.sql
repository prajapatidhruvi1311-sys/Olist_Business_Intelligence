
-- Olist Business Intelligence Project
-- Monthly Revenue Analysis

SELECT
    DATE_TRUNC(
        'month',
        CAST(o.order_purchase_timestamp AS TIMESTAMP)
    ) AS revenue_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(CAST(p.payment_value AS NUMERIC)), 2) AS revenue
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY 1;


-- Revenue by Payment Type

SELECT
    p.payment_type,
    COUNT(DISTINCT p.order_id) AS total_orders,
    ROUND(SUM(CAST(p.payment_value AS NUMERIC)), 2) AS revenue
FROM order_payments p
JOIN orders o
    ON p.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY p.payment_type
ORDER BY revenue DESC;
