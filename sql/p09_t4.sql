\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT rolname, rolcanlogin AS login, rolinherit AS inherit,
       rolsuper AS superuser, rolcreatedb AS create_db,
       rolcreaterole AS create_role
FROM pg_catalog.pg_roles
WHERE rolname IN (
    'library_members', 'librarians',
    'member_reader_1', 'member_reader_2',
    'librarian_1', 'librarian_2'
)
ORDER BY rolname;
