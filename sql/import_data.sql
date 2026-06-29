-- ============================================================
--  Retail Sales Analytics — Import Data
--  Loads cleaned_sales.csv into the superstore_sales table
-- ============================================================

-- ────────────────────────────────────────────────────────────
--  METHOD 1: PostgreSQL COPY command (fastest)
--  Run from psql terminal or pgAdmin
-- ────────────────────────────────────────────────────────────

-- Clear existing data first
TRUNCATE TABLE superstore_sales RESTART IDENTITY;

-- Import CSV (update the path to your actual file location)
COPY superstore_sales (
    ship_mode, segment, country, city, state, postal_code,
    region, category, sub_category, sales, quantity, discount,
    profit, profit_margin, avg_selling_price, profit_per_unit,
    discount_category, sales_tier, is_profitable, revenue_per_discount
)
FROM 'D:/New folder/Retail-Sales-Analytics/data/cleaned/cleaned_sales.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    ENCODING 'UTF8'
);

-- ────────────────────────────────────────────────────────────
--  METHOD 2: Using psql command line
--  Open terminal and run:
-- ────────────────────────────────────────────────────────────
/*
psql -U postgres -d retail_analytics -c "\COPY superstore_sales(ship_mode, segment, country, city, state, postal_code, region, category, sub_category, sales, quantity, discount, profit, profit_margin, avg_selling_price, profit_per_unit, discount_category, sales_tier, is_profitable, revenue_per_discount) FROM 'D:/New folder/Retail-Sales-Analytics/data/cleaned/cleaned_sales.csv' WITH (FORMAT CSV, HEADER TRUE)"
*/

-- ────────────────────────────────────────────────────────────
--  METHOD 3: Using Python + SQLAlchemy
--  (See the Python script at the bottom)
-- ────────────────────────────────────────────────────────────
/*
import pandas as pd
from sqlalchemy import create_engine

# PostgreSQL connection
engine = create_engine('postgresql://postgres:your_password@localhost:5432/retail_analytics')

# Load cleaned CSV
df = pd.read_csv('data/cleaned/cleaned_sales.csv')

# Import to PostgreSQL
df.to_sql('superstore_sales', engine, if_exists='append', index=False, method='multi')

print(f"Imported {len(df)} rows successfully!")
*/

-- ────────────────────────────────────────────────────────────
--  VERIFY IMPORT
-- ────────────────────────────────────────────────────────────
SELECT 
    COUNT(*)                     AS total_rows,
    COUNT(DISTINCT region)       AS regions,
    COUNT(DISTINCT state)        AS states,
    COUNT(DISTINCT city)         AS cities,
    COUNT(DISTINCT category)     AS categories,
    COUNT(DISTINCT sub_category) AS sub_categories,
    COUNT(DISTINCT segment)      AS segments,
    COUNT(DISTINCT ship_mode)    AS ship_modes
FROM superstore_sales;

-- Quick data preview
SELECT * FROM superstore_sales LIMIT 5;

-- Check for nulls after import
SELECT 
    SUM(CASE WHEN sales IS NULL THEN 1 ELSE 0 END)  AS null_sales,
    SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS null_profit,
    SUM(CASE WHEN region IS NULL THEN 1 ELSE 0 END) AS null_region
FROM superstore_sales;
