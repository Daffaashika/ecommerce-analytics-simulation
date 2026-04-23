-- ============================================================
-- RFM ANALYSIS — Query 3: Segment Distribution Summary
-- Project : E-Commerce Analytics Simulation
-- Author  : Daffa
-- Date    : April 2024
-- Dialect : MySQL (compatible with most SQL engines)
-- ============================================================

-- This query produces a presentation-ready summary of how
-- many customers fall into each RFM segment, with percentage
-- share calculated inline using a window function.

-- Window function SUM(...) OVER () calculates the total
-- across all segments without requiring a separate subquery
-- or JOIN — output is ready for dashboard or reporting use.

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
        CASE
            WHEN recency_days <= 30
                 AND frequency  >= 5
                 AND monetary   >= 1000000  THEN 'Champion'
            WHEN recency_days <= 60
                 AND frequency  >= 3        THEN 'Loyal'
            WHEN recency_days BETWEEN 61 AND 120
                 AND frequency  >= 2        THEN 'At Risk'
            WHEN recency_days > 120         THEN 'Churned'
            ELSE 'Unclassified'
        END AS segment
    FROM rfm_raw
)

SELECT
    segment,
    COUNT(customer_id)                                          AS total_customers,
    ROUND(
        COUNT(customer_id) * 100.0
        / SUM(COUNT(customer_id)) OVER (), 1
    )                                                           AS pct_of_total

FROM rfm_segmented
GROUP BY segment
ORDER BY total_customers DESC;

-- ============================================================
-- IDENTIFIED DATA GAP
-- Current schema cannot answer:
-- "Which At Risk / Churned customers are worth retaining?"
--
-- Recommended additional table:
--
-- TABLE: customer_lifetime_value
--   - customer_id       VARCHAR
--   - predicted_ltv     INTEGER    (ML model output)
--   - ltv_tier          VARCHAR    ('high', 'medium', 'low')
--   - churn_probability FLOAT      (0.0 to 1.0)
--   - last_updated      DATE
--
-- Usage: Target customers WHERE ltv_tier = 'high'
--        AND churn_probability > 0.7
--        AND segment IN ('At Risk', 'Churned')
-- ============================================================
