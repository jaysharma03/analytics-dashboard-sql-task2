CREATE DATABASE sales_task2;
use sales_task2;
-- STEP 1 IMPORT BOTH TABLE INTO DATABASE
CREATE TABLE Orders (
    order_id VARCHAR(20),
    order_date DATE,
    ship_date DATE,
    customer_id VARCHAR(20),
    product_category VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2)
);
CREATE TABLE Customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    region VARCHAR(50),
    segment VARCHAR(50)
);
-- Performs INNER JOINS
SELECT 
   o.order_id,
   o.order_date,
   c.customer_name,
   c.region,
   o.product_category,
   o.sales,
   o.profit
FROM Orders o
INNER JOIN Customers c
ON o.customer_id = c.customer_id;
-- STEP 3 CALCULATE KPI USING SQL

-- Total Sales By Region
 SELECT c.region,
       SUM(o.sales) AS total_sales
 FROM Orders o
 INNER JOIN Customers c
 ON o.customer_id = c.customer_id
 GROUP BY c.region;
 
-- Profit Margin By Category
 SELECT product_category,
       SUM(profit) / SUM(sales)  AS profit_margin
 FROM Orders
 GROUP BY product_category;
 
-- Monthly Sales Trend
 SELECT 
    MONTH(order_date) AS month,
    SUM(sales) AS monthly_sales
 FROM Orders
 GROUP BY month
 ORDER BY month;

-- Top 5 Customer By Revenue
 SELECT 
    c.customer_name,
    SUM(o.sales) AS total_revenue
 FROM Orders o
 INNER JOIN Customers c
 ON o.customer_id = c.customer_id
 GROUP BY c.customer_name
 ORDER BY total_revenue DESC
 LIMIT 5;