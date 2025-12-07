-- =====================================================
-- Step 2: Dimensions Exploration
-- =====================================================
-- Analyze unique values and cardinality in dimension tables

-- Unique countries in customers table
SELECT DISTINCT country
FROM customers
ORDER BY country;

-- Count of unique countries (cardinality)
SELECT COUNT(DISTINCT country) AS unique_countries
FROM customers;

-- Unique product categories
SELECT DISTINCT category
FROM products
ORDER BY category;

-- Count of unique categories
SELECT COUNT(DISTINCT category) AS unique_categories
FROM products;

-- Customer distribution by country
SELECT 
    country,
    COUNT(*) AS customer_count
FROM customers
GROUP BY country
ORDER BY customer_count DESC;

-- Product distribution by category
SELECT 
    category,
    COUNT(*) AS product_count
FROM products
GROUP BY category
ORDER BY product_count DESC;
