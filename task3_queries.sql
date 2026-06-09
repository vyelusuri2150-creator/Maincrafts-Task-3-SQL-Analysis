-- =====================================
-- TASK 3 - SQL DATA ANALYSIS PROJECT
-- Maincrafts Technologies Internship
-- =====================================

USE task2;

-- 1. Total Orders Count

SELECT COUNT(*) AS Total_Orders
FROM orders;

-- 2. Total Customers Count

SELECT COUNT(*) AS Total_Customers
FROM customers;

-- 3. INNER JOIN Analysis

SELECT
    o.`Customer ID`,
    c.Customer_ID,
    c.Region,
    c.Segment
FROM orders o
INNER JOIN customers c
ON o.`Customer ID` = c.Customer_ID
LIMIT 10;

-- 4. Region-wise Profit Analysis

SELECT
    c.Region,
    SUM(o.Profit) AS Total_Profit
FROM orders o
INNER JOIN customers c
ON o.`Customer ID` = c.Customer_ID
GROUP BY c.Region
ORDER BY Total_Profit DESC;

-- 5. Customer Segmentation Analysis

SELECT
    c.Segment,
    COUNT(DISTINCT o.`Customer ID`) AS Total_Customers,
    ROUND(SUM(o.Sales), 2) AS Total_Sales,
    ROUND(SUM(o.Profit), 2) AS Total_Profit
FROM orders o
INNER JOIN customers c
ON o.`Customer ID` = c.Customer_ID
GROUP BY c.Segment
ORDER BY Total_Sales DESC;

-- 6. Category-wise Sales & Profit Analysis

SELECT
    o.Category,
    ROUND(SUM(o.Sales), 2) AS Total_Sales,
    ROUND(SUM(o.Profit), 2) AS Total_Profit,
    ROUND(AVG(o.Profit), 2) AS Avg_Profit
FROM orders o
GROUP BY o.Category
ORDER BY Total_Sales DESC;

-- 7. Top 10 Customers by Revenue

SELECT
    o.`Customer ID`,
    ROUND(SUM(o.Sales), 2) AS Total_Revenue
FROM orders o
GROUP BY o.`Customer ID`
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 8. Monthly Sales Trend Analysis

SELECT
    YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS Year,
    MONTH(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM orders
GROUP BY
    YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')),
    MONTH(STR_TO_DATE(`Order Date`, '%d-%m-%Y'))
ORDER BY Year, Month;

-- 9. High Value Orders Analysis

SELECT
    `Order ID`,
    `Customer ID`,
    Sales,
    Profit,
    CASE
        WHEN Sales > 1000 THEN 'High Value'
        ELSE 'Regular'
    END AS Order_Type
FROM orders
ORDER BY Sales DESC
LIMIT 20;