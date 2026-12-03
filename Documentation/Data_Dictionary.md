# Data Dictionary

## Customers
- CustomerID: Unique customer identifier (primary key).
- CustomerName: Customer display name.
- City: Customer city.
- CustomerSegment: Consumer, Corporate or Small Business.
- SignupDate: Date the customer registered.

## Products
- ProductID: Unique product identifier (primary key).
- ProductName: Product description.
- Category: Product category.
- UnitPrice: Reference/list price.

## Orders
- OrderID: Unique order identifier (primary key).
- CustomerID: Customer who placed the order (foreign key).
- OrderDate: Date the order was placed.
- OrderStatus: Completed, Shipped, Processing or Cancelled.
- SalesChannel: Online, Store or Mobile App.

## OrderItems
- OrderItemID: Unique order-line identifier (primary key).
- OrderID: Parent order (foreign key).
- ProductID: Product sold (foreign key).
- Quantity: Number of units on the line.
- UnitPrice: Unit selling price before discount.
- DiscountPct: Discount rate stored as a decimal between 0 and 1.
