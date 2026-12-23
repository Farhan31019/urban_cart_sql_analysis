-- ============================================================
-- UrbanCart — PostgreSQL setup: CREATE TABLE + CSV import
--
-- How to run (psql, from the folder containing the CSV files):
--   psql -d your_database -f urbancart_setup_postgresql.sql
--
-- The \copy commands below are psql meta-commands: they read
-- the CSV files from YOUR computer. If you use pgAdmin instead,
-- run only the CREATE TABLE part, then right-click each table
-- -> Import/Export Data and choose the matching CSV file.
--
-- Column types match the assignment queries
-- (urbancart_queries_postgresql.sql): dates stay TEXT in
-- M/D/YYYY form and numbers stay TEXT, because the queries
-- convert them with TO_DATE(...) and CAST(...). That keeps
-- every query working exactly as written.
-- ============================================================

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY,
    full_name   TEXT,
    gender      TEXT,
    email       TEXT,
    phone       TEXT,
    city        TEXT,
    created_at  TEXT          -- M/D/YYYY, may be blank
);

CREATE TABLE products (
    product_id   TEXT PRIMARY KEY,
    product_name TEXT,
    category     TEXT,
    unit_price   TEXT,        -- BDT, cast to NUMERIC in queries
    stock        TEXT
);

CREATE TABLE orders (
    order_id    TEXT PRIMARY KEY,
    customer_id TEXT REFERENCES customers(customer_id),
    order_date  TEXT,         -- M/D/YYYY
    status      TEXT          -- Completed / Cancelled / Pending
);

CREATE TABLE order_items (
    order_item_id TEXT PRIMARY KEY,
    order_id      TEXT REFERENCES orders(order_id),
    product_id    TEXT REFERENCES products(product_id),
    quantity      TEXT
);

CREATE TABLE payments (
    payment_id TEXT PRIMARY KEY,
    order_id   TEXT REFERENCES orders(order_id),
    method     TEXT           -- COD / bKash / Nagad / Credit Card / Debit Card
);

-- ------------------------------------------------------------
-- CSV import (run in psql from the CSV folder)
-- ------------------------------------------------------------
\copy customers   FROM 'DimCustomers.csv'   WITH (FORMAT csv, HEADER true)
\copy products    FROM 'DimProducts.csv'    WITH (FORMAT csv, HEADER true)
\copy orders      FROM 'FactOrders.csv'     WITH (FORMAT csv, HEADER true)
\copy order_items FROM 'FactOrderItems.csv' WITH (FORMAT csv, HEADER true)
\copy payments    FROM 'FactPayment.csv'    WITH (FORMAT csv, HEADER true)

-- ------------------------------------------------------------
-- Quick check — expected: 100, 41, 1200, 4800, 1200
-- ------------------------------------------------------------
SELECT 'customers'   AS table_name, COUNT(*) AS rows_loaded FROM customers
UNION ALL SELECT 'products',    COUNT(*) FROM products
UNION ALL SELECT 'orders',      COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments',    COUNT(*) FROM payments;
