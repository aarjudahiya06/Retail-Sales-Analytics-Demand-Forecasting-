

-- RETAIL SALES ANALYTICS PROJECT
-- STEP 3: SQL ANALYSIS

-- 1. TOTAL SALES

SELECT
ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales;


-- 2. TOP 10 SELLING PRODUCTS

SELECT
Description AS Product,
SUM(Quantity) AS Total_Quantity,
ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Description
ORDER BY Total_Quantity DESC
LIMIT 10;


-- 3. COUNTRY WISE SALES

SELECT
Country,
ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Country
ORDER BY Total_Sales DESC;


-- 4. MONTHLY SALES

SELECT
STRFTIME('%Y-%m', InvoiceDate) AS Month,
ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM retail_sales
GROUP BY Month
ORDER BY Month;


-- 5. PRODUCT PERFORMANCE

SELECT
Description AS Product,
SUM(Quantity) AS Total_Quantity,
ROUND(SUM(Sales), 2) AS Revenue
FROM retail_sales
GROUP BY Description
ORDER BY Revenue DESC
LIMIT 10;


-- 6. AVERAGE ORDER VALUE

SELECT
ROUND(AVG(Order_Total), 2) AS Average_Order_Value
FROM (
    SELECT
    InvoiceNo,
    SUM(Sales) AS Order_Total
    FROM retail_sales
    GROUP BY InvoiceNo
);

