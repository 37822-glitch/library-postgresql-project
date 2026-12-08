\set QUIET on
\pset expanded off
\pset format aligned
\set ON_ERROR_STOP on
\set QUIET off
CREATE INDEX idx_fines_assessed_id
ON fines (assessed_on, fine_id) INCLUDE (amount);
