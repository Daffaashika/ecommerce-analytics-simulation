# 🛒 E-Commerce Analytics Simulation
### End-to-End Data Analysis Case Study | March 2024

![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=flat&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Data%20Analysis-217346?style=flat&logo=microsoft-excel&logoColor=white)
![Python](https://img.shields.io/badge/Python-Analytics-3776AB?style=flat&logo=python&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-success?style=flat)

---

## 📌 Overview

This project simulates a full day of work as a **Junior Data Analyst** at a fast-growing e-commerce marketplace platform — comparable to Shopee or Tokopedia.

Four analytical tasks were completed under realistic business constraints, deadlines, and stakeholder expectations. Each task starts from a real business question, not a predefined academic exercise.

---

## 🎯 Business Context

| Item | Detail |
|------|--------|
| **Industry** | E-Commerce Marketplace |
| **Period** | March 2024 |
| **Role Simulated** | Junior Data Analyst → Senior Data Manager |
| **Stakeholders** | Head of Growth, VP Marketing, Chief of Revenue Officer |

---

## 📂 Project Structure

```
ecommerce-analytics-simulation/
│
├── README.md
├── portfolio_casestudy_daffa.docx     ← Full case study document
│
├── sql/
│   ├── rfm_calculation.sql            ← RFM score per customer
│   ├── rfm_segmentation.sql           ← 4-segment classification
│   └── rfm_distribution.sql          ← Segment count + % share
│
├── data/
│   ├── funnel_data.csv                ← Conversion funnel raw data
│   ├── daily_transactions_mar24.csv   ← Daily transaction data
│   └── campaign_performance.csv       ← Campaign metrics raw data
│
└── analysis/
    ├── funnel_analysis.xlsx           ← Task 1 workbook
    └── campaign_metrics.xlsx          ← Task 3 workbook
```

---

## 🔍 Tasks Completed

### Task 1 — Conversion Funnel Analysis
**Stakeholder:** Head of Growth | **Deadline:** 2 hours

**Problem:** Marketing team reported conversion rate drop but could not identify where users were dropping off.

**Approach:**
- Calculated drop-off rate and stage conversion rate for each funnel step
- Identified critical bottleneck by comparing absolute loss vs. percentage loss
- Framed recommendation around revenue impact without additional acquisition spend

**Key Finding:**
> The View Product Page → Add to Cart stage has a **58% drop-off rate** — the largest absolute loss of 43,152 users. Overall conversion rate: **5.86%**.

---

### Task 2 — Exploratory Data Analysis
**Stakeholder:** Product Team | **Deadline:** 90 minutes

**Problem:** Open-ended — "something looks off" in March transaction data. No specific direction given.

**Approach:**
- Independently identified patterns across 31 days of transaction data
- Cross-referenced multiple columns (AOV, new vs. returning users, weekly patterns)
- Flagged data quality anomaly at month-end

**Key Findings:**
| # | Finding | Business Impact |
|---|---------|----------------|
| 1 | Revenue spike from March 15 driven by AOV +20% and returning users | Replicable growth lever — identify and scale the trigger |
| 2 | Consistent Monday–Tuesday revenue drop every week | Structural behavioral pattern — test targeted promos on those days |
| 3 | Growth powered by retention, not new user acquisition | Retention ROI > acquisition ROI for this platform |
| 4 | AOV anomaly on March 30–31 (non-round numbers) | Data quality red flag — requires engineering investigation |

---

### Task 3 — Campaign Performance Analysis
**Stakeholder:** VP Marketing | **Deadline:** 90 minutes

**Problem:** Justify budget allocation for April across 4 simultaneous campaigns. Total budget: Rp 116,000,000.

**Metrics Calculated:** CTR, Conversion Rate, ROAS, Revenue per Click, Cost per Order

**Primary Metric Rationale:**
> ROAS was selected because the core question was efficiency of spend, not revenue volume. ROAS directly answers: *how many rupiah return per rupiah invested.*

**Results:**

| Campaign | ROAS | Cost/Order | April Budget |
|----------|------|-----------|-------------|
| Loyalty Program (Email) | 47.25x 🏆 | Rp 3,175 | Rp 32,000,000 ↑ |
| Payday Sale (Instagram) | 7.56x | Rp 23,810 | Rp 50,000,000 ↑ |
| Flash Sale (TikTok) | 5.63x | Rp 16,000 | Rp 26,000,000 ↓ |
| Brand Awareness (YouTube) | 3.75x | Rp 40,000 | Rp 8,000,000 ↓↓ |

---

### Task 4 — RFM Customer Segmentation (SQL)
**Stakeholder:** Chief of Revenue Officer | **Deadline:** 2 hours

**Problem:** Customer service flagged silent churn — but could not identify who was churning, how many, or how urgent.

**Framework:** RFM (Recency, Frequency, Monetary)

**Segmentation Logic:**

```sql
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
```

**SQL Techniques Used:**
- Common Table Expressions (CTE)
- Window functions (`SUM(...) OVER ()`)
- Dynamic date function (`CURDATE()` — not hardcoded)
- Edge case handling (`ELSE 'Unclassified'`)

**Identified Data Gap:**
> Current schema cannot answer: *"Which churned customers are worth retaining?"* — requires a `customer_lifetime_value` table with `predicted_ltv` and `churn_probability` fields to enable surgical retention targeting.

---

## 🛠️ Skills Demonstrated

| Skill | Evidence |
|-------|---------|
| Funnel Analysis | Drop-off rate calculation, bottleneck identification, business framing |
| Exploratory Data Analysis | Independent pattern recognition from raw daily data |
| Marketing Analytics | CTR, ROAS, Conv. Rate, Cost per Order; primary metric justification |
| SQL (Intermediate) | CTE, window functions, CASE WHEN, dynamic dates, edge case handling |
| Business Communication | Outputs framed for specific stakeholders at each level |
| Critical Thinking | Proactive data gap identification with concrete solution |

---

## 💡 Key Takeaways

1. **Retention > Acquisition** — In this dataset, revenue growth in the second half of March was entirely driven by returning users spending more, not by new user volume. This has direct budget allocation implications.

2. **ROAS alone is not enough** — The Loyalty Program's 47x ROAS is impressive, but scaling email budget 4x assumes the customer database can absorb it. Always pressure-test the ceiling before committing to scale.

3. **Data quality is part of the analyst's job** — The AOV anomaly on March 30–31 would have gone undetected without deliberate column-level scrutiny. In production, silent data errors corrupt downstream decisions.

4. **Dynamic queries over hardcoded dates** — Using `CURDATE()` instead of `'2024-03-31'` is the difference between a one-time script and a production-ready pipeline.

---

## 👤 About

**Daffa**
Freelance Data Analyst | Banda Aceh, Indonesia
Available for remote engagements with global clients

**Tools:** Python · SQL · Power BI · Excel VBA
**Focus:** E-Commerce Analytics · AI-Powered Workflows · Business Intelligence

> 📬 Open to freelance projects and remote analyst roles.

---

*This is a self-directed simulation project built to demonstrate analytical thinking in realistic e-commerce business contexts.*
