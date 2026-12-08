\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE INDEX idx_book_copies_book_copy
ON book_copies (book_id, copy_id);
