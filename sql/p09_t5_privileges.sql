\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT r.rolname AS group_role, c.relname AS table_name,
       string_agg(a.privilege_type, ', '
                  ORDER BY a.privilege_type) AS privileges
FROM pg_catalog.pg_class AS c
JOIN pg_catalog.pg_namespace AS n ON n.oid = c.relnamespace
CROSS JOIN LATERAL aclexplode(c.relacl) AS a
JOIN pg_catalog.pg_roles AS r ON r.oid = a.grantee
WHERE n.nspname = 'public' AND c.relkind = 'r'
  AND r.rolname IN ('library_members', 'librarians')
GROUP BY r.rolname, c.relname
ORDER BY r.rolname, c.relname;
