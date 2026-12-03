USE RetailSalesAnalysis;
GO

-- 1. Rank products within each category by revenue.
WITH ProductRevenue AS (
    SELECT
        p.Category,
        p.ProductID,
        p.ProductName,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS NetRevenue
    FROM dbo.Products AS p
    JOIN dbo.OrderItems AS oi ON oi.ProductID = p.ProductID
    JOIN dbo.Orders AS o ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY p.Category, p.ProductID, p.ProductName
)
SELECT
    Category, ProductName,
    CAST(NetRevenue AS DECIMAL(12,2)) AS NetRevenue,
    DENSE_RANK() OVER (PARTITION BY Category ORDER BY NetRevenue DESC) AS CategoryRank
FROM ProductRevenue
ORDER BY Category, CategoryRank;

-- 2. Calculate month-over-month revenue change.
WITH MonthlyRevenue AS (
    SELECT
        DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS SalesMonth,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS NetRevenue
    FROM dbo.Orders AS o
    JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
),
RevenueWithPreviousMonth AS (
    SELECT
        SalesMonth,
        NetRevenue,
        LAG(NetRevenue) OVER (ORDER BY SalesMonth) AS PreviousMonthRevenue
    FROM MonthlyRevenue
)
SELECT
    SalesMonth,
    CAST(NetRevenue AS DECIMAL(12,2)) AS NetRevenue,
    CAST(PreviousMonthRevenue AS DECIMAL(12,2)) AS PreviousMonthRevenue,
    CAST(
        100.0 * (NetRevenue - PreviousMonthRevenue)
        / NULLIF(PreviousMonthRevenue, 0) AS DECIMAL(10,2)
    ) AS MoM_GrowthPct
FROM RevenueWithPreviousMonth
ORDER BY SalesMonth;

-- 3. Identify repeat customers (more than one completed order).
SELECT
    c.CustomerID,
    c.CustomerName,
    COUNT(DISTINCT o.OrderID) AS CompletedOrderCount,
    CAST(SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS DECIMAL(12,2)) AS LifetimeRevenue
FROM dbo.Customers AS c
JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(DISTINCT o.OrderID) > 1
ORDER BY LifetimeRevenue DESC;

-- 4. Show each customer's first and most recent completed order.
SELECT
    c.CustomerID,
    c.CustomerName,
    MIN(o.OrderDate) AS FirstCompletedOrderDate,
    MAX(o.OrderDate) AS LatestCompletedOrderDate,
    COUNT(DISTINCT o.OrderID) AS CompletedOrders
FROM dbo.Customers AS c
JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CustomerID, c.CustomerName
ORDER BY LatestCompletedOrderDate DESC;

-- 5. Find each month's highest-revenue product.
WITH MonthlyProductRevenue AS (
    SELECT
        DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS SalesMonth,
        p.ProductName,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct)) AS NetRevenue
    FROM dbo.Orders AS o
    JOIN dbo.OrderItems AS oi ON oi.OrderID = o.OrderID
    JOIN dbo.Products AS p ON p.ProductID = oi.ProductID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1), p.ProductName
),
RankedMonthlyProducts AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY SalesMonth ORDER BY NetRevenue DESC, ProductName
        ) AS RevenueRank
    FROM MonthlyProductRevenue
)
SELECT
    SalesMonth, ProductName,
    CAST(NetRevenue AS DECIMAL(12,2)) AS NetRevenue
FROM RankedMonthlyProducts
WHERE RevenueRank = 1
ORDER BY SalesMonth;
GO
