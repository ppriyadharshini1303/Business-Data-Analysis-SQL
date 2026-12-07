-- Project: Business Data Analysis Using SQL
-- Step 3: Insert Sample Data

USE Business_Sales;

-- Insert Customers
INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Bangalore'),
(3, 'Rahul Raj', 'rahul@gmail.com', 'Mumbai'),
(4, 'Sneha Devi', 'sneha@gmail.com', 'Chennai'),
(5, 'Karthik M', 'karthik@gmail.com', 'Hyderabad'),
(6, 'Divya S', 'divya@gmail.com', 'Bangalore'),
(7, 'Vijay Kumar', 'vijay@gmail.com', 'Mumbai'),
(8, 'Anitha R', 'anitha@gmail.com', 'Chennai');

-- Insert Products
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile Phone', 'Electronics', 20000),
(103, 'Headphones', 'Accessories', 1500),
(104, 'Keyboard', 'Accessories', 1000),
(105, 'Office Chair', 'Furniture', 7000),
(106, 'Desk', 'Furniture', 12000),
(107, 'Mouse', 'Accessories', 800),
(108, 'Monitor', 'Electronics', 15000);

-- Insert Orders
INSERT INTO Orders VALUES
(1001, 1, '2026-01-05'),
(1002, 2, '2026-01-10'),
(1003, 3, '2026-01-15'),
(1004, 1, '2026-02-02'),
(1005, 4, '2026-02-08'),
(1006, 5, '2026-02-15'),
(1007, 6, '2026-03-01'),
(1008, 7, '2026-03-05'),
(1009, 8, '2026-03-10'),
(1010, 2, '2026-03-15'),
(1011, 3, '2026-03-20'),
(1012, 5, '2026-03-25');

-- Insert Order Items
INSERT INTO Order_Items VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 103, 2, 1500),
(3, 1002, 102, 1, 20000),
(4, 1002, 107, 2, 800),
(5, 1003, 105, 1, 7000),
(6, 1004, 104, 2, 1000),
(7, 1004, 107, 1, 800),
(8, 1005, 108, 1, 15000),
(9, 1006, 106, 1, 12000),
(10, 1006, 103, 1, 1500),
(11, 1007, 102, 2, 20000),
(12, 1008, 101, 1, 55000),
(13, 1008, 107, 1, 800),
(14, 1009, 105, 2, 7000),
(15, 1010, 108, 1, 15000),
(16, 1011, 104, 3, 1000),
(17, 1012, 103, 2, 1500),
(18, 1012, 107, 2, 800);