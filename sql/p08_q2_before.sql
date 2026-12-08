\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
EXPLAIN ANALYZE
SELECT fine_id, assessed_on, amount,
       SUM(amount) OVER (ORDER BY assessed_on, fine_id) AS running_amount
FROM fines
ORDER BY assessed_on, fine_id;
