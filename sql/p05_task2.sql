\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE ROLE member_reader_1 LOGIN PASSWORD 'LibraryDemoMember1!';
CREATE ROLE member_reader_2 LOGIN PASSWORD 'LibraryDemoMember2!';
CREATE ROLE librarian_1 LOGIN PASSWORD 'LibraryDemoStaff1!';
CREATE ROLE librarian_2 LOGIN PASSWORD 'LibraryDemoStaff2!';

GRANT library_members TO member_reader_1, member_reader_2;
GRANT librarians TO librarian_1, librarian_2;

SELECT g.rolname AS group_role, u.rolname AS user_role
FROM pg_auth_members AS membership
JOIN pg_roles AS g ON g.oid = membership.roleid
JOIN pg_roles AS u ON u.oid = membership.member
WHERE g.rolname IN ('library_members', 'librarians')
ORDER BY g.rolname, u.rolname;
