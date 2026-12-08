\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
EXPLAIN ANALYZE
SELECT copy_id, book_id,
       COUNT(*) OVER (PARTITION BY book_id) AS copies_of_book
FROM book_copies
ORDER BY book_id, copy_id;
