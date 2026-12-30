# IKEA Customer Analytics: RFM Segmentation & Churn Analysis

> *Who buys, who stays and who is slipping away?*

An end-to-end customer analytics project using **SQL, Python and Power BI** to segment customers with RFM analysis and measure churn.

## Table of Contents
- [Overview](#overview)
- [Business Questions](#business-questions)
- [Tech Stack](#tech-stack)
- [Dataset](#dataset)
- [Approach](#approach)
- [Key Findings](#key-findings)
- [Business Recommendations](#business-recommendations)
- [Dashboard](#dashboard)
- [Repository Structure](#repository-structure)
- [How to Run](#how-to-run)
- [Limitations](#limitations)

## Overview

This project analyses two years of online retail transactions (Dec 2009 to Dec 2011). Customers are scored on **Recency, Frequency and Monetary value** (RFM), grouped into six business segments, and flagged as churned when they have not bought for more than 90 days. The results are presented in an interactive Power BI dashboard.

The business case is IKEA-themed, built on the public **Online Retail II** dataset from a UK-based online gift retailer.

## Business Questions

- Which customers generate the most revenue?
- How many customers have stopped buying?
- Which segments are at risk of being lost?
- How do revenue, customers and churn change over time?
- Which countries have the most valuable customers?

## Tech Stack

| Tool | Used for |
|---|---|
| **PostgreSQL / SQL** | Combining the data, quality checks, removing duplicates |
| **Python** (pandas, SQLAlchemy) | Loading data, RFM scoring, segmentation, churn flag |
| **Power BI** | Interactive dashboard with slicers and bookmarks |

## Dataset

**Online Retail II** (UCI Machine Learning Repository): about 1.07 million transactions with invoice, product, quantity, price, customer and country. The two yearly files are in `00_Dataset/`.

## Approach

1. **SQL (`01_SQL_Queries.sql`):** combined both years, checked for missing customer IDs, negative quantities and missing descriptions, and removed exact duplicates (1,067,371 rows reduced to 1,033,036).
2. **Python (`03_Python_Analysis.ipynb`):** kept valid customer transactions, calculated Recency, Frequency and Monetary values, scored each from 1 to 5, and assigned the segments Champions, Loyal, At Risk, New, Needs Attention and Lost. Customers whose last purchase was more than 90 days before 10 Dec 2011 are flagged as churned.
3. **Power BI (`05_Power_BI_Dashboard.pbix`):** built a three-page dashboard (Home, Business Overview, RFM Analysis).

## Key Findings

| Metric | Result |
|---|---|
| Customers analysed | **5,881** |
| Total revenue | **about $17.4M** |
| Average customer value | **about $2,954** |
| Churn rate | **50.9%** |

- **Champions are 22% of customers but generate 68% of revenue** (about $11.8M). Their average customer value is about $9,169, almost five times any other segment.
- **Half of all customers have churned.** All 1,524 "Lost" and 821 "At Risk" customers are churned.
- **At Risk customers still represent about $1.6M** in revenue, which is the most valuable group to win back.
- **Revenue peaks in Q4**, led by November (about $2.3M), which shows strong seasonal buying.
- **The United Kingdom contributes roughly 83% of revenue.** By average customer value the top countries are EIRE, Singapore and the Netherlands.

## Business Recommendations

- **Launch win-back campaigns for At Risk customers**, since they bought often and are the closest to coming back.
- **Protect Champions** with loyalty rewards and early access, because losing a few of them would cost far more than losing many Lost customers.
- **Turn New customers into repeat buyers** with a follow-up offer after the first purchase.
- **Plan stock and marketing for Q4**, when demand is highest.

## Dashboard

**Home**

![Home](Dashboard_Screenshots/dashboard_1_home.png)

**Business Overview: Revenue view**

![Business Overview Revenue](Dashboard_Screenshots/dashboard_2_overview_revenue.png)

**Business Overview: Customer view**

![Business Overview Customers](Dashboard_Screenshots/dashboard_3_overview_customers.png)

**RFM Analysis: Segment view**

![RFM Segment](Dashboard_Screenshots/dashboard_4_rfm_segment.png)

**RFM Analysis: Country view**

![RFM Country](Dashboard_Screenshots/dashboard_5_rfm_country.png)

## Repository Structure

```
├── 00_Dataset/
│   ├── Year_2009-2010.csv.gz        raw data, first year
│   ├── Year_2010-2011.csv.gz        raw data, second year
│   └── sample_data.csv              1,000-row preview of the cleaned data
├── Dashboard_Screenshots/           dashboard pictures
├── 01_SQL_Queries.sql               cleaning and quality checks
├── 02_SQL_Cleaned_Data.csv.gz       output of the SQL step
├── 03_Python_Analysis.ipynb         RFM scoring and segmentation
├── 04_Python_Dashboard_Ready_Data.csv.gz   output of the Python step
├── 05_Power_BI_Dashboard.pbix       interactive dashboard
└── README.md
```

## How to Run

1. Load the two files in `00_Dataset/` into PostgreSQL, then run `01_SQL_Queries.sql` to create the cleaned table.
2. Export the cleaned table to CSV (a ready copy is `02_SQL_Cleaned_Data.csv.gz`).
3. Run `03_Python_Analysis.ipynb` to calculate RFM scores and segments. Update the database password in the first cell.
4. Open `05_Power_BI_Dashboard.pbix` in Power BI Desktop.

`sample_data.csv` is a small random sample for previewing the columns only. Running the notebook on it gives different results from the full data.

## Limitations

- Churn uses a simple rule (no purchase in the last 90 days), so it is an approximation.
- 2009 contains only December and 2011 ends on 9 December, so yearly totals are partial.
- The data is heavily UK-based, so country comparisons rest on small samples outside the UK.

## Learning Reference

Completed as a hands-on practice project following a YouTube tutorial.
