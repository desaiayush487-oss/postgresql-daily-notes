-- ==========================================
-- Day 8: Important Information Tables in PostgreSQL
-- (information_schema & pg_catalog)
-- ==========================================

-- 1. List all user schemas (excluding internal pg_* and information_schema)
SELECT schema_name, schema_owner
FROM information_schema.schemata
WHERE schema_name NOT LIKE 'pg_%'
  AND schema_name <> 'information_schema'
ORDER BY schema_name;

-- 2. List all base tables and views inside the 'demo_test' schema
SELECT table_schema, table_name, table_type
FROM information_schema.tables
WHERE table_schema = 'demo_test'
ORDER BY table_name;

-- 3. Inspect columns, data types, nullability, and defaults for a specific table
SELECT
    ordinal_position,
    column_name,
    data_type,
    character_maximum_length,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'demo_test'
  AND table_name = 'student'
ORDER BY ordinal_position;

-- 4. Inspect table constraints (PRIMARY KEY, UNIQUE, FOREIGN KEY, CHECK)
SELECT
    tc.constraint_name,
    tc.constraint_type,
    kcu.column_name
FROM information_schema.table_constraints tc
LEFT JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
   AND tc.table_schema = kcu.table_schema
WHERE tc.table_schema = 'demo_test'
  AND tc.table_name = 'student';

-- 5. PostgreSQL-specific pg_tables view (owner, indexes, rules, triggers)
SELECT
    schemaname,
    tablename,
    tableowner,
    hasindexes,
    hastriggers
FROM pg_catalog.pg_tables
WHERE schemaname = 'demo_test'
ORDER BY tablename;

-- 6. Live row estimates and DML activity stats via pg_stat_user_tables
SELECT
    schemaname,
    relname AS table_name,
    n_live_tup AS estimated_live_rows,
    n_tup_ins AS total_inserts,
    n_tup_upd AS total_updates,
    n_tup_del AS total_deletes
FROM pg_catalog.pg_stat_user_tables
WHERE schemaname = 'demo_test'
ORDER BY relname;