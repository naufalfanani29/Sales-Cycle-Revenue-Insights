# 📊 Sales Performance Analysis with SQL

This project demonstrates how SQL can be used to perform **end-to-end analysis** on sales performance data.  
The goal is to provide actionable insights for business owners and managers, focusing on deal sizes, sales cycles, and manager performance.  

---

## 📂 Project Structure

The analysis is divided into the following sections:

1. **Database & Table Creation**  
   - Create a database `sales_performance` and table `sales`  
   - Define schema: `opportunity_id`, `manager`, `product`, `deal_stage`, `engage_date`, `close_date`, `close_value`  

2. **Basic Exploration**  
   - Count total rows  
   - List distinct managers and products  
   - Identify deal stages  
   - Check date ranges for `engage_date` and `close_date`  

3. **Feature Engineering**  
   - Create `sales_cycle` → number of days between engage and close  
   - Create `sales_cycle_category` → classify into **Fast**, **Medium**, or **Long Cycle**  
   - Create `close_value_category` → classify into **Small**, **Medium**, or **Big Deals**  

4. **Exploratory Data Analysis (EDA)**  
   - Total transactions and revenue  
   - Deal size analysis → revenue and transactions by deal size  
   - Sales cycle analysis → distribution and revenue by cycle  
   - Deal size distribution by sales cycle  
   - Product vs sales cycle (won deals only)  

5. **Manager Performance Analysis**  
   - Deal size distribution by manager  
   - Revenue by manager  
   - Closing rate by manager  
   - Average closing time by manager  
   - Sales cycle distribution by manager  

---

## 🧾 Study Cases

This SQL analysis is designed to answer real business questions:

### 1. Deal Size vs Revenue Contribution  
Analyze the contribution of Small, Medium, and Big Deals to total transactions and revenue to determine sales strategy priorities.  

### 2. Sales Cycle Dynamics  
Evaluate the distribution of transactions and revenue across Fast, Medium, and Long Cycles to measure sales process effectiveness.  

### 3. Deal Size vs Sales Cycle  
Identify the relationship between deal size and sales cycle length to see whether deal value affects closing speed.  

### 4. Product vs Sales Cycle  
Analyze the impact of product type or pricing on sales cycle duration to understand the factors that accelerate or slow down closing.  

### 5. Manager Performance Analysis  
Assess the performance of each sales manager based on deal size, revenue contribution, closing rate, and average sales cycle.  

---

## ⚙️ SQL Features Used

- **DDL & DML**: `CREATE TABLE`, `ALTER TABLE`, `UPDATE`  
- **Aggregate functions**: `COUNT()`, `SUM()`, `AVG()`, `ROUND()`  
- **Date function**: `DATEDIFF()` to calculate sales cycle duration  
- **CASE statements** for feature engineering  
- **GROUP BY** and **ORDER BY** for aggregations  
- **Filtering** with `WHERE` and `IN`  

---

## 📈 Next Steps

- Export query results and build dashboards in **Power BI / Tableau / Looker Studio**  
- Add **visual storytelling** for clearer communication to stakeholders  
- Extend analysis with profitability metrics (margin, discount impact, etc.)  

---

## 💡 Key Takeaways

This project demonstrates how SQL alone can provide deep insights into sales performance, including:  
- Contribution of different deal sizes to revenue  
- Impact of sales cycle length on transactions and revenue  
- Manager effectiveness in closing deals  

SQL serves as a powerful tool not only for querying data but also for **feature engineering** and **business analytics**.

---
