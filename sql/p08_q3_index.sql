\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE INDEX idx_books_publication_id
ON books (publication_year, book_id) INCLUDE (title);
