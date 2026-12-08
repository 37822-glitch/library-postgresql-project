\set QUIET on
\pset expanded off
\pset format wrapped
\pset columns 100
\set ON_ERROR_STOP on
\set QUIET off
SELECT book_id, isbn, title, publication_year,
       language_code, page_count, publisher_id, category_id
FROM public.books ORDER BY book_id;
