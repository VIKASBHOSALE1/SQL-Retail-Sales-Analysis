USE RetailSalesAnalysis;
GO

/*
Revenue definition used in this project:
Net line sales = Quantity * UnitPrice * (1 - DiscountPct)
Only orders with OrderStatus = 'Completed' are included in sales KPIs.
*/

-- Q1. What are the overall sales KPIs?
SELECT
    COUNT(DISTINCT o.OrderID) AS CompletedOrders,
    COUNT(DISTINCT o.CustomerID) AS PurchasingCustomers,
    SUM(oi.Quantity) AS UnitsSold,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS NetRevenue,
    CAST(
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct))
        / NULLIF(COUNT(DISTINCT o.OrderID), 0) AS DECIMAL(10,2)
    ) AS AverageOrderValue
FROM dbo.Orders AS o
INNER JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed';

-- Q2. What is the monthly revenue trend?
SELECT
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS NetRevenue
FROM dbo.Orders AS o
INNER JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
ORDER BY SalesYear, SalesMonth;

-- Q3. Which product categories generate the most revenue?
SELECT
    p.Category,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS NetRevenue,
    SUM(oi.Quantity) AS UnitsSold
FROM dbo.Orders AS o
JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
JOIN dbo.Products AS p ON p.ProductID = oi.ProductID
WHERE o.OrderStatus = 'Completed'
GROUP BY p.Category
ORDER BY NetRevenue DESC;

-- Q4. What are the top 10 products by revenue?
SELECT TOP (10)
    p.ProductID, p.ProductName, p.Category,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS NetRevenue
FROM dbo.Orders AS o
JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
JOIN dbo.Products AS p ON p.ProductID = oi.ProductID
WHERE o.OrderStatus = 'Completed'
GROUP BY p.ProductID, p.ProductName, p.Category
ORDER BY NetRevenue DESC;

-- Q5. Who are the top 10 customers by revenue?
SELECT TOP (10)
    c.CustomerID, c.CustomerName, c.City,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS CustomerRevenue
FROM dbo.Customers AS c
JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CustomerID, c.CustomerName, c.City
ORDER BY CustomerRevenue DESC;

-- Q6. How does revenue vary by sales channel?
SELECT
    o.SalesChannel,
    COUNT(DISTINCT o.OrderID) AS CompletedOrders,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS NetRevenue
FROM dbo.Orders AS o
JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY o.SalesChannel
ORDER BY NetRevenue DESC;

-- Q7. Which cities contribute the most revenue?
SELECT
    c.City,
    COUNT(DISTINCT o.OrderID) AS CompletedOrders,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS NetRevenue
FROM dbo.Customers AS c
JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.City
ORDER BY NetRevenue DESC;

-- Q8. Compare customer segments.
SELECT
    c.CustomerSegment,
    COUNT(DISTINCT c.CustomerID) AS Customers,
    COUNT(DISTINCT o.OrderID) AS CompletedOrders,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS NetRevenue
FROM dbo.Customers AS c
JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CustomerSegment
ORDER BY NetRevenue DESC;

-- Q9. What is the order-status distribution?
SELECT OrderStatus, COUNT(*) AS OrderCount
FROM dbo.Orders
GROUP BY OrderStatus
ORDER BY OrderCount DESC;

-- Q10. Which products have never been sold in a completed order?
SELECT p.ProductID, p.ProductName
FROM dbo.Products AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.OrderItems AS oi
    JOIN dbo.Orders AS o ON o.OrderID = oi.OrderID
    WHERE oi.ProductID = p.ProductID
      AND o.OrderStatus = 'Completed'
)
ORDER BY p.ProductName;
GO
