-- ============================================
-- ADVANCED SQL ANALYSIS
-- ============================================

-- 7. Customer Cohort Analysis (Retention)
WITH first_purchases AS (
    SELECT 
        customer_id,
        MIN(order_date) AS first_order_date
    FROM orders
    WHERE status NOT IN ('Cancelled')
    GROUP BY customer_id
),
cohort_analysis AS (
    SELECT 
        YEAR(fp.first_order_date) AS cohort_year,
        MONTH(fp.first_order_date) AS cohort_month,
        fp.customer_id,
        TIMESTAMPDIFF(MONTH, fp.first_order_date, o.order_date) AS months_since_first_purchase
    FROM first_purchases fp
    JOIN orders o ON fp.customer_id = o.customer_id
    WHERE o.status NOT IN ('Cancelled')
)
SELECT 
    CONCAT(cohort_year, '-', LPAD(cohort_month, 2, '0')) AS cohort,
    months_since_first_purchase,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(COUNT(DISTINCT customer_id) * 100.0 / 
          MAX(COUNT(DISTINCT customer_id)) OVER (PARTITION BY cohort_year, cohort_month), 2) AS retention_rate
FROM cohort_analysis
WHERE months_since_first_purchase BETWEEN 0 AND 6
GROUP BY cohort_year, cohort_month, months_since_first_purchase
ORDER BY cohort_year, cohort_month, months_since_first_purchase;

-- 8. RFM Analysis (Recency, Frequency, Monetary)
WITH rfm_calc AS (
    SELECT 
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        DATEDIFF(CURRENT_DATE, MAX(o.order_date)) AS recency_days,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(o.total_amount) AS monetary
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
        AND o.status NOT IN ('Cancelled')
    GROUP BY c.customer_id, c.first_name, c.last_name
),
rfm_scores AS (
    SELECT 
        *,
        NTILE(4) OVER (ORDER BY recency_days DESC) AS r_score,
        NTILE(4) OVER (ORDER BY frequency) AS f_score,
        NTILE(4) OVER (ORDER BY monetary) AS m_score
    FROM rfm_calc
)
SELECT 
    customer_id,
    customer_name,
    recency_days,
    frequency,
    monetary,
    CONCAT(r_score, f_score, m_score) AS rfm_score,
    CASE 
        WHEN CONCAT(r_score, f_score, m_score) IN ('444', '443', '434') THEN 'Champions'
        WHEN r_score IN (3,4) AND f_score IN (3,4) THEN 'Loyal Customers'
        WHEN r_score IN (2,3) THEN 'Potential Loyalists'
        WHEN r_score = 4 AND f_score = 1 THEN 'New Customers'
        WHEN r_score IN (1,2) AND f_score IN (1,2) THEN 'At Risk'
        ELSE 'Need Attention'
    END AS customer_segment_rfm
FROM rfm_scores
ORDER BY monetary DESC;

-- 9. Sales Trend with Moving Average
SELECT 
    order_date,
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS weekly_moving_total,
    AVG(total_amount) OVER (ORDER BY order_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS weekly_moving_avg
FROM orders
WHERE status NOT IN ('Cancelled')
ORDER BY order_date;