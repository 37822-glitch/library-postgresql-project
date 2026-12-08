\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP off
\set QUIET off
SET ROLE member_reader_2;
SELECT COUNT(*) FROM members;
RESET ROLE;
