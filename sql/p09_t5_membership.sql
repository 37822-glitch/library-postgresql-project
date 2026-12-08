\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT g.rolname AS group_role, u.rolname AS member_role,
       m.admin_option, m.inherit_option, m.set_option
FROM pg_catalog.pg_auth_members AS m
JOIN pg_catalog.pg_roles AS g ON g.oid = m.roleid
JOIN pg_catalog.pg_roles AS u ON u.oid = m.member
WHERE g.rolname IN ('library_members', 'librarians')
ORDER BY g.rolname, u.rolname;
