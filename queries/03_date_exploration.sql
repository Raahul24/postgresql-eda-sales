-- =====================================================
-- Step 3: Date Exploration
-- =====================================================
-- Analyze temporal aspects of the dataset

-- Determine the time span of the dataset
SELECT 
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order,
    MAX(order_date) - MIN(order_date) AS total_days
FROM sales;

-- Count of orders by year
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    COUNT(*) AS order_count
FROM sales
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY year;

-- Count of orders by month
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    COUNT(*) AS order_count
FROM sales
GROUP BY 
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY year, month;

-- Orders by day of week
SELECT 
    TO_CHAR(order_date, 'Day') AS day_of_week,
    EXTRACT(DOW FROM order_date) AS day_num,
    COUNT(*) AS order_count
FROM sales
GROUP BY 
    TO_CHAR(order_date, 'Day'),
    EXTRACT(DOW FROM order_date)
ORDER BY day_num;
