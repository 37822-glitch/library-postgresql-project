\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT book_id, title, page_count,
       DENSE_RANK() OVER (ORDER BY page_count DESC) AS dense_page_rank
FROM books
ORDER BY dense_page_rank, book_id;
