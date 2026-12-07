-- Project: Business Data Analysis Using SQL
-- Step 5: Aggregate Functions

USE Business_Sales;

-- 1. Calculate total revenue
SELECT SUM(quantity * unit_price) AS total_revenue
FROM Order_Items;

-- 2. Calculate average product price
SELECT AVG(price) AS average_price
FROM Products;

-- 3. Count total products
SELECT COUNT(*) AS total_products
FROM Products;

-- 4. Find highest product price
SELECT MAX(price) AS highest_price
FROM Products;

-- 5. Find lowest product price
SELECT MIN(price) AS lowest_price
FROM Products;

-- 6. Calculate total quantity sold
SELECT SUM(quantity) AS total_quantity_sold
FROM Order_Items;

-- 7. Calculate revenue by product category
SELECT p.category,
       SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.category;

-- 8. Calculate average product price by category
SELECT category,
       AVG(price) AS average_price
FROM Products
GROUP BY category;