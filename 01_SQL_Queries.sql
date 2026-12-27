-- Database: PostgreSQL | Source: Year_2009-2010, Year_2010-2011 | Output: IKEA_SQL_cleaned_data

SELECT COUNT(*) FROM "Year_2009-2010";
SELECT COUNT(*) FROM "Year_2010-2011";

-- Combine both years
CREATE TABLE tables_combined AS

SELECT *, '2009-2010' AS "SourceSheet"
FROM "Year_2009-2010"

UNION ALL

SELECT *, '2010-2011' AS "SourceSheet"
FROM "Year_2010-2011";


-- Check total number of rows
SELECT COUNT(*) AS total_rows
FROM tables_combined;

-- Preview the data
SELECT *
FROM tables_combined
LIMIT 10;


-- Check 1: Missing Customer IDs
SELECT COUNT(*) AS missing_customer_id
FROM tables_combined
WHERE "Customer_ID" IS NULL;

-- Check 2: Negative or Zero Quantity
SELECT COUNT(*) AS negative_qty
FROM tables_combined
WHERE "Quantity" <= 0;

-- Check 3: Missing Descriptions
SELECT COUNT(*) AS missing_description
FROM tables_combined
WHERE "Description" IS NULL;

-- Check 4: Exact Duplicate Rows
SELECT "Invoice", "StockCode", "Description", "Quantity", "InvoiceDate", "Price", "Customer_ID", "Country",
    COUNT(*) AS exact_dupe_count
FROM tables_combined
GROUP BY "Invoice", "StockCode", "Description", "Quantity", "InvoiceDate", "Price", "Customer_ID", "Country"
HAVING COUNT(*) > 1;


-- Remove exact duplicates and create the final cleaned table
CREATE TABLE "IKEA_SQL_cleaned_data" AS
WITH Deduped AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY "Invoice", "StockCode", "Description", "Quantity", "InvoiceDate", "Price", "Customer_ID", "Country"
            ORDER BY "SourceSheet"
        ) AS "RowNum"
    FROM tables_combined
)
SELECT "Invoice", "StockCode", "Description", "Quantity", "InvoiceDate", "Price", "Customer_ID", "Country", "SourceSheet"
FROM Deduped
WHERE "RowNum" = 1;


-- View the final cleaned table
SELECT * FROM "IKEA_SQL_cleaned_data";

SELECT COUNT(*) AS total_rows
FROM "IKEA_SQL_cleaned_data";
