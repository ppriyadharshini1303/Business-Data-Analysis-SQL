-- Project: Business Data Analysis Using SQL
-- Step 6: SQL JOIN Operations

USE Business_Sales;

-- 1. INNER JOIN: Customers and Orders
SELECT c.customer_name, o.order_id, o.order_date
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- 2. LEFT JOIN: All customers and their orders
SELECT c.customer_name, o.order_id
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

-- 3. RIGHT JOIN: All orders and their customers
SELECT c.customer_name, o.order_id
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

-- 4. Join Products and Order Items
SELECT p.product_name, oi.quantity, oi.unit_price
FROM Products p
INNER JOIN Order_Items oi
ON p.product_id = oi.product_id;

-- 5. Join all four tables
SELECT c.customer_name,
       o.order_id,
       p.product_name,
       oi.quantity,
       oi.unit_price
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
INNER JOIN Order_Items oi
ON o.order_id = oi.order_id
INNER JOIN Products p
ON oi.product_id = p.product_id;

-- 6. Calculate customer-wise spending
SELECT c.customer_name,
       SUM(oi.quantity * oi.unit_price) AS total_spending
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;

-- 7. Calculate product-wise quantity sold
SELECT p.product_name,
       SUM(oi.quantity) AS total_quantity
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

-- 8. Calculate category-wise revenue
SELECT p.category,
       SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.category;