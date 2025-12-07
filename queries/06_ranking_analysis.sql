-- =====================================================
-- Step 6: Ranking Analysis
-- =====================================================
-- Identify top and bottom performers

-- Top 10 Customers by Total Sales
SELECT 
    c.name AS customer_name,
    c.country,
    COUNT(*) AS total_orders,
    SUM(s.sales_amount) AS total_spent
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name, c.country
ORDER BY total_spent DESC
LIMIT 10;

-- Top 10 Products by Revenue
SELECT 
    p.product_name,
    p.category,
    COUNT(*) AS times_sold,
    SUM(s.quantity) AS units_sold,
    SUM(s.sales_amount) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 10;

-- Bottom 5 Least-Sold Products
SELECT 
    p.product_name,
    p.category,
    COUNT(*) AS times_sold,
    SUM(s.sales_amount) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY times_sold ASC
LIMIT 5;

-- =====================================================
-- Advanced: Window Functions
-- =====================================================

-- Top Product within Each Category (RANK)
SELECT * FROM (
    SELECT 
        p.category,
        p.product_name,
        SUM(s.sales_amount) AS revenue,
        RANK() OVER (
            PARTITION BY p.category 
            ORDER BY SUM(s.sales_amount) DESC
        ) AS rank_in_category
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY p.category, p.product_name
) ranked
WHERE rank_in_category <= 3;

-- Customer Ranking with Percentile
SELECT 
    c.name,
    SUM(s.sales_amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(s.sales_amount) DESC) AS rank,
    NTILE(4) OVER (ORDER BY SUM(s.sales_amount) DESC) AS quartile
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- Running Total by Date
SELECT 
    order_date,
    sales_amount,
    SUM(sales_amount) OVER (ORDER BY order_date) AS running_total
FROM sales
ORDER BY order_date;
