\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT bc.copy_id, bc.availability_status, b.page_count,
       ROUND(AVG(b.page_count) OVER (
           PARTITION BY bc.availability_status
       ), 2) AS average_pages_in_status
FROM book_copies AS bc
JOIN books AS b ON b.book_id = bc.book_id
ORDER BY bc.availability_status, bc.copy_id;
