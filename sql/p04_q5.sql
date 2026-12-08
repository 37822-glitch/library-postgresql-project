\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT loan_id, loan_date,
       FIRST_VALUE(loan_date) OVER (
           ORDER BY loan_date, loan_id
       ) AS earliest_loan_date
FROM loans
ORDER BY loan_date, loan_id;
