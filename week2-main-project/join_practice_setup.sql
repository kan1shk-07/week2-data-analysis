-- Optional setup for Question 15 (JOIN practice).
-- These target values are made-up for SQL practice; they are NOT in the CSV.

CREATE TABLE IF NOT EXISTS category_targets (
    category VARCHAR(50) PRIMARY KEY,
    target_revenue DECIMAL(12, 2) NOT NULL
);

-- Clear old practice values if you are re-running this script.
DELETE FROM category_targets;

INSERT INTO category_targets (category, target_revenue) VALUES
    ('Clothing', 450000),
    ('Electronics', 600000),
    ('Furniture', 700000),
    ('Grocery', 650000);
