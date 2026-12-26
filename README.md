# IKEA-Gifting-Dataset-Analysis
An end-to-end data analytics project that turns 1.07 million raw transactions into insights on revenue, customer segments and churn, using SQL, Python and Power BI.

IKEA-themed case study built on the Online Retail II dataset (a UK-based online giftware retailer). It does not use IKEA data and is not affiliated with IKEA.

Overview

Business questions

Which customers bring the most revenue?
Which customers have stopped buying?
When do sales peak, and which countries and products lead?

Workflow: Raw data → SQL cleaning (MSSQL) → Python analysis and RFM (Jupyter) → Power BI dashboard → Project report → Presentation (Gamma)

Dataset
Item	Details
Source	Online Retail II
Period	December 2009 to December 2011
Size	1,067,371 raw rows; 779,495 after cleaning
Raw fields	Invoice, Stock Code, Description, Quantity, Invoice Date, Price, Customer ID, Country
Derived fields	Revenue, Invoice Month, Recency, Frequency, Monetary, RFM scores, Segment, Churn status

Cleaning steps: removed exact duplicates, rows without a Customer ID, and rows with zero or negative quantity (returns and cancellations).

Tools
Tool	Used for
MSSQL	Combining both years, type conversion, quality checks, deduplication
Jupyter Notebook (Pandas)	Filtering, feature engineering, RFM segmentation, churn flag
Power BI	Interactive two-page dashboard
Gamma	Project presentation
Dashboard

Slicers: Year, Quarter, Month, Country, Segment and Churn Status.

Page 1: Business Overview (revenue, customers, churn and segment performance)

Business Overview dashboard

Page 2: RFM Analysis (segment and country performance, churn trends)

RFM Analysis dashboard

Results
Total Revenue	Customers	Orders	Avg. Customer Value	Churn Rate
£17.4M	5,881	36,975	£2,954	50.9%

Churned = no purchase in more than 90 days.

Key insights

Champions are 22% of customers but bring 68% of revenue.
821 At-Risk customers, worth £1.59M in past revenue, have stopped buying.
Sales peak from September to November in both years.
The UK contributes 82.8% of revenue, a heavy dependence on one market.

Recommendations

Reward Champions with early access and exclusive offers.
Run personalised win-back campaigns for At-Risk customers.
Encourage New customers to make repeat purchases.
Plan stock and marketing before the September to November peak.
Grow sales in EIRE, the Netherlands, Germany and France.
Project Files
File	Description
IKEA.sql	SQL cleaning script
IKEA_Analysis.ipynb	Python analysis notebook
IKEACustomerAnalytics.pbix	Power BI dashboard
IKEA_Customer_Analytics_Project_Report.pdf	Project report
IKEA_Presentation.pptx	Presentation
How to Run

Requirements: MS SQL Server with SSMS, Python 3 with Jupyter and Pandas, and Power BI Desktop.

Get the data: download the Online Retail II dataset (both yearly sheets).
Set up SQL: create a database named EcommerceCustomerAnalytics and import the sheets as tables Year 2009-2010 and Year 2010-2011.
Clean: run IKEA.sql inside that database (skip the create database line). It creates the RetailCleaned table.
Analyse: export RetailCleaned as a CSV, open the notebook, update the file path and run all cells.
Visualise: open the .pbix file in Power BI Desktop. To refresh, point the data source to your own output file.


Just want to look? See the screenshots above or open the project report.
