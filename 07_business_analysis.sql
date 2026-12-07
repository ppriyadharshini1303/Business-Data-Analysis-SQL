-- Project: Business Data Analysis Using SQL
-- Step 7: Business Data Analysis

USE Business_Sales;

-- 1. Calculate total business revenue
SELECT SUM(quantity * unit_price) AS total_revenue
FROM Order_Items;

-- 2. Find top 5 customers by spending
SELECT c.customer_name,
       SUM(oi.quantity * oi.unit_price) AS total_spending
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- 3. Find best-selling products
SELECT p.product_name,
       SUM(oi.quantity) AS total_quantity_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;

-- 4. Calculate revenue by category
SELECT p.category,
       SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 5. Calculate monthly revenue
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 6. Analyze customer order frequency
SELECT c.customer_name,
       COUNT(DISTINCT o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;