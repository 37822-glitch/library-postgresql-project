\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
EXPLAIN ANALYZE
SELECT book_id, title, page_count,
       RANK() OVER (ORDER BY page_count DESC) AS page_rank
FROM books
ORDER BY page_rank, book_id;
