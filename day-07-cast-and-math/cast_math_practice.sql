-- ==========================================
-- Day 7: CAST (Type Conversion) & Maths Operations
-- ==========================================

CREATE SCHEMA IF NOT EXISTS demo_test;

DROP TABLE IF EXISTS demo_test.order_items;

CREATE TABLE demo_test.order_items (
    item_id int PRIMARY KEY,
    item_name varchar(50) NOT NULL,
    unit_price_text varchar(20) NOT NULL,
    quantity int NOT NULL,
    discount_pct int NOT NULL
);

INSERT INTO demo_test.order_items (item_id, item_name, unit_price_text, quantity, discount_pct) VALUES
(1, 'Mechanical Keyboard', '2499.50', 2, 10),
(2, 'Wireless Mouse', '799.00', 3, 5),
(3, 'USB-C Hub', '1250.75', 1, 15);

-- ------------------------------------------
-- 1. CAST & POSTGRESQL TYPE SHORTHAND (::)
-- ------------------------------------------
-- Standard SQL CAST syntax vs PostgreSQL :: shorthand
SELECT
    CAST('2026-11-30' AS date) AS standard_date_cast,
    '2026-11-30'::date AS pg_shorthand_date,
    CAST('100' AS integer) + 50 AS added_int,
    2026::varchar(10) AS year_as_text;

-- Avoiding integer division truncation in PostgreSQL
SELECT
    7 / 2 AS truncated_int_division,
    CAST(7 AS numeric) / 2 AS accurate_standard_cast,
    7::numeric / 2 AS accurate_shorthand_cast;

-- ------------------------------------------
-- 2. MATHS OPERATORS & FUNCTIONS
-- ------------------------------------------
-- Basic operators: +, -, *, /, % (modulo), ^ (exponentiation)
SELECT
    15 + 4 AS addition,
    15 - 4 AS subtraction,
    15 * 4 AS multiplication,
    15 % 4 AS remainder,
    2 ^ 5 AS power_operator;

-- Built-in math functions: ROUND, CEIL, FLOOR, ABS, POWER, SQRT
SELECT
    ROUND(123.4567, 2) AS rounded_2dp,
    CEIL(4.2) AS ceiling_val,
    FLOOR(4.8) AS floor_val,
    ABS(-45) AS absolute_val,
    POWER(3, 4) AS power_fn,
    SQRT(144) AS square_root;

-- Combined example: Casting text price to numeric and calculating billing totals
SELECT
    item_name,
    unit_price_text::numeric AS unit_price,
    quantity,
    (unit_price_text::numeric * quantity) AS gross_amount,
    ROUND(
        (unit_price_text::numeric * quantity) * (1 - discount_pct::numeric / 100),
        2
    ) AS net_payable,
    CEIL(
        (unit_price_text::numeric * quantity) * (1 - discount_pct::numeric / 100)
    ) AS rounded_up_bill
FROM demo_test.order_items;