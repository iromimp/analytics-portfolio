# Project 01 — Superstore KPI Dashboard (Power BI)

## Overview
This dashboard supports a Sales Manager decision: identify the **bottom 10 sub-categories by sales** for a selected month, monitor **MoM change**, and evaluate trade-offs between **discount frequency** and **profit margin**.

## Key decision
Decide a discount/promotion strategy for the bottom 10 categories/sub-categories by sales to increase sales by **10% next month**, while keeping **profit margin above 10%**.

## How to use
1. Select a **Month Year** (required).
2. Review **Bottom 10 Sub-Categories (Selected Month)**.
3. Use the table to compare:
   - Total Sales
   - Sales Prev Month
   - MoM Sales %
   - Profit Margin %
   - % Orders Discounted
4. Use **Discounted share vs Margin** to examine whether higher discount frequency aligns with margin dilution.

## Definitions (core measures)
- **MoM Sales %** = (Sales_this_month − Sales_previous_month) / Sales_previous_month  
  If previous month sales = 0, MoM is shown as N/A (blank).
- **Profit Margin %** = Profit / Sales
- **% Orders Discounted** = Discounted Orders / Total Orders  
  Note: in this dataset, **Discount is binary (0/1)**, so this reflects discount frequency, not discount size.

## Screenshot
![Executive Summary](screenshots/exeExecutive Summary.png)

## Files
- PBIX: `Superstore_KPI_v1.pbix`
- Screenshot(s): `screenshots/`

## Documentation
- Framing: `../../case-studies/project-01-framing.md`
- Build spec: `../../case-studies/project-01-build-spec.md`
- Findings: `../../case-studies/project-01-findings.md`

## Limitations
- Discount is observational (not an experiment), so results are correlational rather than causal.
- Seasonality and mix changes can influence MoM comparisons.
