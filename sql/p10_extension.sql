\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE EXTENSION pg_stat_statements;
SELECT extname, extversion
FROM pg_catalog.pg_extension
WHERE extname = 'pg_stat_statements';
