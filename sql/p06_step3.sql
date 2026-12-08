\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP off
\set QUIET off
SET ROLE member_reader_1;
UPDATE books SET title = 'Changed' WHERE book_id = 1;
RESET ROLE;
