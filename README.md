# UK-Retail-Data-Analysis Project
End-to-end retail analysis using MySQL and Power BI to identify peak shopping hours and top-performing products.

## Overview
This project analyzes transactional data from a UK-based retailer to drive business insights.

# 1. The Business Problem

**Goal**: Optimize operational efficiency and marketing ROI for a UK-based online retailer.

The business was facing "information overload"—they had thousands of transactions but didn't know:

When to engage customers (timing).

What products were driving the most value (inventory).

Who their most loyal customers were (retention). The objective was to transform raw logs into a schedule for marketing and a priority list for stock management.

# 2. The Type(s) of Data
I worked with Transactional Structured Data (OLTP).

**Format**: Relational data stored in MySQL.

**Volume**: ~500,000 rows (pre-cleaning).

**Dimensions**: Temporal (InvoiceDate), Categorical (Description, Country), Numerical (Quantity, UnitPrice), and Relational (CustomerID, InvoiceNo).

# 3. Collection, Cleaning, and Validation
This phase was critical due to the "messiness" of real-world retail exports.

Collection: Data was ingested into a MySQL environment from CSV source files.

**Cleaning**: * Filtering: Removed all transactions with InvoiceNo starting with "C" (Cancellations/Returns).

**Logic Check**: Excluded rows where Quantity or UnitPrice were less than or equal to zero to remove "bad data" or administrative adjustments.

**Segmentation**: Focused specifically on the 'United Kingdom' market to remove geographic noise for a targeted local strategy.

**Validation**: Used STR_TO_DATE with specific patterns (%e/%c/%Y %k:%i) to convert string-based timestamps into valid DATETIME objects, validating that no NULL values remained in time-sensitive columns.

# 4. Analytical Methods
I applied three main types of analysis:

**Descriptive Statistics**: Aggregated SUM and COUNT functions to rank top products by both volume and total revenue.

**Time-Series Trend Analysis**: Extracted and grouped data by Hour and Day of Week to identify peak transactional velocity.

**Market Basket Analysis**: Utilized Self-Joins in SQL to identify product affinity (products frequently co-purchased in the same InvoiceNo).

**Customer Segmentation**: Used DAX Modeling in Power BI to distinguish between "Guest Checkouts" and "Repeat Customers" based on unique ID frequency.

5. Outcome and Business Impact
**The Result**: A dynamic Power BI dashboard that provides a "Single Source of Truth" for the sales team.

Actionable Insights provided to the business:

**Marketing Timing**: Identified that 70% of orders occur between 10 AM and 4 PM. 
**Recommendation**: Reschedule automated email campaigns to 9:45 AM to maximize open rates and "top-of-mind" awareness.

**Inventory Bundling**: Discovered top-performing product pairs. 
**Recommendation**: Create "Frequently Bought Together" bundles on the website to increase Average Order Value (AOV).

**Staffing**: High Sunday/Monday volume suggested a need for increased customer support and warehouse picking staff at the start of the week.

**Peak Hours:** Most sales occur between 10 AM and 3 PM.

**Top Revenue:** High-value giftware drives 40% of total revenue.

**Customer Loyalty:** Identified repeat customer segments for targeted marketing.

## Tools Used
* **MySQL:** Data cleaning, date parsing, and repeat customer analysis.
* **Power BI:** Interactive visualization and DAX modeling.
* **DAX:** Created measures for Total Revenue, Repeat Customers, and AOV.
