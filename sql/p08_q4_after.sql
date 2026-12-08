\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
EXPLAIN ANALYZE
SELECT loan_id, status, loan_date,
       LAST_VALUE(loan_date) OVER (
           PARTITION BY status
           ORDER BY loan_date, loan_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
       ) AS latest_date_in_status
FROM loans
ORDER BY status, loan_date, loan_id;
