\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT copy_id, book_id, inventory_code,
       NTH_VALUE(inventory_code, 2) OVER (
           PARTITION BY book_id
           ORDER BY copy_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
       ) AS second_copy_code
FROM book_copies
ORDER BY book_id, copy_id;
