-- E-Commerce Sales & Customer Analytics
-- Database: MySQL 8+
-- Profit is estimated at 30% of Sales because source CSV has no Profit column.

CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

CREATE TABLE ecommerce_sales (
    Order_ID INT PRIMARY KEY,
    Order_Date DATE,
    Customer_ID VARCHAR(20),
    City VARCHAR(50),
    Product VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(12,2),
    Discount_Percent DECIMAL(5,2),
    Sales DECIMAL(14,2),
    Payment_Method VARCHAR(50),
    Order_Status VARCHAR(30)
);

-- Import ecommerce_sales (1).csv into this table using MySQL Workbench.

-- 1. Overall business KPIs
SELECT COUNT(DISTINCT Order_ID) AS total_orders,
       SUM(Sales) AS total_sales,
       SUM(Quantity) AS total_quantity,
       COUNT(DISTINCT Customer_ID) AS unique_customers,
       AVG(Discount_Percent) AS average_discount,
       AVG(Sales) AS average_order_value
FROM ecommerce_sales;

-- 2. Estimated profit (30% assumption)
SELECT SUM(Sales) AS total_sales,
       SUM(Sales * 0.30) AS assumed_profit
FROM ecommerce_sales;

-- 3. Sales by city
SELECT City, SUM(Sales) AS total_sales
FROM ecommerce_sales
GROUP BY City
ORDER BY total_sales DESC;

-- 4. Sales by product category
SELECT Category, SUM(Sales) AS total_sales,
       AVG(Discount_Percent) AS average_discount
FROM ecommerce_sales
GROUP BY Category
ORDER BY total_sales DESC;

-- 5. Monthly sales and estimated profit
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS sales_month,
       SUM(Sales) AS total_sales,
       SUM(Sales * 0.30) AS assumed_profit
FROM ecommerce_sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY sales_month;

-- 6. Top 10 customers by revenue
SELECT Customer_ID, SUM(Sales) AS total_revenue,
       COUNT(Order_ID) AS total_orders
FROM ecommerce_sales
GROUP BY Customer_ID
ORDER BY total_revenue DESC
LIMIT 10;

-- 7. Order status summary
SELECT Order_Status, COUNT(*) AS order_count,
       SUM(Sales) AS sales_amount
FROM ecommerce_sales
GROUP BY Order_Status
ORDER BY order_count DESC;

-- 8. Payment method analysis
SELECT Payment_Method, COUNT(*) AS total_orders,
       SUM(Sales) AS total_sales
FROM ecommerce_sales
GROUP BY Payment_Method
ORDER BY total_sales DESC;

-- 9. Product performance
SELECT Product, SUM(Quantity) AS units_sold,
       SUM(Sales) AS total_sales
FROM ecommerce_sales
GROUP BY Product
ORDER BY total_sales DESC;

-- 10. Repeat customers (more than one order)
SELECT Customer_ID, COUNT(*) AS order_count,
       SUM(Sales) AS total_revenue
FROM ecommerce_sales
GROUP BY Customer_ID
HAVING COUNT(*) > 1
ORDER BY order_count DESC;
