# Week 2 – SQL for Data Analysis

A GitHub-ready SQL practice set based on the **Week 2: SQL for Data Analysis** course outline and the supplied sales dataset.

## Topics covered

- Basic queries: `SELECT`, `WHERE`, `ORDER BY`
- Grouping: `GROUP BY`, `HAVING`
- Aggregations: `SUM`, `AVG`, `COUNT`
- Subqueries
- `CASE` statements
- `JOIN`
- Sales analysis assignment: top customers and average order value

## Folder structure

```text
week-2-sql-data-analysis/
├── README.md
├── questions.md
├── solutions.sql
├── schema.sql
├── join_practice_setup.sql
└── data/
    └── SQL_Sales_Dataset_200.csv
```

## Dataset

File: `data/SQL_Sales_Dataset_200.csv`

The CSV contains 200 rows and these 10 columns:

| Column | Meaning |
|---|---|
| `order_id` | Order identifier |
| `customer_name` | Customer name |
| `order_date` | Date of the order |
| `category` | Product category |
| `sub_category` | Product sub-category |
| `product_name` | Product name |
| `quantity` | Quantity purchased |
| `unit_price` | Price per unit |
| `total_price` | Total value of the order |
| `region` | Sales region |

Dataset checks: this supplied file has no blank values and no exact duplicate rows. Each `order_id` is unique. Each customer appears once in this particular sample, so the “top customers” exercise ranks customers by the value of their single recorded order; it does not show repeat-customer lifetime spending.

## How to use

1. Open your SQL database tool and create or select a practice database.
2. Run `schema.sql` to create the `sales` table.
3. Import `data/SQL_Sales_Dataset_200.csv` into the `sales` table using your tool's CSV import feature. Make sure the CSV header names match the table columns.
4. Open `questions.md` and try the questions first.
5. Use `solutions.sql` to check your answers. Each query has a question number in its comment.
6. For Question 15 (JOIN practice), also run `join_practice_setup.sql` to create a small helper table with example category targets.

The query examples use broadly supported SQL syntax and are suitable for common systems such as MySQL, PostgreSQL, and SQLite. Some database tools have their own CSV import steps.

## Important note about the JOIN exercise

The supplied CSV is one flat table. It does not include separate customer, product, or category-target tables. To make a meaningful JOIN exercise without pretending those tables came with the dataset, `join_practice_setup.sql` creates a small **practice-only** `category_targets` table. Its targets are made-up exercise values, not facts from the CSV.

## Learning workflow

- First, write the query yourself in your SQL editor.
- Run it and inspect the result.
- Then compare it with `solutions.sql`.
- Change one condition at a time (for example, change a category or threshold) to understand how the result changes.
