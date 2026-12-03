/*
Project: Retail Sales Analysis
Platform: Microsoft SQL Server
Run this script first to create the database and tables.
*/

IF DB_ID('RetailSalesAnalysis') IS NULL
    CREATE DATABASE RetailSalesAnalysis;
GO

USE RetailSalesAnalysis;
GO

DROP TABLE IF EXISTS dbo.OrderItems;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Products;
DROP TABLE IF EXISTS dbo.Customers;
GO

CREATE TABLE dbo.Customers (
    CustomerID       INT           NOT NULL PRIMARY KEY,
    CustomerName     VARCHAR(100)  NOT NULL,
    City             VARCHAR(50)   NOT NULL,
    CustomerSegment  VARCHAR(30)   NOT NULL,
    SignupDate       DATE          NOT NULL
);

CREATE TABLE dbo.Products (
    ProductID    VARCHAR(10)   NOT NULL PRIMARY KEY,
    ProductName  VARCHAR(100)  NOT NULL,
    Category     VARCHAR(50)   NOT NULL,
    UnitPrice    DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0)
);

CREATE TABLE dbo.Orders (
    OrderID       INT          NOT NULL PRIMARY KEY,
    CustomerID    INT          NOT NULL,
    OrderDate     DATE         NOT NULL,
    OrderStatus   VARCHAR(20)  NOT NULL,
    SalesChannel  VARCHAR(30)  NOT NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);

CREATE TABLE dbo.OrderItems (
    OrderItemID  INT           NOT NULL PRIMARY KEY,
    OrderID      INT           NOT NULL,
    ProductID    VARCHAR(10)   NOT NULL,
    Quantity     INT           NOT NULL CHECK (Quantity > 0),
    UnitPrice    DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    DiscountPct  DECIMAL(4,2)  NOT NULL CHECK (DiscountPct BETWEEN 0 AND 1),
    CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderItems_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID)
);
GO
