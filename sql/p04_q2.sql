\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
SELECT fine_id, amount,
       ROUND(AVG(amount) OVER (
           ORDER BY amount
           RANGE BETWEEN 2 PRECEDING AND 2 FOLLOWING
       ), 2) AS nearby_average
FROM fines
ORDER BY amount, fine_id;
