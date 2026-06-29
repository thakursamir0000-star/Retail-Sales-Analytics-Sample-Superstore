-- ============================================================
--  Retail Sales Analytics — Business Queries
--  40 queries covering: SELECT, WHERE, ORDER BY, GROUP BY,
--  HAVING, CASE, JOINs, Subqueries, CTEs, Window Functions,
--  Views
-- ============================================================


-- ════════════════════════════════════════════════════════════
--  SECTION 1: SELECT, WHERE, ORDER BY (Basics)
-- ════════════════════════════════════════════════════════════

-- Q1. View all columns for the first 10 records
SELECT * FROM superstore_sales
ORDER BY order_id
LIMIT 10;

-- Q2. Find all orders with sales greater than $1,000
SELECT order_id, city, state, category, sub_category, sales, profit
FROM superstore_sales
WHERE sales > 1000
ORDER BY sales DESC;

-- Q3. Find all loss-making orders (negative profit)
SELECT order_id, city, state, category, sub_category, 
       sales, profit, discount, profit_margin
FROM superstore_sales
WHERE profit < 0
ORDER BY profit ASC;

-- Q4. Find orders with NO discount in the Technology category
SELECT order_id, sub_category, sales, profit, profit_margin
FROM superstore_sales
WHERE discount = 0 AND category = 'Technology'
ORDER BY profit DESC;

-- Q5. Find all orders in California or New York with sales > $500
SELECT order_id, city, state, sales, profit
FROM superstore_sales
WHERE state IN ('California', 'New York') AND sales > 500
ORDER BY sales DESC;

-- Q6. Search for cities starting with 'New'
SELECT DISTINCT city, state, region
FROM superstore_sales
WHERE city LIKE 'New%'
ORDER BY city;


-- ════════════════════════════════════════════════════════════
--  SECTION 2: GROUP BY & Aggregations
-- ════════════════════════════════════════════════════════════

-- Q7. Total Sales, Profit, and Orders — Overall KPIs
SELECT 
    COUNT(*)                              AS total_orders,
    ROUND(SUM(sales)::NUMERIC, 2)         AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)        AS total_profit,
    ROUND(AVG(sales)::NUMERIC, 2)         AS avg_order_value,
    SUM(quantity)                          AS total_quantity,
    ROUND(SUM(profit)/SUM(sales)*100, 2)  AS overall_margin_pct
FROM superstore_sales;

-- Q8. Sales and Profit by Region
SELECT 
    region,
    COUNT(*)                          AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit,
    ROUND(AVG(discount)::NUMERIC, 3)  AS avg_discount
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;

-- Q9. Sales by Segment
SELECT 
    segment,
    COUNT(*)                          AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit,
    ROUND(AVG(sales)::NUMERIC, 2)     AS avg_order_value
FROM superstore_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- Q10. Category-wise Sales, Profit, and Margin
SELECT 
    category,
    COUNT(*)                                AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
    ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;

-- Q11. Top 10 States by Sales
SELECT 
    state,
    COUNT(*)                          AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit
FROM superstore_sales
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- Q12. Top 10 Cities by Revenue
SELECT 
    city, state,
    COUNT(*)                          AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit
FROM superstore_sales
GROUP BY city, state
ORDER BY total_sales DESC
LIMIT 10;

-- Q13. Top 10 Sub-Categories by Sales
SELECT 
    sub_category, category,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit,
    SUM(quantity)                      AS total_qty
FROM superstore_sales
GROUP BY sub_category, category
ORDER BY total_sales DESC
LIMIT 10;

-- Q14. Shipping Mode Performance
SELECT 
    ship_mode,
    COUNT(*)                                AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
    ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin
FROM superstore_sales
GROUP BY ship_mode
ORDER BY orders DESC;

-- Q15. Average Profit by Discount Level
SELECT 
    discount,
    COUNT(*)                          AS orders,
    ROUND(AVG(profit)::NUMERIC, 2)    AS avg_profit,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit
FROM superstore_sales
GROUP BY discount
ORDER BY discount;


-- ════════════════════════════════════════════════════════════
--  SECTION 3: HAVING — Filter on Aggregates
-- ════════════════════════════════════════════════════════════

-- Q16. States with Total Sales > $50,000
SELECT 
    state,
    ROUND(SUM(sales)::NUMERIC, 2)  AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit
FROM superstore_sales
GROUP BY state
HAVING SUM(sales) > 50000
ORDER BY total_sales DESC;

-- Q17. Loss-Making States (negative total profit)
SELECT 
    state,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit,
    COUNT(*)                          AS orders,
    ROUND(AVG(discount)::NUMERIC, 3)  AS avg_discount
FROM superstore_sales
GROUP BY state
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- Q18. Sub-Categories with Average Profit Margin below 0%
SELECT 
    sub_category, category,
    ROUND(AVG(profit_margin)::NUMERIC, 2)  AS avg_margin,
    ROUND(SUM(profit)::NUMERIC, 2)         AS total_profit,
    ROUND(AVG(discount)::NUMERIC, 3)       AS avg_discount,
    COUNT(*)                               AS orders
FROM superstore_sales
GROUP BY sub_category, category
HAVING AVG(profit_margin) < 0
ORDER BY avg_margin ASC;

-- Q19. Cities with more than 50 orders
SELECT 
    city, state,
    COUNT(*)                          AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit
FROM superstore_sales
GROUP BY city, state
HAVING COUNT(*) > 50
ORDER BY orders DESC;


-- ════════════════════════════════════════════════════════════
--  SECTION 4: CASE — Conditional Logic
-- ════════════════════════════════════════════════════════════

-- Q20. Classify orders by profit status
SELECT 
    order_id, sales, profit,
    CASE 
        WHEN profit > 100   THEN 'High Profit'
        WHEN profit > 0     THEN 'Low Profit'
        WHEN profit = 0     THEN 'Break Even'
        ELSE 'Loss'
    END AS profit_status
FROM superstore_sales
ORDER BY profit DESC
LIMIT 20;

-- Q21. Discount impact analysis using CASE
SELECT 
    CASE 
        WHEN discount = 0          THEN 'No Discount'
        WHEN discount <= 0.1       THEN 'Low (1-10%)'
        WHEN discount <= 0.2       THEN 'Medium (11-20%)'
        WHEN discount <= 0.3       THEN 'High (21-30%)'
        ELSE 'Very High (>30%)'
    END AS discount_band,
    COUNT(*)                                AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
    ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin,
    ROUND(SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS loss_pct
FROM superstore_sales
GROUP BY discount_band
ORDER BY avg_margin DESC;

-- Q22. Revenue contribution by category (percentage)
SELECT 
    category,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(sales) * 100.0 / (SELECT SUM(sales) FROM superstore_sales), 2) AS sales_pct,
    ROUND(SUM(profit) * 100.0 / (SELECT SUM(profit) FROM superstore_sales), 2) AS profit_pct
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;


-- ════════════════════════════════════════════════════════════
--  SECTION 5: SELF-JOIN & Subqueries
-- ════════════════════════════════════════════════════════════

-- Q23. Find sub-categories that perform above average sales
SELECT 
    sub_category,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales
FROM superstore_sales
GROUP BY sub_category
HAVING SUM(sales) > (
    SELECT AVG(total_sub_sales) 
    FROM (
        SELECT SUM(sales) AS total_sub_sales 
        FROM superstore_sales 
        GROUP BY sub_category
    ) sub
)
ORDER BY total_sales DESC;

-- Q24. States that generate more profit than the overall average state profit
SELECT 
    state,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit
FROM superstore_sales
GROUP BY state
HAVING SUM(profit) > (
    SELECT AVG(state_profit)
    FROM (
        SELECT SUM(profit) AS state_profit 
        FROM superstore_sales 
        GROUP BY state
    ) sp
)
ORDER BY total_profit DESC;

-- Q25. Find the highest-selling product in each category (correlated subquery)
SELECT s.category, s.sub_category, 
       ROUND(SUM(s.sales)::NUMERIC, 2) AS total_sales
FROM superstore_sales s
GROUP BY s.category, s.sub_category
HAVING SUM(s.sales) = (
    SELECT MAX(sub_total)
    FROM (
        SELECT SUM(sales) AS sub_total
        FROM superstore_sales
        WHERE category = s.category
        GROUP BY sub_category
    ) t
)
ORDER BY total_sales DESC;

-- Q26. Orders that are in the top 1% by sales value
SELECT order_id, city, state, category, sub_category, sales, profit
FROM superstore_sales
WHERE sales > (
    SELECT PERCENTILE_CONT(0.99) WITHIN GROUP (ORDER BY sales)
    FROM superstore_sales
)
ORDER BY sales DESC;


-- ════════════════════════════════════════════════════════════
--  SECTION 6: CTEs (Common Table Expressions)
-- ════════════════════════════════════════════════════════════

-- Q27. Region-wise profitability dashboard using CTE
WITH region_stats AS (
    SELECT 
        region,
        COUNT(*)                                AS orders,
        ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
        ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
        ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin,
        ROUND(AVG(discount)::NUMERIC, 3)        AS avg_discount,
        SUM(CASE WHEN is_profitable = 0 THEN 1 ELSE 0 END) AS loss_orders
    FROM superstore_sales
    GROUP BY region
)
SELECT 
    *,
    ROUND(loss_orders * 100.0 / orders, 1) AS loss_pct,
    ROUND(total_profit / total_sales * 100, 2) AS profit_ratio
FROM region_stats
ORDER BY total_sales DESC;

-- Q28. Category-Subcategory profitability matrix using CTE
WITH subcat_stats AS (
    SELECT 
        category,
        sub_category,
        ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
        ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
        ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin,
        COUNT(*)                                AS orders
    FROM superstore_sales
    GROUP BY category, sub_category
),
category_totals AS (
    SELECT category, SUM(total_sales) AS cat_sales
    FROM subcat_stats
    GROUP BY category
)
SELECT 
    s.*,
    ROUND(s.total_sales / c.cat_sales * 100, 1) AS pct_of_category
FROM subcat_stats s
JOIN category_totals c ON s.category = c.category
ORDER BY s.category, s.total_sales DESC;

-- Q29. Identify high-discount, high-loss patterns with CTE
WITH discount_impact AS (
    SELECT 
        state,
        category,
        ROUND(AVG(discount)::NUMERIC, 3)       AS avg_discount,
        ROUND(SUM(profit)::NUMERIC, 2)         AS total_profit,
        ROUND(AVG(profit_margin)::NUMERIC, 2)  AS avg_margin,
        COUNT(*)                               AS orders
    FROM superstore_sales
    WHERE discount > 0.2
    GROUP BY state, category
    HAVING SUM(profit) < 0
)
SELECT *
FROM discount_impact
ORDER BY total_profit ASC
LIMIT 15;

-- Q30. Segment × Region cross analysis
WITH segment_region AS (
    SELECT 
        segment,
        region,
        COUNT(*)                          AS orders,
        ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
        ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit,
        ROUND(AVG(sales)::NUMERIC, 2)     AS avg_order_value
    FROM superstore_sales
    GROUP BY segment, region
)
SELECT 
    *,
    ROUND(total_profit / NULLIF(total_sales, 0) * 100, 2) AS margin_pct
FROM segment_region
ORDER BY segment, total_sales DESC;


-- ════════════════════════════════════════════════════════════
--  SECTION 7: WINDOW FUNCTIONS (RANK, ROW_NUMBER, LAG, LEAD)
-- ════════════════════════════════════════════════════════════

-- Q31. Rank states by total sales using RANK()
SELECT 
    state,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS sales_rank
FROM superstore_sales
GROUP BY state
ORDER BY sales_rank;

-- Q32. Top 3 sub-categories in each category using ROW_NUMBER()
WITH ranked_subcats AS (
    SELECT 
        category,
        sub_category,
        ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
        ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
        ROW_NUMBER() OVER (PARTITION BY category ORDER BY SUM(sales) DESC) AS rn
    FROM superstore_sales
    GROUP BY category, sub_category
)
SELECT * FROM ranked_subcats
WHERE rn <= 3
ORDER BY category, rn;

-- Q33. Dense rank cities by profit within each region
WITH city_rank AS (
    SELECT 
        region,
        city,
        state,
        ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
        DENSE_RANK() OVER (PARTITION BY region ORDER BY SUM(profit) DESC) AS profit_rank
    FROM superstore_sales
    GROUP BY region, city, state
)
SELECT * FROM city_rank
WHERE profit_rank <= 5
ORDER BY region, profit_rank;

-- Q34. Running total of sales by region (cumulative)
WITH region_sales AS (
    SELECT 
        region,
        sub_category,
        ROUND(SUM(sales)::NUMERIC, 2) AS total_sales
    FROM superstore_sales
    GROUP BY region, sub_category
)
SELECT 
    region,
    sub_category,
    total_sales,
    ROUND(SUM(total_sales) OVER (PARTITION BY region ORDER BY total_sales DESC)::NUMERIC, 2) AS running_total,
    ROUND(SUM(total_sales) OVER (PARTITION BY region ORDER BY total_sales DESC) * 100.0 / 
          SUM(total_sales) OVER (PARTITION BY region), 2) AS cumulative_pct
FROM region_sales
ORDER BY region, total_sales DESC;

-- Q35. Compare each state's sales with previous and next state using LAG & LEAD
WITH state_sales AS (
    SELECT 
        state,
        ROUND(SUM(sales)::NUMERIC, 2) AS total_sales
    FROM superstore_sales
    GROUP BY state
)
SELECT 
    state,
    total_sales,
    LAG(total_sales) OVER (ORDER BY total_sales DESC)  AS prev_state_sales,
    LEAD(total_sales) OVER (ORDER BY total_sales DESC) AS next_state_sales,
    ROUND(total_sales - COALESCE(LAG(total_sales) OVER (ORDER BY total_sales DESC), total_sales), 2) AS diff_from_prev
FROM state_sales
ORDER BY total_sales DESC;

-- Q36. Percent of total sales per sub-category within category (window %)
SELECT 
    category,
    sub_category,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(sales) * 100.0 / SUM(SUM(sales)) OVER (PARTITION BY category), 2) AS pct_within_category
FROM superstore_sales
GROUP BY category, sub_category
ORDER BY category, pct_within_category DESC;

-- Q37. NTILE — Divide states into 4 performance quartiles
WITH state_perf AS (
    SELECT 
        state,
        ROUND(SUM(sales)::NUMERIC, 2)  AS total_sales,
        ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
        NTILE(4) OVER (ORDER BY SUM(sales) DESC) AS quartile
    FROM superstore_sales
    GROUP BY state
)
SELECT 
    quartile,
    COUNT(*) AS state_count,
    ROUND(AVG(total_sales)::NUMERIC, 2)  AS avg_sales,
    ROUND(AVG(total_profit)::NUMERIC, 2) AS avg_profit
FROM state_perf
GROUP BY quartile
ORDER BY quartile;


-- ════════════════════════════════════════════════════════════
--  SECTION 8: VIEWS — Reusable Query Objects
-- ════════════════════════════════════════════════════════════

-- Q38. View: Region Performance Summary
CREATE OR REPLACE VIEW vw_region_summary AS
SELECT 
    region,
    COUNT(*)                                AS total_orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
    ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin,
    ROUND(AVG(discount)::NUMERIC, 3)        AS avg_discount,
    SUM(quantity)                            AS total_quantity,
    ROUND(SUM(CASE WHEN is_profitable = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS loss_order_pct
FROM superstore_sales
GROUP BY region;

-- Usage: SELECT * FROM vw_region_summary ORDER BY total_sales DESC;

-- Q39. View: Category-SubCategory Profitability
CREATE OR REPLACE VIEW vw_category_detail AS
SELECT 
    category,
    sub_category,
    COUNT(*)                                AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
    ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin,
    ROUND(AVG(discount)::NUMERIC, 3)        AS avg_discount,
    SUM(CASE WHEN is_profitable = 0 THEN 1 ELSE 0 END) AS loss_orders
FROM superstore_sales
GROUP BY category, sub_category;

-- Usage: SELECT * FROM vw_category_detail ORDER BY category, total_sales DESC;

-- Q40. View: State Scorecard
CREATE OR REPLACE VIEW vw_state_scorecard AS
WITH state_data AS (
    SELECT 
        state,
        region,
        COUNT(*)                                AS orders,
        ROUND(SUM(sales)::NUMERIC, 2)           AS total_sales,
        ROUND(SUM(profit)::NUMERIC, 2)          AS total_profit,
        ROUND(AVG(profit_margin)::NUMERIC, 2)   AS avg_margin,
        ROUND(AVG(discount)::NUMERIC, 3)        AS avg_discount,
        SUM(CASE WHEN is_profitable = 0 THEN 1 ELSE 0 END) AS loss_orders
    FROM superstore_sales
    GROUP BY state, region
)
SELECT 
    *,
    ROUND(loss_orders * 100.0 / orders, 1) AS loss_pct,
    RANK() OVER (ORDER BY total_sales DESC) AS sales_rank,
    RANK() OVER (ORDER BY total_profit DESC) AS profit_rank,
    CASE 
        WHEN total_profit > 10000 THEN 'Star'
        WHEN total_profit > 0     THEN 'Average'
        ELSE 'Needs Attention'
    END AS performance_tier
FROM state_data;

-- Usage: SELECT * FROM vw_state_scorecard ORDER BY sales_rank;


-- ════════════════════════════════════════════════════════════
--  BONUS: Advanced Business Queries
-- ════════════════════════════════════════════════════════════

-- B1. High-value loss orders (Sales > $500 but loss-making)
SELECT 
    order_id, city, state, category, sub_category,
    sales, profit, discount, profit_margin
FROM superstore_sales
WHERE sales > 500 AND profit < 0
ORDER BY profit ASC
LIMIT 20;

-- B2. Region × Category × Segment — 3-way breakdown
SELECT 
    region, category, segment,
    COUNT(*)                          AS orders,
    ROUND(SUM(sales)::NUMERIC, 2)     AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2)    AS total_profit
FROM superstore_sales
GROUP BY region, category, segment
ORDER BY region, category, total_sales DESC;

-- B3. Discount effectiveness — Do discounts actually drive volume?
WITH discount_groups AS (
    SELECT 
        CASE WHEN discount = 0 THEN 'No Discount' ELSE 'Discounted' END AS group_type,
        COUNT(*)                          AS orders,
        ROUND(AVG(quantity)::NUMERIC, 2)  AS avg_qty,
        ROUND(AVG(sales)::NUMERIC, 2)    AS avg_sales,
        ROUND(AVG(profit)::NUMERIC, 2)   AS avg_profit,
        ROUND(SUM(profit)::NUMERIC, 2)   AS total_profit
    FROM superstore_sales
    GROUP BY group_type
)
SELECT * FROM discount_groups;

-- B4. Ship Mode preference by segment
SELECT 
    segment,
    ship_mode,
    COUNT(*) AS orders,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY segment), 1) AS pct_within_segment
FROM superstore_sales
GROUP BY segment, ship_mode
ORDER BY segment, orders DESC;

-- B5. Top performing city in each region
WITH city_ranked AS (
    SELECT 
        region, city, state,
        ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
        ROW_NUMBER() OVER (PARTITION BY region ORDER BY SUM(sales) DESC) AS rn
    FROM superstore_sales
    GROUP BY region, city, state
)
SELECT region, city, state, total_sales
FROM city_ranked
WHERE rn = 1
ORDER BY total_sales DESC;
