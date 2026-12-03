/*
After running 01_Create_Database_and_Tables.sql:
1. In SSMS, right-click each table > Import Data (or use Tasks > Import Flat File).
2. Import the matching CSV into the matching dbo table:
   customers.csv   -> dbo.Customers
   products.csv    -> dbo.Products
   orders.csv      -> dbo.Orders
   order_items.csv -> dbo.OrderItems
3. Ensure column mappings and data types match the table definitions.
4. Import parent tables first: Customers, Products, Orders, then OrderItems.
5. Validate row counts with the checks below.
*/

USE RetailSalesAnalysis;
GO

SELECT 'Customers' AS TableName, COUNT(*) AS RowCount FROM dbo.Customers
UNION ALL SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL SELECT 'Orders', COUNT(*) FROM dbo.Orders
UNION ALL SELECT 'OrderItems', COUNT(*) FROM dbo.OrderItems;
GO

-- Referential-integrity checks: both queries should return zero rows.
SELECT o.OrderID
FROM dbo.Orders AS o
LEFT JOIN dbo.Customers AS c ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;

SELECT oi.OrderItemID
FROM dbo.OrderItems AS oi
LEFT JOIN dbo.Products AS p ON p.ProductID = oi.ProductID
WHERE p.ProductID IS NULL;
GO
