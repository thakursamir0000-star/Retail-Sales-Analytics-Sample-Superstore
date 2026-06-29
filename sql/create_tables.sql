-- ============================================================
--  Retail Sales Analytics — Database Schema
--  Database: PostgreSQL
-- ============================================================

-- Drop existing tables if recreating
DROP TABLE IF EXISTS superstore_sales CASCADE;

-- ────────────────────────────────────────────────────────────
--  TABLE: superstore_sales
--  Contains all cleaned order data with engineered features
-- ────────────────────────────────────────────────────────────
CREATE TABLE superstore_sales (
    order_id              SERIAL PRIMARY KEY,
    ship_mode             VARCHAR(20)    NOT NULL,
    segment               VARCHAR(20)    NOT NULL,
    country               VARCHAR(50)    NOT NULL,
    city                  VARCHAR(50)    NOT NULL,
    state                 VARCHAR(50)    NOT NULL,
    postal_code           VARCHAR(10)    NOT NULL,
    region                VARCHAR(10)    NOT NULL,
    category              VARCHAR(20)    NOT NULL,
    sub_category          VARCHAR(20)    NOT NULL,
    sales                 DECIMAL(12,4)  NOT NULL,
    quantity              INT            NOT NULL,
    discount              DECIMAL(4,2)   NOT NULL DEFAULT 0,
    profit                DECIMAL(12,4)  NOT NULL,
    profit_margin         DECIMAL(8,2),
    avg_selling_price     DECIMAL(12,2),
    profit_per_unit       DECIMAL(12,2),
    discount_category     VARCHAR(25),
    sales_tier            VARCHAR(10),
    is_profitable         SMALLINT       DEFAULT 0,
    revenue_per_discount  DECIMAL(12,2)  DEFAULT 0
);

-- ────────────────────────────────────────────────────────────
--  INDEXES — Speed up frequently filtered columns
-- ────────────────────────────────────────────────────────────
CREATE INDEX idx_region         ON superstore_sales (region);
CREATE INDEX idx_state          ON superstore_sales (state);
CREATE INDEX idx_city           ON superstore_sales (city);
CREATE INDEX idx_category       ON superstore_sales (category);
CREATE INDEX idx_sub_category   ON superstore_sales (sub_category);
CREATE INDEX idx_segment        ON superstore_sales (segment);
CREATE INDEX idx_ship_mode      ON superstore_sales (ship_mode);
CREATE INDEX idx_profitable     ON superstore_sales (is_profitable);
CREATE INDEX idx_discount_cat   ON superstore_sales (discount_category);
CREATE INDEX idx_sales_tier     ON superstore_sales (sales_tier);

-- Composite indexes for common query patterns
CREATE INDEX idx_region_category ON superstore_sales (region, category);
CREATE INDEX idx_state_segment   ON superstore_sales (state, segment);

-- ────────────────────────────────────────────────────────────
--  VERIFY
-- ────────────────────────────────────────────────────────────
SELECT 'Table created successfully!' AS status;
