/* =========================================================
   Project: Sales Performance Analysis
   Database: sales_project_db
   Description: SQL queries for data cleaning, analysis,
                and business insights
   ========================================================= */

-- ---------------------------------------------------------
-- 1. Database Setup
-- ---------------------------------------------------------
CREATE DATABASE IF NOT EXISTS sales_project_db;
USE sales_project_db;

-- ---------------------------------------------------------
-- 2. Initial Data Exploration
-- ---------------------------------------------------------
SHOW TABLES;

SELECT COUNT(*) AS total_records
FROM sales_data;

DESCRIBE sales_data;

SELECT *
FROM sales_data
LIMIT 10;

-- ---------------------------------------------------------
-- 3. Data Cleaning (Order Date)
-- ---------------------------------------------------------

-- Add clean date column
ALTER TABLE sales_data
ADD COLUMN IF NOT EXISTS order_date_clean DATE;

-- Standardize date format
UPDATE sales_data
SET ORDERDATE = REPLACE(ORDERDATE, '-', '/');

-- Convert string date to DATE
UPDATE sales_data
SET order_date_clean = STR_TO_DATE(ORDERDATE, '%m/%d/%Y %H:%i');

-- Validate cleaned dates
SELECT ORDERDATE, order_date_clean
FROM sales_data
LIMIT 10;

-- ---------------------------------------------------------
-- 4. Core Business Metrics
-- ---------------------------------------------------------

-- Total Sales
SELECT ROUND(SUM(sales), 2) AS total_sales
FROM sales_data;

-- ---------------------------------------------------------
-- 5. Time Series Analysis
-- ---------------------------------------------------------

-- Monthly Sales Trend
SELECT 
    DATE_FORMAT(order_date_clean, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM sales_data
WHERE order_date_clean IS NOT NULL
GROUP BY month
ORDER BY month;

-- Yearly Sales Trend
SELECT 
    YEAR(order_date_clean) AS year,
    ROUND(SUM(sales), 2) AS yearly_sales
FROM sales_data
GROUP BY year
ORDER BY year;

-- ---------------------------------------------------------
-- 6. Product Performance
-- ---------------------------------------------------------

-- Top 5 Product Lines by Sales
SELECT 
    productline,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
GROUP BY productline
ORDER BY total_sales DESC
LIMIT 5;

-- ---------------------------------------------------------
-- 7. Customer Analysis
-- ---------------------------------------------------------

-- Top 5 Customers by Sales
SELECT 
    customername,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
GROUP BY customername
ORDER BY total_sales DESC
LIMIT 5;

-- ---------------------------------------------------------
-- 8. Market Performance
-- ---------------------------------------------------------

-- Country-wise Sales
SELECT 
    country,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
GROUP BY country
ORDER BY total_sales DESC;

-- Country & Deal Size Performance
SELECT 
    country,
    dealsize,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
GROUP BY country, dealsize
ORDER BY total_sales DESC;

-- ---------------------------------------------------------
-- 9. Deal Size Analysis
-- ---------------------------------------------------------

-- Sales Contribution by Deal Size
SELECT 
    dealsize,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
GROUP BY dealsize
ORDER BY total_sales DESC;
