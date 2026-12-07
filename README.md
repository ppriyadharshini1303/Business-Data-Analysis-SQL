# Business Data Analysis Using SQL

## Project Overview
This project focuses on analyzing business sales data using SQL and MySQL Workbench. The objective is to understand sales performance, customer purchasing behavior, product performance, and monthly revenue through SQL queries.

## Project Objectives
- Analyze total business revenue.
- Identify top-spending customers.
- Find the best-selling products.
- Analyze revenue by product category.
- Understand monthly sales performance.
- Calculate customer order frequency.

## Technologies Used
- MySQL
- MySQL Workbench
- SQL

## Database Structure
The project contains four tables:

1. **Customers** – Stores customer details such as ID, name, email, and city.
2. **Products** – Stores product details such as ID, name, category, and price.
3. **Orders** – Stores order IDs, customer IDs, and order dates.
4. **Order_Items** – Stores product details, quantities, and unit prices for each order.

## SQL Concepts Used
- CREATE DATABASE and CREATE TABLE
- INSERT INTO
- SELECT and WHERE
- ORDER BY and GROUP BY
- Aggregate Functions: SUM, AVG, COUNT, MAX, MIN
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Date functions
- Business data analysis

## Business Analysis and Key Findings

- **Total Revenue:** ₹250,300
- **Top Spending Customer:** Arun Kumar – ₹60,800
- **Best-Selling Product:** Mouse – 6 units
- **Highest Revenue Category:** Electronics – ₹200,000
- **Highest Revenue Month:** March 2026 – ₹132,400

## Project Folder Structure

```text
Business-Data-Analysis-SQL/
│
├── dataset/
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_data.sql
│   ├── 04_basic_queries.sql
│   ├── 05_aggregate_functions.sql
│   ├── 06_joins.sql
│   └── 07_business_analysis.sql
│
└── README.md
```

## How to Run This Project

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your database server.
3. Execute `01_create_database.sql`.
4. Execute `02_create_tables.sql`.
5. Execute `03_insert_data.sql`.
6. Run the remaining SQL files to explore the analysis.

## Conclusion
This project helped me develop practical SQL skills by analyzing business sales data. It provided hands-on experience with database creation, data insertion, aggregate functions, joins, and business analysis.
