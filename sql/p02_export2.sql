\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
COPY (
    SELECT jsonb_agg(to_jsonb(loan_row) ORDER BY loan_id)
    FROM (
        SELECT loan_id, copy_id, member_id, processed_by_staff_id,
               loan_date, due_date, returned_date, status
        FROM loans
    ) AS loan_row
) TO '/exports/loans.json';
