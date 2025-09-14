-- ===============================================
-- 1. Create Database & Table
-- ===============================================
CREATE DATABASE sales_performance;
USE sales_performance;

CREATE TABLE sales (
	opportunity_id		VARCHAR(10) PRIMARY KEY,
    manager				VARCHAR(50),
    product				VARCHAR(50),
    deal_stage			VARCHAR(20),
    engage_date			DATE,
    close_date			DATE,
    close_value			INT
);

-- Preview data
SELECT * FROM sales;

-- Count total rows
SELECT COUNT(*) AS total_records FROM sales;


-- ===============================================
-- 2. Basic Exploration
-- ===============================================

-- How many managers and who are they?
SELECT COUNT(DISTINCT manager) AS total_managers FROM sales;
SELECT DISTINCT manager FROM sales;

-- How many products and what are they?
SELECT COUNT(DISTINCT product) AS total_products FROM sales;
SELECT DISTINCT product FROM sales;

-- What are the deal stage categories?
SELECT DISTINCT deal_stage FROM sales;

-- Range of engage dates
SELECT
	MIN(engage_date) AS min_engage_date,
    MAX(engage_date) AS max_engage_date
FROM sales;

-- Range of close dates
SELECT
	MIN(close_date) AS min_close_date,
    MAX(close_date) AS max_close_date
FROM sales;


-- ===============================================
-- 3. Feature Engineering
-- ===============================================

-- Add sales cycle column (difference in days between engage and close)
ALTER TABLE sales
ADD COLUMN sales_cycle INT;

UPDATE sales
SET sales_cycle = DATEDIFF(close_date, engage_date);

SELECT * FROM sales;

-- Add sales cycle category column
ALTER TABLE sales
ADD COLUMN sales_cycle_category VARCHAR(50);

UPDATE sales
SET sales_cycle_category = CASE
    WHEN sales_cycle <= 30 THEN 'Fast Cycle'
    WHEN sales_cycle BETWEEN 31 AND 60 THEN 'Medium Cycle'
    WHEN sales_cycle > 60 THEN 'Long Cycle'
    ELSE 'No Data'
END;

SELECT * FROM sales;

-- Add close value category column
ALTER TABLE sales
ADD COLUMN close_value_category VARCHAR(50);

UPDATE sales
SET close_value_category = CASE 
	WHEN close_value > 0 AND close_value <= 5000 THEN 'Small Deals'
    WHEN close_value > 5000 AND close_value <= 15000 THEN 'Medium Deals'
    WHEN close_value > 15000 THEN 'Big Deals'
    ELSE 'No Deal'
END;


-- ===============================================
-- 4. Exploratory Data Analysis (EDA)
-- ===============================================

-- Total transactions and total revenue
SELECT 
	COUNT(*) AS total_deals,
    SUM(close_value) AS total_revenue
FROM sales;

-- Deal size analysis: Revenue by deal size
SELECT
	close_value_category,
    SUM(close_value) AS total_revenue
FROM sales
WHERE deal_stage = 'Won'
GROUP BY close_value_category;

-- Deal size analysis: Transactions by deal size
SELECT
	close_value_category,
    COUNT(*) AS total_transactions
FROM sales
WHERE deal_stage = 'Won'
GROUP BY close_value_category;

-- Distribution of deals by sales cycle
SELECT
	sales_cycle_category,
    COUNT(*) AS total_transactions
FROM sales
GROUP BY sales_cycle_category;

-- Revenue by sales cycle
SELECT
	sales_cycle_category,
    SUM(close_value) AS total_revenue
FROM sales
GROUP BY sales_cycle_category;

-- Deal size distribution by sales cycle
SELECT
	sales_cycle_category,
    close_value_category,
    COUNT(*) AS total_transactions
FROM sales
WHERE close_value_category IN ('Small Deals','Medium Deals','Big Deals')
GROUP BY sales_cycle_category, close_value_category
ORDER BY sales_cycle_category ASC;

-- Product vs. sales cycle (only won deals)
SELECT
	product,
	sales_cycle_category,
    COUNT(*) AS total_transactions
FROM sales
WHERE deal_stage = 'Won'
GROUP BY product, sales_cycle_category
ORDER BY product ASC;


-- ===============================================
-- 5. Manager Performance Analysis
-- ===============================================

-- Deal size distribution by manager
SELECT
	manager,
    close_value_category,
    COUNT(*) AS total_transactions
FROM sales
WHERE close_value_category IN ('Small Deals','Medium Deals','Big Deals')
GROUP BY manager, close_value_category
ORDER BY manager ASC;

-- Revenue by manager
SELECT
	manager,
    SUM(close_value) AS total_revenue
FROM sales
GROUP BY manager;

-- Closing rate by manager
SELECT
	manager,
	ROUND(
		COUNT(CASE WHEN deal_stage = 'Won' THEN 1 END) /
        COUNT(CASE WHEN deal_stage IN ('Won','Lost') THEN 1 END) * 100
	) AS closing_rate
FROM sales
GROUP BY manager;

-- Average closing time by manager
SELECT
	manager,
	ROUND(AVG(sales_cycle)) AS average_sales_cycle
FROM sales
GROUP BY manager;

-- Sales cycle distribution by manager
SELECT
	manager,
    sales_cycle_category,
    COUNT(*) AS total_transactions
FROM sales
GROUP BY manager, sales_cycle_category
ORDER BY manager ASC;
