## Project 01 — Problem Framing (Superstore KPI Dashboard)

### 1) Decision
Decide a discount/promotion strategy for the **bottom 10 categories by sales** this month to increase their sales by **10% next month**, while keeping **profit margin above 10%**.

### 2) User
Sales Manager who controls the promotion/discounting strategy.

### 3) Success metrics
- **Primary:** MoM Sales % Change (bottom 10 categories)
- **Supporting:** Profit Margin % (bottom 10 categories)
- **Supporting:** Repeat Purchase Rate (customers with ≥2 orders in the month), **if sufficient history exists**

### 4) Unit of analysis (grain)
- **Raw grain:** order line (or order, depending on the dataset structure)
- **Reporting grain:** monthly aggregates by **region**, **customer segment**, and **category** *(store only if available)*

### 5) Levers
Discount level by category/region to increase sales while protecting margin.

### 6) Constraints
- Discount is **observational** (no controlled experiment), so causal impact cannot be confirmed.
- Dataset may include unclear/unused fields; discount already applied must be treated as the **current state**, not a controlled test.

### 7) Risks
- Seasonality may shift category demand and affect month-to-month comparisons.
- Discounts can dilute profit margin if not targeted appropriately.
- Correlation between discount and sales does not prove discount **caused** the sales lift (potential confounding factors).
