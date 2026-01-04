-- ============================================
-- E-COMMERCE BUSINESS ANALYTICS QUERIES
-- ============================================

-- 1. Monthly Sales Revenue Analysis
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_value
FROM orders
WHERE status NOT IN ('Cancelled')
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year DESC, month DESC;

-- 2. Customer Segmentation Analysis
SELECT 
    customer_segment,
    COUNT(*) AS customer_count,
    ROUND(AVG(DATEDIFF(CURRENT_DATE, registration_date)/365), 2) AS avg_customer_age_years,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value,
    SUM(o.total_amount) AS total_revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY customer_segment
ORDER BY total_revenue DESC;

-- 3. Product Performance Dashboard
SELECT 
    p.category,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) / SUM(oi.quantity), 2) AS avg_selling_price,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS total_profit,
    ROUND((SUM(oi.quantity * (oi.unit_price - p.cost_price)) / SUM(oi.quantity * p.cost_price)) * 100, 2) AS profit_margin_percent
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status NOT IN ('Cancelled')
GROUP BY p.category, p.product_name
ORDER BY total_revenue DESC;

-- 4. Customer Lifetime Value (CLV)
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value,
    DATEDIFF(MAX(o.order_date), MIN(o.order_date)) AS customer_activity_days
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status NOT IN ('Cancelled')
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
HAVING total_orders > 0
ORDER BY total_spent DESC
LIMIT 10;

-- 5. Inventory Management Analysis
SELECT 
    p.product_name,
    p.category,
    p.stock_quantity,
    COALESCE(SUM(oi.quantity), 0) AS sold_last_30_days,
    ROUND(p.stock_quantity / NULLIF(COALESCE(SUM(oi.quantity), 1), 0), 2) AS months_of_inventory
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id 
    AND o.order_date >= DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)
GROUP BY p.product_id, p.product_name, p.category, p.stock_quantity
ORDER BY months_of_inventory ASC;

-- 6. Payment Method Analysis
SELECT 
    payment_method,
    COUNT(*) AS transaction_count,
    SUM(total_amount) AS total_amount,
    ROUND(AVG(total_amount), 2) AS avg_transaction_value,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders)), 2) AS percentage_of_orders
FROM orders
WHERE payment_method IS NOT NULL
GROUP BY payment_method
ORDER BY total_amount DESC;