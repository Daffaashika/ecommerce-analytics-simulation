-- ============================================================
-- RFM ANALYSIS — Query 1: Calculate RFM Metrics per Customer
-- Project : E-Commerce Analytics Simulation
-- Author  : Daffa
-- Date    : April 2024
-- Dialect : MySQL (compatible with most SQL engines)
-- ============================================================

-- NOTE: Only 'completed' orders are included.
-- Cancelled and refunded orders are excluded to avoid
-- inflating frequency and monetary values.

-- NOTE: CURDATE() is used instead of a hardcoded date.
-- This ensures the query remains accurate when run in
-- production on any future date.

WITH rfm_raw AS (
    SELECT
        customer_id,
        DATEDIFF(CURDATE(), MAX(order_date))   AS recency_days,   -- days since last purchase
        COUNT(order_id)                         AS frequency,       -- total completed orders
        SUM(total_amount)                       AS monetary         -- total spend (IDR)
    FROM orders
    WHERE status = 'completed'
    GROUP BY customer_id
)

SELECT
    customer_id,
    recency_days,
    frequency,
    monetary
FROM rfm_raw
ORDER BY monetary DESC;
