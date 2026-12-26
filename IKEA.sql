create database EcommerceCustomerAnalytics

SELECT COUNT(*) AS Rows_2009_2010 from [dbo].[Year 2009-2010];
SELECT COUNT(*) AS Rows_2010_2011 from [dbo].[Year 2010-2011];

--Combine both years and convert types safely
SELECT 
	Invoice, Stockcode, Description, Quantity,
	COALESCE(
		TRY_CONVERT(datetime2, InvoiceDate,120),
		TRY_CONVERT(datetime2, InvoiceDate,105)
		) as InvoiceDate,

		TRY_CONVERT(decimal(10,2), Price) AS Price,
		Customer_id, Country, '2009-2010' AS SourceSheet
INTO dbo.RetailCombined
FROM [Year 2009-2010]

UNION ALL
SELECT 
	Invoice, Stockcode, Description, Quantity,
	COALESCE(
		TRY_CONVERT(datetime2, InvoiceDate,120),
		TRY_CONVERT(datetime2, InvoiceDate,105)
		) as InvoiceDate,

		TRY_CONVERT(decimal(10,2), Price) AS Price,
		Customer_id, Country, '2010-2011' AS SourceSheet
FROM [Year 2010-2011];

SELECT COUNT(*) as Total_Rows from RetailCombined;
SELECT COUNT(*) as Failed_Dates from RetailCombined where InvoiceDate is NULL;
SELECT COUNT(*) as Failed_Prices from RetailCombined where Price is NULL;

--Check 1: Missing Customer ID
SELECT COUNT(*) AS Missing_Customer_ID
from RetailCombined where Customer_ID is null;

--Check 2: Missing Description
SELECT COUNT(*) AS Missing_Description
from RetailCombined where Description is NULL;

--CHECK 3: Negative or Zero Quantity
SELECT COUNT(*) as Negative_Qty
from RetailCombined where Quantity<=0;

--Exact Duplicate Rows
Select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country,
COUNT(*) as ExactDupeCount
from RetailCombined
Group by Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
Having COUNT(*) > 1;

--DEDUPLICATE AND PRODUCE THE FINAL CLEANED TABLE
With Deduped as (
	Select *,
		ROW_NUMBER() OVER (
		Partition by Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
		Order by (SELECT NULL)
		) AS RowNum
	From RetailCombined
)
Select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
into RetailCleaned
from Deduped
WHERE RowNum = 1;

