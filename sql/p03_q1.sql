\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT loan_id, COUNT(*) OVER () AS total_loans
FROM loans
ORDER BY loan_id;
