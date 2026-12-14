-- =====================================================================
-- CPCC - Day 4 practice: UPDATE, DELETE, TRANSACTIONS, ON DELETE
-- Run AFTER 02_seed_data.sql.  Every change is undone with ROLLBACK,
-- so your data stays the same. Run it:
--   psql -U postgres -d cpcc -f database\02b_dml_practice.sql
-- =====================================================================

-- 1. UPDATE inside a transaction, then undo it
BEGIN;                                              -- start a transaction
UPDATE clients SET status = 'Inactive' WHERE name = 'Vertiv';
SELECT name, status FROM clients WHERE name = 'Vertiv';   -- shows Inactive
ROLLBACK;                                           -- undo: nothing is saved
SELECT name, status FROM clients WHERE name = 'Vertiv';   -- back to Active

-- 2. DELETE a sample engagement, then undo it
--    (its rows in engagement_engines disappear too: ON DELETE CASCADE)
BEGIN;
SELECT COUNT(*) AS links_before FROM engagement_engines;
DELETE FROM engagements WHERE title LIKE '[SAMPLE]%#01';
SELECT COUNT(*) AS links_after  FROM engagement_engines;  -- fewer rows
ROLLBACK;
SELECT COUNT(*) AS links_restored FROM engagement_engines;

-- 3. COMMIT makes a change permanent (kept as a comment so you choose):
-- BEGIN;
-- UPDATE engines SET description = description || ' (reviewed)' WHERE name = 'AION';
-- COMMIT;

-- 4. ON DELETE RESTRICT in action (try this ONE line by itself in psql).
--    It FAILS on purpose, because Ford still has engagements:
-- DELETE FROM clients WHERE name = 'Ford';
--    ERROR: update or delete on table "clients" violates foreign key constraint

-- 5. TRUNCATE empties a whole table fast. NEVER run it on real data!
--    (Seed script uses it so it can be re-run.)
-- TRUNCATE engagement_engines;
