\set QUIET on
\pset expanded on
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT d.datname AS database_name, pg_get_userbyid(s.userid) AS user_name,
       s.queryid, s.query, s.calls, s.rows,
       round(s.total_exec_time::numeric, 6) AS total_exec_ms,
       round(s.mean_exec_time::numeric, 6) AS mean_exec_ms,
       round(s.min_exec_time::numeric, 6) AS min_exec_ms,
       round(s.max_exec_time::numeric, 6) AS max_exec_ms,
       s.shared_blks_hit, s.shared_blks_read
FROM pg_stat_statements AS s
JOIN pg_catalog.pg_database AS d ON d.oid = s.dbid
WHERE d.datname = current_database()
  AND s.query LIKE 'SELECT book_id, title, publication_year%'
  AND s.query NOT LIKE '%pg_stat_statements%'
ORDER BY s.calls DESC
LIMIT 1;
