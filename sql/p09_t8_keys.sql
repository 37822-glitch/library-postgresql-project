\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT c.conrelid::regclass AS table_name,
       pg_get_constraintdef(c.oid, true) AS definition
FROM pg_catalog.pg_constraint AS c
JOIN pg_catalog.pg_namespace AS n ON n.oid = c.connamespace
WHERE n.nspname = 'public' AND c.contype IN ('p', 'u')
ORDER BY c.conrelid::regclass::text, c.conname;
