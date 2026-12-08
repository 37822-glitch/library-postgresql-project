\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT current_database() AS database_name,
       count(*) AS books_rows FROM public.books;
