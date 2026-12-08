\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT fine_id, assessed_on, amount,
       SUM(amount) OVER (
           ORDER BY assessed_on, fine_id
           ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
       ) AS two_fine_total
FROM fines
ORDER BY assessed_on, fine_id;
