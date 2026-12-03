# Retail Sales Analysis | SQL Server

## Project overview
This SQL portfolio project analyzes a fictional retail business using customer, product, order and order-item data. It answers practical business questions about revenue, customer behavior, product performance and sales channels.

**Dataset notice:** All data is synthetic and created for learning and portfolio demonstration. It does not represent a real company or real customers.

## Business objective
Understand revenue from completed orders, identify high-performing products and categories, compare cities and sales channels, and explore customer purchasing behavior.

## Tools and SQL skills
- Microsoft SQL Server / SSMS
- Relational table design, primary keys and foreign keys
- SELECT, filtering, sorting and aggregation
- INNER JOIN and LEFT JOIN
- CASE expressions, subqueries and EXISTS
- CTEs and window functions (DENSE_RANK, ROW_NUMBER, LAG)
- Date functions, KPI calculations and data-quality checks

## Repository structure
```text
Dataset/
  customers.csv
  products.csv
  orders.csv
  order_items.csv
SQL_Scripts/
  01_Create_Database_and_Tables.sql
  02_Data_Import_and_Validation.sql
  03_Data_Exploration_and_Quality_Checks.sql
  04_Business_Analysis.sql
  05_Advanced_SQL_Analysis.sql
Documentation/
  Business_Questions.md
  Data_Dictionary.md
README.md
```

## Dataset
| File | Grain | Description |
|---|---|---|
| customers.csv | One row per customer | Customer name, city, segment and signup date |
| products.csv | One row per product | Product name, category and list price |
| orders.csv | One row per order | Customer, order date, status and sales channel |
| order_items.csv | One row per order line | Product, quantity, selling price and discount |

The data covers orders dated in calendar year 2025. Tables are related through CustomerID, OrderID and ProductID.

## How to run
1. Open SQL Server Management Studio (SSMS).
2. Execute `01_Create_Database_and_Tables.sql` to create the database and tables.
3. Import the CSV files into their matching tables using SSMS Import Flat File / Import Data. Load Customers and Products first, then Orders, then OrderItems. Map columns to the existing tables.
4. Run `02_Data_Import_and_Validation.sql` and verify row counts and relationships.
5. Run `03_Data_Exploration_and_Quality_Checks.sql`.
6. Execute `04_Business_Analysis.sql` and `05_Advanced_SQL_Analysis.sql`.

## Revenue logic and assumptions
- Net line sales = `Quantity * UnitPrice * (1 - DiscountPct)`.
- Revenue KPIs include only orders with `OrderStatus = 'Completed'`.
- Average order value = net revenue divided by distinct completed orders.
- Discounts are decimals; `0.10` represents 10%.
- Shipping, tax, cost and profit data are not included, so profit and margin are not calculated.

## Business questions
The scripts explore overall sales KPIs, monthly revenue trends, top categories/products/customers, city and channel performance, customer segments, unsold products, month-over-month growth, repeat customers and monthly top products. See `Documentation/Business_Questions.md` for the detailed list.

## Results and insights
Add verified findings here after running the SQL scripts. Include the metric, relevant period or segment, and the potential business implication. Do not add assumed results.

## Future improvements
- Build a Power BI or Tableau dashboard from the SQL outputs.
- Add returns and cost data to analyze net sales and profitability.
- Add customer cohort and retention analysis.
- Compare year-over-year performance when prior-year data is available.

---
Created as a learning and portfolio project using synthetic data.