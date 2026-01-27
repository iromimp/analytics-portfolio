Examine transaction data – look for inconsistencies, missing data across the data set, outliers, correctly identified category items, numeric data across all tables. If you determine any anomalies make the necessary changes in the dataset and save it. Having clean data will help when it comes to your analysis.



Examine customer data – check for similar issues in the customer data, look for nulls and when you are happy merge the transaction and customer data together so it’s ready for the analysis ensuring you save your files along the way.



Data analysis and customer segments – in your analysis make sure you define the metrics – look at total sales, drivers of sales, where the highest sales are coming from etc. Explore the data, create charts and graphs as well as noting any interesting trends and/or insights you find. These will all form part of our report to Julia.



Deep dive into customer segments – define your recommendation from your insights, determine which segments we should be targeting, if packet sizes are relative and form an overall conclusion based on your analysis.



## Project 02 — Problem Framing (Quantium’s retail analytics)

### 1\) Decision/Goal;

Present a strategic recommendation to use for the upcoming category review to feed into the supermarket’s strategic plan for the chip category in the next half year

### 2\) User

Category Manager who wants to better understand the types of customers who purchase chips and their purchasing behaviour within the region..

### 3\) High level data checks

* Creating and interpreting high-level summaries of the data
* Finding outliers and removing these (if applicable)
* Checking data formats and correcting (if applicable)



### 4\) Unit of analysis (grain)

* **Raw grain:** order line (or order, depending on the dataset structure)
* **Reporting grain:** monthly aggregates by **region**, **customer segment**, and **category**

### 5\) Levers

Discount level by category/region to increase sales while protecting margin.

### 6\) Constraints

* Discount is **observational** (no controlled experiment), so causal impact cannot be confirmed.
* Dataset may include unclear/unused fields; discount already applied must be treated as the **current state**, not a controlled test.

### 7\) Risks

* Seasonality may shift category demand and affect month-to-month comparisons.
* Discounts can dilute profit margin if not targeted appropriately.

Correlation between discount and sales does not prove discount **caused** the sales lift (potential confounding factors).

