# Day 6: Pattern Matching, Membership Filtering & Aggregate Functions

## What I Practiced

### 1. `LIKE` & `ILIKE`
- **`LIKE`:** Case-sensitive wildcard matching; **`ILIKE`:** Case-insensitive wildcard matching in PostgreSQL.
- **Wildcards:** `%` matches zero or more characters; `_` matches a single character.
- Negate either operator using `NOT LIKE` or `NOT ILIKE`.

### 2. `IN` & `NOT IN`
- `IN (...)` checks if a value matches any item in a list or subquery; `NOT IN (...)` excludes matching values.
- **Gotcha with `NULL`:** If a `NOT IN` list or subquery contains a `NULL`, comparisons can evaluate to unknown/empty. Always include `WHERE col IS NOT NULL` inside subqueries used with `NOT IN`.

### 3. Aggregate Functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)
- Collapse multiple rows into summary values across a table or per group via `GROUP BY`.
- `COUNT(*)` counts all rows (including `NULL` values in a column), whereas `COUNT(col)`, `SUM(col)`, `AVG(col)`, `MIN(col)`, and `MAX(col)` ignore `NULL`s.
- Use `WHERE` before `GROUP BY` to filter rows, and `HAVING` after `GROUP BY` to filter aggregated groups.

## Quick Summary

| Concept | Key Syntax / Function | Main Watchout |
| :--- | :--- | :--- |
| Pattern Matching | `LIKE`, `ILIKE`, `%`, `_` | `LIKE` is case-sensitive; use `ILIKE` for case-insensitive matching |
| List Filtering | `IN (...)`, `NOT IN (...)` | `NULL` values inside `NOT IN` can cause unexpected results |
| Aggregations | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` | `AVG`/`SUM`/`MIN`/`MAX` skip `NULL`s; filter groups with `HAVING` |