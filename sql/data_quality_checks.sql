-- Olist Business Intelligence Project
-- Data Quality Checks

-- 1. Check row counts
SELECT 'customers' AS table_name, COUNT(*) FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL
SELECT 'category_translation', COUNT(*) FROM category_translation;

-- 2. Check duplicate order IDs
SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 3. Check missing product categories
SELECT COUNT(*) AS missing_categories
FROM products
WHERE product_category_name IS NULL OR product_category_name = '';

-- 4. Check zero payment records
SELECT payment_type,
       COUNT(*) AS zero_payment_records,
       COUNT(DISTINCT order_id) AS affected_orders
FROM order_payments
WHERE CAST(payment_value AS NUMERIC) = 0
GROUP BY payment_type;
