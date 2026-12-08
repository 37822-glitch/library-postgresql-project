\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT fine_id, assessed_on, amount,
       LAG(amount) OVER (
           ORDER BY assessed_on, fine_id
       ) AS previous_amount
FROM fines
ORDER BY assessed_on, fine_id;
