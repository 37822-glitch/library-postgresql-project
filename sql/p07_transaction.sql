\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
BEGIN;
SELECT l.loan_id, bc.copy_id, f.fine_id
FROM loans AS l
JOIN book_copies AS bc ON bc.copy_id = l.copy_id
JOIN fines AS f ON f.loan_id = l.loan_id
WHERE l.loan_id = 1
FOR UPDATE OF l, bc, f;

UPDATE loans
SET returned_date = DATE '2026-09-02', status = 'returned'
WHERE loan_id = 1;

UPDATE book_copies
SET availability_status = 'available'
WHERE copy_id = 1;

UPDATE fines
SET status = 'paid', paid_on = DATE '2026-09-02'
WHERE fine_id = 1;
COMMIT;
