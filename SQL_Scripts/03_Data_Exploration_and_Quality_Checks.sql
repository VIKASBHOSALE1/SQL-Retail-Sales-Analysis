USE RetailSalesAnalysis;
GO

-- 1. Inspect sample records
SELECT TOP (10) * FROM dbo.Customers;
SELECT TOP (10) * FROM dbo.Products;
SELECT TOP (10) * FROM dbo.Orders;
SELECT TOP (10) * FROM dbo.OrderItems;

-- 2. Check table sizes
SELECT 'Customers' AS TableName, COUNT(*) AS TotalRows FROM dbo.Customers
UNION ALL SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL SELECT 'Orders', COUNT(*) FROM dbo.Orders
UNION ALL SELECT 'OrderItems', COUNT(*) FROM dbo.OrderItems;

-- 3. Check duplicate primary-key values (each query should return no rows)
SELECT CustomerID, COUNT(*) AS DuplicateCount
FROM dbo.Customers GROUP BY CustomerID HAVING COUNT(*) > 1;

SELECT OrderID, COUNT(*) AS DuplicateCount
FROM dbo.Orders GROUP BY OrderID HAVING COUNT(*) > 1;

-- 4. Check missing values in important columns
SELECT
    SUM(CASE WHEN CustomerName IS NULL OR LTRIM(RTRIM(CustomerName)) = '' THEN 1 ELSE 0 END) AS MissingCustomerNames,
    SUM(CASE WHEN City IS NULL OR LTRIM(RTRIM(City)) = '' THEN 1 ELSE 0 END) AS MissingCities
FROM dbo.Customers;

-- 5. Review valid business categories
SELECT DISTINCT OrderStatus FROM dbo.Orders ORDER BY OrderStatus;
SELECT DISTINCT SalesChannel FROM dbo.Orders ORDER BY SalesChannel;
SELECT DISTINCT Category FROM dbo.Products ORDER BY Category;
GO
