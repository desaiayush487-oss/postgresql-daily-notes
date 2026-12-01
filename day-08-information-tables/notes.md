# Day 8: Important Information Tables (`information_schema` & `pg_catalog`)

## What I Practiced
- **`information_schema.schemata` & `information_schema.tables`:** Standard SQL views for discovering schemas, base tables, and views in a database.
- **`information_schema.columns`:** Inspects column names, data types, character lengths, nullability, and defaults ordered by `ordinal_position`.
- **`information_schema.table_constraints`:** Lists `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, and `CHECK` constraints on tables.
- **`pg_catalog.pg_tables`:** PostgreSQL-specific catalog view showing table ownership and index/trigger flags.
- **`pg_catalog.pg_stat_user_tables`:** Tracks live row estimates (`n_live_tup`) and cumulative insert/update/delete counts.

## `information_schema` vs. `pg_catalog`

| Aspect | `information_schema` | `pg_catalog` |
| :--- | :--- | :--- |
| **Standardization** | ANSI SQL standard (portable across RDBMS) | PostgreSQL-specific system catalog |
| **Detail Level** | Standard metadata (tables, columns, constraints) | Deep Postgres internals (stats, OIDs, indexes, locks) |
| **Example Views** | `tables`, `columns`, `table_constraints` | `pg_tables`, `pg_indexes`, `pg_stat_user_tables` |

## Handy `psql` CLI Shortcuts
- `\l` — List all databases
- `\dn` — List all schemas
- `\dt demo_test.*` — List all tables in `demo_test`
- `\d demo_test.student` — Describe columns, types, and constraints of a table