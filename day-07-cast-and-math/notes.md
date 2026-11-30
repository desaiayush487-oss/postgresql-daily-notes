# Day 7: `CAST` (Type Conversion) & Maths Operations in PostgreSQL

## What I Practiced

### 1. Type Conversion (`CAST` & `::`)
- **ANSI Standard Syntax:** `CAST(expression AS target_type)` converts values cleanly across SQL engines.
- **PostgreSQL Shorthand:** `expression::target_type` (e.g., `'2026-11-30'::date`, `'2499.50'::numeric`) offers a concise inline alternative.
- **Preventing Integer Division Truncation:** Dividing two integers in PostgreSQL (`7 / 2`) returns an integer (`3`). Casting at least one operand to `numeric` (`7::numeric / 2`) preserves decimal precision (`3.5`).

### 2. Maths Operators & Functions
- **Arithmetic Operators:** `+`, `-`, `*`, `/`, `%` (modulo/remainder), and `^` (exponentiation).
- **Math Functions:**
  - `ROUND(val, dp)` rounds `numeric` values to `dp` decimal places.
  - `CEIL(val)` and `FLOOR(val)` round up or down to the nearest whole number.
  - `ABS(val)` returns the non-negative magnitude.
  - `POWER(base, exp)` and `SQRT(val)` compute powers and square roots.

## Quick Reference

| Operation / Function | Example | Result |
| :--- | :--- | :--- |
| `CAST(x AS type)` / `x::type` | `'42'::int + 8` | `50` |
| Integer vs Numeric Division | `7 / 2` vs `7::numeric / 2` | `3` vs `3.5` |
| Modulo & Power | `15 % 4`, `2 ^ 5` | `3`, `32` |
| `ROUND`, `CEIL`, `FLOOR` | `ROUND(12.346, 2)`, `CEIL(4.1)`, `FLOOR(4.9)` | `12.35`, `5`, `4` |