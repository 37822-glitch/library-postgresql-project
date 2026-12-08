\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
BEGIN;
SET ROLE librarian_1;
SELECT COUNT(*) AS visible_members FROM members;
UPDATE books SET title = '1984 (verified)'
WHERE book_id = 1 RETURNING book_id, title;
ROLLBACK;
