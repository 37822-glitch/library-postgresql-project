\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
COPY (
    SELECT c.name AS category,
           COUNT(DISTINCT b.book_id) AS title_count,
           COUNT(DISTINCT bc.copy_id) AS copy_count,
           COUNT(l.loan_id) AS loan_count,
           COALESCE(SUM(f.amount), 0.00) AS assessed_fines,
           COALESCE(SUM(f.amount) FILTER (WHERE f.status = 'unpaid'), 0.00)
               AS unpaid_fines
    FROM categories AS c
    JOIN books AS b ON b.category_id = c.category_id
    LEFT JOIN book_copies AS bc ON bc.book_id = b.book_id
    LEFT JOIN loans AS l ON l.copy_id = bc.copy_id
        AND l.loan_date BETWEEN DATE '2026-07-01' AND DATE '2026-08-31'
    LEFT JOIN fines AS f ON f.loan_id = l.loan_id
    WHERE b.language_code LIKE 'en%'
    GROUP BY c.category_id, c.name
    ORDER BY loan_count DESC, c.name
) TO '/exports/category_summary.csv' WITH (FORMAT CSV, HEADER TRUE);
