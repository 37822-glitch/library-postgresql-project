\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
GRANT USAGE ON SCHEMA public TO library_members, librarians;

GRANT SELECT ON TABLE
    authors, publishers, categories, books, book_authors,
    book_copies, loans, fines
TO library_members;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE reservations
TO library_members;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public
TO librarians;
