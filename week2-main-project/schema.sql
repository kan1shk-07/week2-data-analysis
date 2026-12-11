-- Create the main table for the supplied CSV.
-- Run this once in your chosen practice database.

CREATE TABLE IF NOT EXISTS sales (
    order_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    order_date DATE NOT NULL,
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(120),
    quantity INTEGER,
    unit_price DECIMAL(12, 2),
    total_price DECIMAL(12, 2),
    region VARCHAR(30)
);
