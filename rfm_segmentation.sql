-- ============================================================
-- RFM ANALYSIS — Query 2: Segment Customers into 4 Categories
-- Project : E-Commerce Analytics Simulation
-- Author  : Daffa
-- Date    : April 2024
-- Dialect : MySQL (compatible with most SQL engines)
-- ============================================================

-- IMPORTANT: CASE WHEN order is intentional and critical.
-- Champion is checked first — without this, a high-value customer
-- with recency=20, frequency=6, monetary=2000000 would be
-- mis-classified as 'Loyal' instead of 'Champion'.

-- ELSE 'Unclassified' catches edge cases such as:
-- - recency 45 days with frequency 1 (not Loyal, not At Risk)
-- - new customers with only 1 order and recent activity
-- Prevents silent data loss in downstream reporting.

WITH rfm_raw AS (
    SELECT
        customer_id,
        DATEDIFF(CURDATE(), MAX(order_date))   AS recency_days,
        COUNT(order_id)                         AS frequency,
        SUM(total_amount)                       AS monetary
    FROM orders
    WHERE status = 'completed'
    GROUP BY customer_id
),

rfm_segmented AS (
    SELECT
        customer_id,
        recency_days,
        frequency,
        monetary,
        CASE
            WHEN recency_days <= 30
                 AND frequency  >= 5
                 AND monetary   >= 1000000  THEN 'Champion'
            WHEN recency_days <= 60
                 AND frequency  >= 3        THEN 'Loyal'
            WHEN recency_days BETWEEN 61 AND 120
                 AND frequency  >= 2        THEN 'At Risk'
            WHEN recency_days > 120         THEN 'Churned'
            ELSE 'Unclassified'             -- edge case handler
        END AS segment
    FROM rfm_raw
)

SELECT
    customer_id,
    recency_days,
    frequency,
    monetary,
    segment
FROM rfm_segmented
ORDER BY
    FIELD(segment, 'Champion', 'Loyal', 'At Risk', 'Churned', 'Unclassified'),
    monetary DESC;
