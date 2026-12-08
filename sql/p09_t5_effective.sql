\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT rolname,
       has_schema_privilege(rolname, 'public', 'USAGE') AS schema_usage,
       has_table_privilege(rolname, 'books', 'SELECT') AS read_books,
       has_table_privilege(rolname, 'books', 'UPDATE') AS update_books,
       has_table_privilege(rolname, 'reservations', 'INSERT') AS reserve,
       has_table_privilege(rolname, 'members', 'SELECT') AS read_members
FROM pg_catalog.pg_roles
WHERE rolname IN ('member_reader_1', 'member_reader_2',
                  'librarian_1', 'librarian_2')
ORDER BY rolname;
