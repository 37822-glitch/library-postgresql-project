\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE INDEX idx_loans_status_date_id
ON loans (status, loan_date, loan_id);
