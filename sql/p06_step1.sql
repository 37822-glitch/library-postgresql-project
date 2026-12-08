\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
BEGIN;
SET ROLE member_reader_1;
SELECT COUNT(*) AS visible_books FROM books;
INSERT INTO reservations (
    reservation_id, book_id, member_id, reservation_date, status
) VALUES (90, 1, 1, TIMESTAMP '2026-09-01 10:00:00', 'queued');
ROLLBACK;
