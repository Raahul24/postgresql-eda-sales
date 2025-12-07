-- =====================================================
-- Step 1: Database Exploration
-- =====================================================
-- Inspect the database schema using information_schema

-- List all tables in the database
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';

-- Get column details for all tables
SELECT 
    table_name,
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;

-- Identify primary keys
SELECT 
    tc.table_name,
    kc.column_name
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kc 
    ON tc.constraint_name = kc.constraint_name
WHERE tc.constraint_type = 'PRIMARY KEY';
