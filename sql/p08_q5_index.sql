\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE INDEX idx_books_pages_id
ON books (page_count DESC, book_id) INCLUDE (title);
