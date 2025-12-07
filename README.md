# Exploratory Data Analysis in PostgreSQL

A comprehensive EDA performed using PostgreSQL on a real-world sales dataset, demonstrating robust SQL proficiency for data analytics.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=amazon-dynamodb&logoColor=white)
![DataCamp](https://img.shields.io/badge/DataCamp-03EF62?style=for-the-badge&logo=datacamp&logoColor=black)

---

## 🎓 DataCamp DataLab

This project was built using **DataCamp DataLab**.

🔗 **[View Interactive Notebook](https://www.datacamp.com/datalab/w/cecdde93-a091-4491-9683-d9e76d7aa13d/edit)**

---

## 📖 Project Overview

This project moves beyond raw data to systematically leverage SQL for:
- 🔍 **Uncovering critical business insights**
- 📊 **Identifying underlying patterns**
- 📈 **Establishing key performance benchmarks**

Through a structured **6-step analytical roadmap**, this initiative demonstrates how foundational SQL skills can drive significant analytical value.

---

## 📁 Dataset Structure

The analysis uses three interconnected tables:

### Sales.csv (Fact Table)
| Column | Description |
|--------|-------------|
| `order_id` | Unique transaction ID |
| `customer_id` | Link to customers |
| `product_id` | Link to products |
| `sales_amount` | Revenue per sale |
| `quantity` | Items sold |
| `order_date` | Transaction date |

### Customers.csv (Dimension Table)
| Column | Description |
|--------|-------------|
| `customer_id` | Unique customer ID |
| `name` | Customer name |
| `country` | Customer location |

### Products.csv (Dimension Table)
| Column | Description |
|--------|-------------|
| `product_id` | Unique product ID |
| `product_name` | Product name |
| `category` | Product category |

---

## 🗺️ Project Workflow

### Step 1: Database Exploration
```sql
-- Inspect schema using information_schema
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public';
```
- List all tables and column structures
- Verify data types
- Identify primary/foreign key relationships

---

### Step 2: Dimensions Exploration
```sql
-- Identify unique values in dimensions
SELECT DISTINCT country FROM customers;
SELECT DISTINCT category FROM products;

-- Analyze cardinality
SELECT COUNT(DISTINCT country) AS unique_countries
FROM customers;
```
- Use `SELECT DISTINCT` for unique categories
- Understand data granularity

---

### Step 3: Date Exploration
```sql
-- Determine time span
SELECT 
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order,
    MAX(order_date) - MIN(order_date) AS total_days
FROM sales;
```
- Find MIN/MAX of order dates
- Calculate sales history duration

---

### Step 4: Measures Exploration (Big Numbers)
```sql
-- High-level KPIs
SELECT 
    SUM(sales_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    AVG(sales_amount) AS avg_order_value,
    SUM(quantity) AS total_units_sold
FROM sales;
```
- Calculate aggregate KPIs
- Generate "Big Numbers" summary report

---

### Step 5: Magnitude Analysis
```sql
-- Sales by Country
SELECT 
    c.country,
    COUNT(*) AS orders,
    SUM(s.sales_amount) AS revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.country
ORDER BY revenue DESC;

-- Sales by Product Category
SELECT 
    p.category,
    COUNT(*) AS orders,
    SUM(s.sales_amount) AS revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;
```
- Break down aggregates using `GROUP BY`
- Perform `JOIN` operations for segmentation

---

### Step 6: Ranking Analysis
```sql
-- Top 10 Customers by Sales
SELECT 
    c.name,
    SUM(s.sales_amount) AS total_spent
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 10;

-- Top Product per Category (Window Function)
SELECT * FROM (
    SELECT 
        p.category,
        p.product_name,
        SUM(s.sales_amount) AS revenue,
        RANK() OVER (PARTITION BY p.category ORDER BY SUM(s.sales_amount) DESC) AS rank
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY p.category, p.product_name
) ranked
WHERE rank = 1;
```
- Use `ORDER BY` and `LIMIT` for top/bottom performers
- Apply Window Functions (`RANK()`, `ROW_NUMBER()`) for advanced rankings

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| PostgreSQL | Database & Query Engine |
| DataCamp DataLab | Development Environment |
| SQL | Data Manipulation & Analysis |

---

## 📊 Key Insights Generated

Through this analysis, we can answer:
- 💰 What is the total revenue and order volume?
- 🌍 Which countries generate the most sales?
- 📦 What product categories drive revenue?
- 👤 Who are the top customers?
- 📅 What are the temporal trends?

---

## 🚀 Getting Started

### Option 1: DataCamp DataLab
1. Visit the [Interactive Notebook](https://www.datacamp.com/datalab/w/cecdde93-a091-4491-9683-d9e76d7aa13d/edit)
2. Run the SQL cells sequentially

### Option 2: Local PostgreSQL
1. Install PostgreSQL
2. Create database: `CREATE DATABASE sales_eda;`
3. Import CSV files
4. Run the SQL queries from this repository

---

## 📁 Repository Contents

```
postgresql-eda-sales/
├── README.md              # This file
├── queries/
│   ├── 01_database_exploration.sql
│   ├── 02_dimensions_exploration.sql
│   ├── 03_date_exploration.sql
│   ├── 04_measures_kpis.sql
│   ├── 05_magnitude_analysis.sql
│   └── 06_ranking_analysis.sql
└── .gitignore
```

---

## 📄 License

This project is for educational and analytical purposes.

---

## 👤 Author

Created with PostgreSQL & DataCamp DataLab | December 2024
