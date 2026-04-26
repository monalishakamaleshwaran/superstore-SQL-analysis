-- Step 1: Create Database
CREATE DATABASE sales_project;

-- Step 2: Use Database
USE sales_project;


CREATE TABLE superstore (
    row_id INT,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(150),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2)
);
SELECT COUNT(*) FROM superstore;
DROP TABLE IF EXISTS superstore_clean;

CREATE TABLE superstore_clean AS
SELECT * FROM superstore;

SELECT COUNT(*) FROM superstore_clean;

-- Step 3: Check data
SELECT * FROM superstore_clean LIMIT 10;

-- Step 4: Data Cleaning Checks

-- Null values check
SELECT * FROM superstore_clean 
WHERE sales IS NULL OR profit IS NULL;

-- Empty values check
SELECT * FROM superstore_clean 
WHERE `customer name` = '' OR `product name` = '';

-- Step 5: Analysis Queries

-- Total Sales
SELECT SUM(sales) AS total_sales FROM superstore_clean;

-- Total Profit
SELECT SUM(profit) AS total_profit FROM superstore_clean;

-- Region wise sales
SELECT region, SUM(sales) AS total_sales
FROM superstore_clean
GROUP BY region;

-- Category wise profit
SELECT category, SUM(profit) AS total_profit
FROM superstore_clean
GROUP BY category;

-- Top 10 customers
SELECT `customer name`, SUM(sales) AS customer_total_sales
FROM superstore_clean
GROUP BY `customer name`
ORDER BY customer_total_sales DESC
LIMIT 10;

-- Loss making products
SELECT `product name`, SUM(profit) AS total_profit
FROM superstore_clean
GROUP BY `product Name`
HAVING total_profit < 0
ORDER BY total_profit
LIMIT 5;

-- Discount vs Profit
SELECT discount, SUM(profit) AS total_profit
FROM superstore_clean
GROUP BY discount
ORDER BY discount;

-- Top 5 products by sales
SELECT `product name`, SUM(sales) AS total_sales
FROM superstore_clean
GROUP BY `product name`
ORDER BY total_sales DESC
LIMIT 5;