\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT pg_postmaster_start_time() AS server_started_at;
SHOW shared_preload_libraries;
