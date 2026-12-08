\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT l.loan_id, l.status AS loan_status, l.returned_date,
       bc.availability_status AS copy_status,
       f.status AS fine_status, f.amount, f.paid_on
FROM loans AS l
JOIN book_copies AS bc ON bc.copy_id = l.copy_id
JOIN fines AS f ON f.loan_id = l.loan_id
WHERE l.loan_id = 1;
