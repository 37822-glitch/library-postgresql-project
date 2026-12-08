\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
COPY (
    SELECT jsonb_agg(to_jsonb(book_row) ORDER BY book_id)
    FROM (
        SELECT book_id, isbn, title, publication_year, language_code,
               page_count, publisher_id, category_id
        FROM books
    ) AS book_row
) TO '/exports/books.json';
