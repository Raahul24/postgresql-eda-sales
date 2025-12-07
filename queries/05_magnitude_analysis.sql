-- =====================================================
-- Step 5: Magnitude Analysis
-- =====================================================
-- Break down aggregate measures across different dimensions

-- Sales by Country
SELECT 
    c.country,
    COUNT(*) AS total_orders,
    SUM(s.quantity) AS total_units,
    SUM(s.sales_amount) AS total_revenue,
    ROUND(AVG(s.sales_amount), 2) AS avg_order_value
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.country
ORDER BY total_revenue DESC;

-- Sales by Product Category
SELECT 
    p.category,
    COUNT(*) AS total_orders,
    SUM(s.quantity) AS total_units,
    SUM(s.sales_amount) AS total_revenue,
    ROUND(AVG(s.sales_amount), 2) AS avg_order_value
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Monthly Sales Trend
SELECT 
    EXTRACT(YEAR FROM s.order_date) AS year,
    EXTRACT(MONTH FROM s.order_date) AS month,
    SUM(s.sales_amount) AS monthly_revenue,
    COUNT(*) AS order_count
FROM sales s
GROUP BY 
    EXTRACT(YEAR FROM s.order_date),
    EXTRACT(MONTH FROM s.order_date)
ORDER BY year, month;

-- Cross-tabulation: Country by Category
SELECT 
    c.country,
    p.category,
    SUM(s.sales_amount) AS revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.country, p.category
ORDER BY c.country, revenue DESC;
