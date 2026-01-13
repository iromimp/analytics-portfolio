## Project 01 — Build Specification (Superstore KPI Dashboard)

### Metrics (definitions)
For the **bottom 10 categories by sales** (based on the selected reporting month):

- **MoM Sales % Change**  
  \[
  \text{MoM \%} = \frac{\text{Sales}_{\text{this month}} - \text{Sales}_{\text{previous month}}}{\text{Sales}_{\text{previous month}}}
  \]  
  **Edge case:** if `Sales_previous_month = 0`, MoM % Change is reported as **N/A (blank)** to avoid misleading “infinite” growth.

- **Profit Margin %**  
  \[
  \text{Profit Margin \%} = \frac{\text{Profit}}{\text{Sales}}
  \]

- **Repeat Purchase Rate (monthly)** *(if customer and order history exists)*  
  \[
  \text{Repeat Purchase Rate} =
  \frac{\#\text{Customers with } \ge 2 \text{ distinct orders in the month}}{\#\text{Total customers in the month}}
  \]

- **Average Discount (monthly)**  
  Average of the `Discount` field for the selected month and segment(s), used as the proxy for promotion intensity.

---

### Filters / segments
- **Month/Year**
- **Region**
- **Segment**
- **Category / Sub-category** *(as available in the dataset)*

---

### Dashboard pages

#### Page 1 — Executive Summary
- Bottom 10 categories list (by sales)
- MoM Sales % Change for those categories
- Profit Margin % for those categories
- Slicers: Month/Year, Region, Segment

#### Page 2 — Drivers
- Region × Category matrix: Sales, MoM %, Profit Margin %
- Discount vs Profit Margin view *(and optionally Discount vs Sales)* to examine trade-offs

#### Page 3 — Customers *(optional; only if supported by the dataset)*
- Monthly Repeat Purchase Rate by segment/region
- Customer count trend (total customers per month)

This page structure supports the decision: **where to promote, how much discount to apply, and what happens to margin and customer behaviour.**

---

### Data checks (minimum)
- Date coverage is sufficient to compute MoM comparisons
- Duplicate order lines flagged (e.g., duplicate combinations of Order ID + Product)
- Missing values checked for key fields (Sales, Profit, Order Date)
- Negative profit rows flagged (not removed by default)
- Outliers flagged for sensitivity review
- Order status / returns checked **only if available** in the dataset (often not present in Superstore)

---

### Hypotheses (3–5)
- Higher average discount in a category is associated with lower profit margin (trade-off risk).
- Bottom categories’ low sales performance is concentrated in specific regions rather than being uniform across all regions.
- Bottom categories have a lower repeat purchase rate than other categories (demand issue vs price issue).
- Some bottom categories exhibit high sales volatility (seasonality), which can make them appear “unpopular.”
- Discount effectiveness differs by customer segment (some segments respond more than others).