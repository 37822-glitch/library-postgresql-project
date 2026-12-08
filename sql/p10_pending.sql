\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT name, setting, pending_restart
FROM pg_catalog.pg_settings
WHERE name = 'shared_preload_libraries';
