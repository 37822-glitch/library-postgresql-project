\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT book_id, title, publication_year
FROM public.books WHERE book_id = 1;
SELECT book_id, title, publication_year
FROM public.books WHERE book_id = 2;
SELECT book_id, title, publication_year
FROM public.books WHERE book_id = 3;
SELECT book_id, title, publication_year
FROM public.books WHERE book_id = 1;
SELECT book_id, title, publication_year
FROM public.books WHERE book_id = 2;
