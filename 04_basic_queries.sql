-- Project: Business Data Analysis Using SQL
-- Step 4: Basic SQL Queries

USE Business_Sales;

-- 1. Display all customers
SELECT * FROM Customers;

-- 2. Display all products
SELECT * FROM Products;

-- 3. Find customers from Chennai
SELECT *
FROM Customers
WHERE city = 'Chennai';

-- 4. Find products costing more than 5000
SELECT *
FROM Products
WHERE price > 5000;

-- 5. Display products in ascending order of price
SELECT *
FROM Products
ORDER BY price ASC;

-- 6. Display products in descending order of price
SELECT *
FROM Products
ORDER BY price DESC;

-- 7. Count total customers
SELECT COUNT(*) AS total_customers
FROM Customers;

-- 8. Count total orders
SELECT COUNT(*) AS total_orders
FROM Orders;