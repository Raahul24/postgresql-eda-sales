-- =====================================================
-- Step 4: Measures Exploration (Big Numbers)
-- =====================================================
-- Calculate high-level Key Performance Indicators (KPIs)

-- Summary Report: Big Numbers
SELECT 
    SUM(sales_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    AVG(sales_amount) AS avg_order_value,
    MAX(sales_amount) AS max_order_value,
    MIN(sales_amount) AS min_order_value
FROM sales;

-- Distinct customer and product counts
SELECT 
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT product_id) AS unique_products
FROM sales;

-- Revenue statistics
SELECT 
    ROUND(AVG(sales_amount), 2) AS avg_revenue,
    ROUND(STDDEV(sales_amount), 2) AS stddev_revenue,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY sales_amount) AS median_revenue
FROM sales;
