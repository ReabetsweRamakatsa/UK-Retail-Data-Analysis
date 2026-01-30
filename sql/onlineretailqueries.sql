-- View Creation (Cleaning & Transformation)
CREATE OR REPLACE VIEW cleaned_retail AS
SELECT 
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    UnitPrice,
    CustomerID,
    Country,
    -- Calculation: Total Sales
    ROUND((Quantity * UnitPrice), 2) AS TotalSales,
    -- Parsing the specific format: 12/1/2010 9:24
    STR_TO_DATE(InvoiceDate, '%e/%c/%Y %k:%i') AS CleanedDateTime,
    HOUR(STR_TO_DATE(InvoiceDate, '%e/%c/%Y %k:%i')) AS SalesHour,
    DAYNAME(STR_TO_DATE(InvoiceDate, '%e/%c/%Y %k:%i')) AS DayOfWeek,
    DAYOFWEEK(STR_TO_DATE(InvoiceDate, '%e/%c/%Y %k:%i')) AS DayNum
FROM onlineretail
WHERE Country = 'United Kingdom' 
  AND InvoiceNo NOT REGEXP '^[Cc]' -- Removes cancellations
  AND Quantity > 0                 -- Removes negative quantities
  AND UnitPrice > 0;               -- Removes bad/free entries
  
 -- Top 10 Bestselling Products (Volume)
 SELECT Description, SUM(Quantity) AS TotalQty
FROM cleaned_retail
GROUP BY Description
ORDER BY TotalQty DESC
LIMIT 10;

-- Top 10 Revenue Products (Value)
SELECT Description, ROUND(SUM(TotalSales), 2) AS TotalRevenue
FROM cleaned_retail
GROUP BY Description
ORDER BY TotalRevenue DESC
LIMIT 10;

-- Sales by Hour
SELECT SalesHour, ROUND(SUM(TotalSales), 2) AS HourlyRevenue
FROM cleaned_retail
GROUP BY SalesHour
ORDER BY SalesHour;

-- Sales by Day of Week
SELECT DayOfWeek, ROUND(SUM(TotalSales), 2) AS DailyRevenue
FROM cleaned_retail
GROUP BY DayNum, DayOfWeek
ORDER BY DayNum;

-- Products Bought Together
SELECT 
    a.Description AS Product_A, 
    b.Description AS Product_B, 
    COUNT(*) AS TimesBoughtTogether
FROM onlineretail a
JOIN onlineretail b ON a.InvoiceNo = b.InvoiceNo
WHERE a.StockCode < b.StockCode 
  AND a.Country = 'United Kingdom'
  AND a.InvoiceNo NOT REGEXP '^[Cc]'
GROUP BY Product_A, Product_B
ORDER BY TimesBoughtTogether DESC
LIMIT 10;

-- Repeat Customers
SELECT 
    CustomerID, 
    COUNT(DISTINCT InvoiceNo) AS OrderCount,
    ROUND(SUM(TotalSales), 2) AS LifeTimeValue
FROM cleaned_retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
HAVING OrderCount > 1
ORDER BY OrderCount DESC;