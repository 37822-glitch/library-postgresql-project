\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
COPY (
    SELECT l.loan_id, m.full_name AS member, b.title,
           l.loan_date, l.due_date, l.status,
           COALESCE(f.amount, 0.00) AS fine_amount
    FROM loans AS l
    JOIN members AS m ON m.member_id = l.member_id
    JOIN book_copies AS bc ON bc.copy_id = l.copy_id
    JOIN books AS b ON b.book_id = bc.book_id
    LEFT JOIN fines AS f ON f.loan_id = l.loan_id
    WHERE l.loan_date BETWEEN DATE '2026-07-01' AND DATE '2026-08-31'
      AND l.status IN ('returned', 'overdue')
      AND b.language_code LIKE 'en%'
    ORDER BY l.loan_date, l.loan_id
) TO '/exports/loan_details.csv' WITH (FORMAT CSV, HEADER TRUE);
