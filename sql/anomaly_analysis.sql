
-- Olist Business Intelligence Project
-- Zero Payment Anomaly Analysis

SELECT
    payment_type,
    COUNT(*) AS zero_payment_records,
    COUNT(DISTINCT order_id) AS affected_orders
FROM order_payments
WHERE CAST(payment_value AS NUMERIC) = 0
GROUP BY payment_type
ORDER BY zero_payment_records DESC;


-- Invalid payment values

SELECT
    COUNT(*) AS invalid_payment_records
FROM order_payments
WHERE CAST(payment_value AS NUMERIC) < 0;
