\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
EXPLAIN ANALYZE
SELECT book_id, title, publication_year,
       ROW_NUMBER() OVER (
           ORDER BY publication_year, book_id
       ) AS publication_order
FROM books
ORDER BY publication_order;
