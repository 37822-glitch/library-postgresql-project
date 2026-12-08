\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE ROLE library_members;
CREATE ROLE librarians NOINHERIT;

SELECT rolname, rolinherit
FROM pg_roles
WHERE rolname IN ('library_members', 'librarians')
ORDER BY rolname;
