-- ==========================================
-- Day 6: Pattern Matching, Membership Filtering & Aggregates
-- (LIKE/ILIKE, IN/NOT IN, COUNT/SUM/AVG/MIN/MAX)
-- ==========================================

CREATE SCHEMA IF NOT EXISTS demo_test;

DROP TABLE IF EXISTS demo_test.exam_scores;

CREATE TABLE demo_test.exam_scores (
    student_id int PRIMARY KEY,
    student_name varchar(50) NOT NULL,
    email varchar(100) NOT NULL,
    department varchar(30) NOT NULL,
    grad_year int NOT NULL,
    score int
);

INSERT INTO demo_test.exam_scores (student_id, student_name, email, department, grad_year, score) VALUES
(1, 'Ayush', 'ayush@gmail.com', 'IT', 2026, 88),
(2, 'Rahul', 'RAHUL@GMAIL.COM', 'IT', 2026, 76),
(3, 'Rani', 'rani@outlook.com', 'COMP', 2025, 91),
(4, 'Mahesh', 'mahesh@gmail.com', 'MECH', 2025, 64),
(5, 'Anil', 'anil@yahoo.com', 'IT', 2027, 82),
(6, 'Kiran', 'kiran@gmail.com', 'EXTC', 2026, NULL);

-- ------------------------------------------
-- 1. LIKE & ILIKE (Pattern Matching)
-- ------------------------------------------
-- Case-sensitive LIKE (% = zero or more chars, _ = single char)
SELECT student_name, email
FROM demo_test.exam_scores
WHERE email LIKE '%@gmail.com';

-- Case-insensitive ILIKE in PostgreSQL (matches both lowercase and uppercase)
SELECT student_name, email
FROM demo_test.exam_scores
WHERE email ILIKE '%@gmail.com';

-- Fixed-length pattern using underscores (starts with 'A', followed by 4 chars)
SELECT student_name, department
FROM demo_test.exam_scores
WHERE student_name LIKE 'A____';

-- Negated pattern matching
SELECT student_name, email
FROM demo_test.exam_scores
WHERE email NOT ILIKE '%@gmail.com';

-- ------------------------------------------
-- 2. IN & NOT IN (Membership Filtering)
-- ------------------------------------------
-- Filter by an explicit list of values
SELECT student_id, student_name, department
FROM demo_test.exam_scores
WHERE department IN ('IT', 'COMP');

-- Exclude values with NOT IN (safe when no NULLs are present in the list)
SELECT student_id, student_name, department
FROM demo_test.exam_scores
WHERE department NOT IN ('MECH', 'EXTC');

-- Safe subquery pattern with NOT IN: always filter IS NOT NULL in the subquery
SELECT student_id, student_name, grad_year
FROM demo_test.exam_scores
WHERE grad_year NOT IN (
    SELECT DISTINCT grad_year
    FROM demo_test.exam_scores
    WHERE grad_year IS NOT NULL AND grad_year < 2026
);

-- ------------------------------------------
-- 3. AGGREGATE FUNCTIONS (COUNT, SUM, AVG, MIN, MAX)
-- ------------------------------------------
-- Overall table summary (COUNT(*) counts NULL scores; AVG/SUM/MIN/MAX ignore NULLs)
SELECT
    COUNT(*) AS total_rows,
    COUNT(score) AS graded_students,
    SUM(score) AS total_score,
    ROUND(AVG(score), 2) AS avg_score,
    MIN(score) AS lowest_score,
    MAX(score) AS highest_score
FROM demo_test.exam_scores;

-- Per-group aggregation with GROUP BY and HAVING
SELECT
    department,
    COUNT(*) AS student_count,
    ROUND(AVG(score), 2) AS avg_score,
    MIN(score) AS min_score,
    MAX(score) AS max_score
FROM demo_test.exam_scores
WHERE score IS NOT NULL
GROUP BY department
HAVING COUNT(*) >= 1
ORDER BY avg_score DESC;