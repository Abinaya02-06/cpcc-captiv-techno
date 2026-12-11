-- =====================================================================
-- CPCC - Captiv Performance Command Centre
-- File   : 01_schema_master.sql   (Day 3)
-- Author : Abinaya
-- Purpose: Create the 5 master tables: regions, countries, sectors,
--          engines, clients.
-- Repeatable: the DROP statements at the top remove old copies first,
--          so this script can be run again and again without errors.
-- =====================================================================

-- 1. Clean start: drop tables if they already exist.
--    Children are dropped before parents (clients -> countries -> regions).
--    CASCADE also removes anything that depends on the table.
DROP TABLE IF EXISTS clients   CASCADE;
DROP TABLE IF EXISTS engines   CASCADE;
DROP TABLE IF EXISTS sectors   CASCADE;
DROP TABLE IF EXISTS countries CASCADE;
DROP TABLE IF EXISTS regions   CASCADE;

-- 2. regions: the 4 geographic groups Captiv works in
CREATE TABLE regions (
    region_id   SERIAL       PRIMARY KEY,            -- auto-numbered ID
    name        VARCHAR(50)  NOT NULL UNIQUE          -- e.g. 'Africa'
);

-- 3. countries: each country belongs to exactly one region
CREATE TABLE countries (
    country_id  SERIAL       PRIMARY KEY,
    name        VARCHAR(80)  NOT NULL UNIQUE,         -- e.g. 'Zambia'
    region_id   INTEGER      NOT NULL
                REFERENCES regions (region_id)        -- foreign key
                ON DELETE RESTRICT                    -- can't delete a region that still has countries
);

-- 4. sectors: industry of a client
CREATE TABLE sectors (
    sector_id   SERIAL       PRIMARY KEY,
    name        VARCHAR(80)  NOT NULL UNIQUE          -- e.g. 'Banking'
);

-- 5. engines: Captiv's six performance engines
CREATE TABLE engines (
    engine_id   SERIAL       PRIMARY KEY,
    name        VARCHAR(50)  NOT NULL UNIQUE,         -- e.g. 'AION'
    layer       VARCHAR(50)  NOT NULL
                CHECK (layer IN ('Foundation', 'Execution', 'Operations',
                                 'Financial', 'Governance', 'Intelligence')),
    description TEXT
);

-- 6. clients: organisations Captiv works for
CREATE TABLE clients (
    client_id   SERIAL       PRIMARY KEY,
    name        VARCHAR(150) NOT NULL UNIQUE,         -- unique client name
    country_id  INTEGER      NOT NULL
                REFERENCES countries (country_id) ON DELETE RESTRICT,
    sector_id   INTEGER      NOT NULL
                REFERENCES sectors (sector_id)    ON DELETE RESTRICT,
    status      VARCHAR(10)  NOT NULL DEFAULT 'Active'
                CHECK (status IN ('Active', 'Inactive')),
    created_at  TIMESTAMP    NOT NULL DEFAULT now()   -- filled in automatically
);

-- 7. Quick check: list the tables that now exist
SELECT table_name
FROM   information_schema.tables
WHERE  table_schema = 'public'
ORDER  BY table_name;
