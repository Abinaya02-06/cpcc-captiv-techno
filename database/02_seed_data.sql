-- =====================================================================
-- CPCC - Captiv Performance Command Centre
-- File   : 02_seed_data.sql   (Day 4)
-- Author : Abinaya
-- Run    : psql -U postgres -d cpcc -f database\02_seed_data.sql
-- Needs  : 01_schema_master.sql must have been run first.
--
-- DATA SOURCE NOTE
--   PUBLIC  : regions, countries, sectors, engines, the 18 listed clients and
--             the 10 case-study titles come from public pages on captivtech.com.
--             (Which country/sector each client belongs to was assigned from
--              general knowledge - verify with your mentor.)
--   PLACEHOLDER: 3 clients named '(unnamed)' stand in for case studies whose
--             client is not named on the website.
--   SAMPLE  : the 40 engagements whose title starts with [SAMPLE] are made-up,
--             illustrative records. Their dates, statuses and contract values
--             are NOT real. They are marked data_source = 'Sample'.
-- Repeatable: the script empties the tables first, so it can be re-run.
-- =====================================================================

-- ---------- PART 1: create the two new tables --------------------------
DROP TABLE IF EXISTS engagement_engines CASCADE;
DROP TABLE IF EXISTS engagements        CASCADE;

CREATE TABLE engagements (
    engagement_id  SERIAL        PRIMARY KEY,
    client_id      INTEGER       NOT NULL
                   REFERENCES clients (client_id) ON DELETE RESTRICT,
    title          VARCHAR(200)  NOT NULL UNIQUE,
    status         VARCHAR(20)   NOT NULL
                   CHECK (status IN ('Assess','Design','Build','Run','Closed')),
    start_date     DATE,
    go_live_date   DATE,
    contract_value NUMERIC(14,2) CHECK (contract_value >= 0),
    is_case_study  BOOLEAN       NOT NULL DEFAULT false,
    data_source    VARCHAR(10)   NOT NULL DEFAULT 'Sample'
                   CHECK (data_source IN ('Public','Sample')),
    CHECK (go_live_date IS NULL OR start_date IS NULL OR go_live_date >= start_date)
);

-- link table: many engagements <-> many engines
CREATE TABLE engagement_engines (
    engagement_id  INTEGER NOT NULL
                   REFERENCES engagements (engagement_id) ON DELETE CASCADE,
    engine_id      INTEGER NOT NULL
                   REFERENCES engines (engine_id)         ON DELETE RESTRICT,
    PRIMARY KEY (engagement_id, engine_id)
);

-- ---------- PART 2: empty everything so the script is repeatable -------
TRUNCATE engagement_engines, engagements, clients, sectors, engines,
         countries, regions RESTART IDENTITY CASCADE;

-- ---------- PART 3: seed the master tables (PUBLIC data) ---------------
INSERT INTO regions (name) VALUES
    ('India'),
    ('Africa'),
    ('Middle East'),
    ('International');

INSERT INTO countries (name, region_id) VALUES
    ('India', (SELECT region_id FROM regions WHERE name = 'India')),
    ('Zambia', (SELECT region_id FROM regions WHERE name = 'Africa')),
    ('Mozambique', (SELECT region_id FROM regions WHERE name = 'Africa')),
    ('Zimbabwe', (SELECT region_id FROM regions WHERE name = 'Africa')),
    ('Tanzania', (SELECT region_id FROM regions WHERE name = 'Africa')),
    ('Uganda', (SELECT region_id FROM regions WHERE name = 'Africa')),
    ('DRC', (SELECT region_id FROM regions WHERE name = 'Africa')),
    ('Ghana', (SELECT region_id FROM regions WHERE name = 'Africa')),
    ('Oman', (SELECT region_id FROM regions WHERE name = 'Middle East')),
    ('UAE', (SELECT region_id FROM regions WHERE name = 'Middle East')),
    ('United Kingdom', (SELECT region_id FROM regions WHERE name = 'International')),
    ('USA', (SELECT region_id FROM regions WHERE name = 'International')),
    ('Singapore', (SELECT region_id FROM regions WHERE name = 'International')),
    ('Australia', (SELECT region_id FROM regions WHERE name = 'International')),
    ('Netherlands', (SELECT region_id FROM regions WHERE name = 'International'));

INSERT INTO sectors (name) VALUES
    ('Government & Sovereign'),
    ('Banking & Financial Services'),
    ('Manufacturing & Automotive'),
    ('Enterprise & Critical Infrastructure'),
    ('Defence & Security'),
    ('Smart City & Public Safety'),
    ('Maritime & Ports'),
    ('Education'),
    ('Cloud & Technology'),
    ('Telecom');

INSERT INTO engines (name, layer, description) VALUES
    ('SkyVerse', 'Foundation', 'Cloud and infrastructure architected for performance: AWS/Azure/GCP, GPU infrastructure, FinOps, managed cloud.'),
    ('ProAug', 'Execution', 'Embedded Captiv engineers who own delivery outcomes inside the client; SLA-backed, not staff augmentation.'),
    ('Optima 360', 'Operations', 'Turns approvals, transactions and workflows into governed, measurable events: BPM, P2P, O2C, RPA.'),
    ('AION', 'Financial', 'Full lifecycle of money movement for regulated institutions: lending, collections, trade finance, SWIFT, GRC.'),
    ('SonicLynk', 'Governance', 'Compliance and control enforced at the point of action: smart city, eGovernance, ports, defence.'),
    ('QLens', 'Intelligence', 'AI layer that turns institutional data into decisions: ML, IDP, OCR, NLP, decision intelligence.');

-- 18 clients listed on the website
INSERT INTO clients (name, country_id, sector_id) VALUES
    ('Johnson Controls', (SELECT country_id FROM countries WHERE name = 'USA'), (SELECT sector_id FROM sectors WHERE name = 'Enterprise & Critical Infrastructure')),
    ('Vertiv', (SELECT country_id FROM countries WHERE name = 'USA'), (SELECT sector_id FROM sectors WHERE name = 'Enterprise & Critical Infrastructure')),
    ('Ford', (SELECT country_id FROM countries WHERE name = 'USA'), (SELECT sector_id FROM sectors WHERE name = 'Manufacturing & Automotive')),
    ('Philips', (SELECT country_id FROM countries WHERE name = 'Netherlands'), (SELECT sector_id FROM sectors WHERE name = 'Enterprise & Critical Infrastructure')),
    ('Redington', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Enterprise & Critical Infrastructure')),
    ('Tech Mahindra', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Cloud & Technology')),
    ('Indian Army', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Defence & Security')),
    ('IIT Madras', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Education')),
    ('NIT Calicut', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Education')),
    ('Lion Finance', (SELECT country_id FROM countries WHERE name = 'Zambia'), (SELECT sector_id FROM sectors WHERE name = 'Banking & Financial Services')),
    ('Xtenda Finance', (SELECT country_id FROM countries WHERE name = 'Zambia'), (SELECT sector_id FROM sectors WHERE name = 'Banking & Financial Services')),
    ('Zamtel', (SELECT country_id FROM countries WHERE name = 'Zambia'), (SELECT sector_id FROM sectors WHERE name = 'Telecom')),
    ('FNB Zambia', (SELECT country_id FROM countries WHERE name = 'Zambia'), (SELECT sector_id FROM sectors WHERE name = 'Banking & Financial Services')),
    ('BancABC', (SELECT country_id FROM countries WHERE name = 'Zimbabwe'), (SELECT sector_id FROM sectors WHERE name = 'Banking & Financial Services')),
    ('Tamil Nadu Police', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Smart City & Public Safety')),
    ('Indian Ports Association', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Maritime & Ports')),
    ('Government of Oman (MTCIT)', (SELECT country_id FROM countries WHERE name = 'Oman'), (SELECT sector_id FROM sectors WHERE name = 'Government & Sovereign')),
    ('Royal Enfield', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Manufacturing & Automotive'));

-- 3 PLACEHOLDER clients for case studies where the website names no client
INSERT INTO clients (name, country_id, sector_id) VALUES
    ('Central Bank (unnamed)', (SELECT country_id FROM countries WHERE name = 'Zambia'), (SELECT sector_id FROM sectors WHERE name = 'Government & Sovereign')),
    ('Critical Infrastructure Enterprise (unnamed)', (SELECT country_id FROM countries WHERE name = 'India'), (SELECT sector_id FROM sectors WHERE name = 'Enterprise & Critical Infrastructure')),
    ('Global SaaS Company (unnamed)', (SELECT country_id FROM countries WHERE name = 'UAE'), (SELECT sector_id FROM sectors WHERE name = 'Cloud & Technology'));

-- ---------- PART 4: engagements ----------------------------------------
-- 4a. The 10 case studies listed on the website (PUBLIC titles)
INSERT INTO engagements (client_id, title, status, is_case_study, data_source) VALUES
    ((SELECT client_id FROM clients WHERE name = 'Indian Ports Association'), '6 Major Port Enterprise System', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'Government of Oman (MTCIT)'), 'National Port Community System', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'BancABC'), 'Pan-African Financial Operating System', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'Ford'), 'Vendor Payment & Finance Automation', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'Indian Army'), 'Perimeter Security - Indian Army', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'Central Bank (unnamed)'), 'Central Bank Decision Support System', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'Critical Infrastructure Enterprise (unnamed)'), 'Multi-Layer Enterprise Transformation', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'Global SaaS Company (unnamed)'), 'GPU Cloud Infrastructure', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'Tamil Nadu Police'), 'Urban Safety & Smart City (Chennai, Puducherry)', 'Run', true, 'Public'),
    ((SELECT client_id FROM clients WHERE name = 'IIT Madras'), 'IIT Madras & NIT Calicut Systems', 'Run', true, 'Public');

-- 4b. 40 SAMPLE engagements (illustrative values - NOT real)
INSERT INTO engagements (client_id, title, status, start_date, go_live_date, contract_value, is_case_study, data_source) VALUES
    ((SELECT client_id FROM clients WHERE name = 'Johnson Controls'), '[SAMPLE] Johnson Controls - Managed Cloud Operations #01', 'Build', '2022-07-21', NULL, 440000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Vertiv'), '[SAMPLE] Vertiv - Invoice Document AI #02', 'Assess', '2025-02-12', NULL, 3180000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Ford'), '[SAMPLE] Ford - Procure-to-Pay Automation #03', 'Assess', '2025-04-02', NULL, 640000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Philips'), '[SAMPLE] Philips - Managed Cloud Operations #04', 'Run', '2024-02-08', '2025-02-18', 2370000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Redington'), '[SAMPLE] Redington - Invoice Document AI #05', 'Assess', '2025-02-08', NULL, 3420000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Tech Mahindra'), '[SAMPLE] Tech Mahindra - GPU Capacity Planning #06', 'Run', '2025-01-19', '2026-10-13', 450000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Indian Army'), '[SAMPLE] Indian Army - Embedded Delivery Team #07', 'Design', '2021-09-28', NULL, 880000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'IIT Madras'), '[SAMPLE] IIT Madras - Admissions Workflow #08', 'Build', '2024-03-18', NULL, 800000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'NIT Calicut'), '[SAMPLE] NIT Calicut - Campus Cloud #09', 'Run', '2023-09-27', '2024-11-06', 720000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Lion Finance'), '[SAMPLE] Lion Finance - Fraud Analytics #10', 'Run', '2025-11-07', '2026-06-04', 3000000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Xtenda Finance'), '[SAMPLE] Xtenda Finance - Core Banking Extension #11', 'Run', '2021-10-02', '2022-10-07', 2740000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Zamtel'), '[SAMPLE] Zamtel - Billing Reconciliation #12', 'Run', '2025-07-25', '2026-06-15', 3190000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'FNB Zambia'), '[SAMPLE] FNB Zambia - Collections Automation #13', 'Run', '2023-05-08', '2024-03-23', 1440000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'BancABC'), '[SAMPLE] BancABC - Fraud Analytics #14', 'Assess', '2025-05-17', NULL, 2730000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Tamil Nadu Police'), '[SAMPLE] Tamil Nadu Police - Incident Response System #15', 'Build', '2024-05-20', NULL, 570000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Indian Ports Association'), '[SAMPLE] Indian Ports Association - Port Logistics Analytics #16', 'Assess', '2025-07-06', NULL, 1950000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Government of Oman (MTCIT)'), '[SAMPLE] Government of Oman (MTCIT) - Citizen Services Cloud #17', 'Design', '2024-07-02', NULL, 3620000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Royal Enfield'), '[SAMPLE] Royal Enfield - Procure-to-Pay Automation #18', 'Assess', '2025-10-26', NULL, 1800000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Central Bank (unnamed)'), '[SAMPLE] Central Bank (unnamed) - Fund Monitoring System #19', 'Build', '2023-10-16', NULL, 3160000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Critical Infrastructure Enterprise (unnamed)'), '[SAMPLE] Critical Infrastructure Enterprise (unnamed) - Invoice Document AI #20', 'Run', '2021-02-09', '2022-08-23', 3600000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Global SaaS Company (unnamed)'), '[SAMPLE] Global SaaS Company (unnamed) - GPU Capacity Planning #21', 'Assess', '2021-12-23', NULL, 1780000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Johnson Controls'), '[SAMPLE] Johnson Controls - Invoice Document AI #22', 'Run', '2025-11-27', '2026-08-10', 3860000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Vertiv'), '[SAMPLE] Vertiv - Workflow Automation #23', 'Run', '2023-01-15', '2024-06-06', 3320000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Ford'), '[SAMPLE] Ford - Dealer Analytics #24', 'Assess', '2024-01-07', NULL, 1670000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Philips'), '[SAMPLE] Philips - Invoice Document AI #25', 'Design', '2022-07-13', NULL, 2740000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Redington'), '[SAMPLE] Redington - Workflow Automation #26', 'Assess', '2022-08-13', NULL, 3010000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Tech Mahindra'), '[SAMPLE] Tech Mahindra - GPU Capacity Planning #27', 'Build', '2022-07-28', NULL, 3010000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Indian Army'), '[SAMPLE] Indian Army - Embedded Delivery Team #28', 'Build', '2024-06-22', NULL, 2140000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'IIT Madras'), '[SAMPLE] IIT Madras - Admissions Workflow #29', 'Design', '2022-02-06', NULL, 970000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'NIT Calicut'), '[SAMPLE] NIT Calicut - Campus Cloud #30', 'Design', '2022-01-16', NULL, 3210000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Lion Finance'), '[SAMPLE] Lion Finance - Loan Origination Platform #31', 'Design', '2023-05-01', NULL, 940000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Xtenda Finance'), '[SAMPLE] Xtenda Finance - Collections Automation #32', 'Run', '2025-06-20', '2026-10-11', 840000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Zamtel'), '[SAMPLE] Zamtel - Billing Reconciliation #33', 'Run', '2025-10-21', '2026-11-24', 470000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'FNB Zambia'), '[SAMPLE] FNB Zambia - Core Banking Extension #34', 'Run', '2025-07-13', '2026-07-13', 730000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'BancABC'), '[SAMPLE] BancABC - Loan Origination Platform #35', 'Run', '2024-01-07', '2025-02-07', 2450000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Tamil Nadu Police'), '[SAMPLE] Tamil Nadu Police - Incident Response System #36', 'Design', '2021-06-20', NULL, 460000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Indian Ports Association'), '[SAMPLE] Indian Ports Association - Port Logistics Analytics #37', 'Assess', '2021-10-05', NULL, 2940000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Government of Oman (MTCIT)'), '[SAMPLE] Government of Oman (MTCIT) - eGovernance Portal #38', 'Assess', '2023-10-01', NULL, 560000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Royal Enfield'), '[SAMPLE] Royal Enfield - Dealer Analytics #39', 'Design', '2025-07-05', NULL, 3440000, false, 'Sample'),
    ((SELECT client_id FROM clients WHERE name = 'Central Bank (unnamed)'), '[SAMPLE] Central Bank (unnamed) - Citizen Services Cloud #40', 'Build', '2023-10-12', NULL, 2620000, false, 'Sample');

-- ---------- PART 5: which engines each engagement uses -----------------
-- Bulk insert: match each (title, engine) pair to the real IDs.
INSERT INTO engagement_engines (engagement_id, engine_id)
SELECT e.engagement_id, g.engine_id
FROM (VALUES
    ('6 Major Port Enterprise System', 'SonicLynk'),
    ('6 Major Port Enterprise System', 'ProAug'),
    ('National Port Community System', 'SonicLynk'),
    ('Pan-African Financial Operating System', 'AION'),
    ('Vendor Payment & Finance Automation', 'Optima 360'),
    ('Vendor Payment & Finance Automation', 'QLens'),
    ('Perimeter Security - Indian Army', 'SonicLynk'),
    ('Central Bank Decision Support System', 'QLens'),
    ('Multi-Layer Enterprise Transformation', 'Optima 360'),
    ('Multi-Layer Enterprise Transformation', 'QLens'),
    ('GPU Cloud Infrastructure', 'SkyVerse'),
    ('Urban Safety & Smart City (Chennai, Puducherry)', 'SonicLynk'),
    ('IIT Madras & NIT Calicut Systems', 'Optima 360'),
    ('[SAMPLE] Johnson Controls - Managed Cloud Operations #01', 'SkyVerse'),
    ('[SAMPLE] Johnson Controls - Managed Cloud Operations #01', 'ProAug'),
    ('[SAMPLE] Vertiv - Invoice Document AI #02', 'QLens'),
    ('[SAMPLE] Ford - Procure-to-Pay Automation #03', 'Optima 360'),
    ('[SAMPLE] Philips - Managed Cloud Operations #04', 'SkyVerse'),
    ('[SAMPLE] Philips - Managed Cloud Operations #04', 'ProAug'),
    ('[SAMPLE] Redington - Invoice Document AI #05', 'QLens'),
    ('[SAMPLE] Tech Mahindra - GPU Capacity Planning #06', 'SkyVerse'),
    ('[SAMPLE] Indian Army - Embedded Delivery Team #07', 'ProAug'),
    ('[SAMPLE] IIT Madras - Admissions Workflow #08', 'Optima 360'),
    ('[SAMPLE] NIT Calicut - Campus Cloud #09', 'SkyVerse'),
    ('[SAMPLE] Lion Finance - Fraud Analytics #10', 'QLens'),
    ('[SAMPLE] Xtenda Finance - Core Banking Extension #11', 'AION'),
    ('[SAMPLE] Xtenda Finance - Core Banking Extension #11', 'ProAug'),
    ('[SAMPLE] Zamtel - Billing Reconciliation #12', 'Optima 360'),
    ('[SAMPLE] Zamtel - Billing Reconciliation #12', 'QLens'),
    ('[SAMPLE] FNB Zambia - Collections Automation #13', 'AION'),
    ('[SAMPLE] FNB Zambia - Collections Automation #13', 'Optima 360'),
    ('[SAMPLE] BancABC - Fraud Analytics #14', 'QLens'),
    ('[SAMPLE] Tamil Nadu Police - Incident Response System #15', 'SonicLynk'),
    ('[SAMPLE] Indian Ports Association - Port Logistics Analytics #16', 'QLens'),
    ('[SAMPLE] Indian Ports Association - Port Logistics Analytics #16', 'SonicLynk'),
    ('[SAMPLE] Government of Oman (MTCIT) - Citizen Services Cloud #17', 'SkyVerse'),
    ('[SAMPLE] Government of Oman (MTCIT) - Citizen Services Cloud #17', 'SonicLynk'),
    ('[SAMPLE] Royal Enfield - Procure-to-Pay Automation #18', 'Optima 360'),
    ('[SAMPLE] Central Bank (unnamed) - Fund Monitoring System #19', 'SonicLynk'),
    ('[SAMPLE] Central Bank (unnamed) - Fund Monitoring System #19', 'AION'),
    ('[SAMPLE] Critical Infrastructure Enterprise (unnamed) - Invoice Document AI #20', 'QLens'),
    ('[SAMPLE] Global SaaS Company (unnamed) - GPU Capacity Planning #21', 'SkyVerse'),
    ('[SAMPLE] Johnson Controls - Invoice Document AI #22', 'QLens'),
    ('[SAMPLE] Vertiv - Workflow Automation #23', 'Optima 360'),
    ('[SAMPLE] Vertiv - Workflow Automation #23', 'QLens'),
    ('[SAMPLE] Ford - Dealer Analytics #24', 'QLens'),
    ('[SAMPLE] Philips - Invoice Document AI #25', 'QLens'),
    ('[SAMPLE] Redington - Workflow Automation #26', 'Optima 360'),
    ('[SAMPLE] Redington - Workflow Automation #26', 'QLens'),
    ('[SAMPLE] Tech Mahindra - GPU Capacity Planning #27', 'SkyVerse'),
    ('[SAMPLE] Indian Army - Embedded Delivery Team #28', 'ProAug'),
    ('[SAMPLE] IIT Madras - Admissions Workflow #29', 'Optima 360'),
    ('[SAMPLE] NIT Calicut - Campus Cloud #30', 'SkyVerse'),
    ('[SAMPLE] Lion Finance - Loan Origination Platform #31', 'AION'),
    ('[SAMPLE] Xtenda Finance - Collections Automation #32', 'AION'),
    ('[SAMPLE] Xtenda Finance - Collections Automation #32', 'Optima 360'),
    ('[SAMPLE] Zamtel - Billing Reconciliation #33', 'Optima 360'),
    ('[SAMPLE] Zamtel - Billing Reconciliation #33', 'QLens'),
    ('[SAMPLE] FNB Zambia - Core Banking Extension #34', 'AION'),
    ('[SAMPLE] FNB Zambia - Core Banking Extension #34', 'ProAug'),
    ('[SAMPLE] BancABC - Loan Origination Platform #35', 'AION'),
    ('[SAMPLE] Tamil Nadu Police - Incident Response System #36', 'SonicLynk'),
    ('[SAMPLE] Indian Ports Association - Port Logistics Analytics #37', 'QLens'),
    ('[SAMPLE] Indian Ports Association - Port Logistics Analytics #37', 'SonicLynk'),
    ('[SAMPLE] Government of Oman (MTCIT) - eGovernance Portal #38', 'SonicLynk'),
    ('[SAMPLE] Royal Enfield - Dealer Analytics #39', 'QLens'),
    ('[SAMPLE] Central Bank (unnamed) - Citizen Services Cloud #40', 'SkyVerse'),
    ('[SAMPLE] Central Bank (unnamed) - Citizen Services Cloud #40', 'SonicLynk')
) AS v (title, engine_name)
JOIN engagements e ON e.title = v.title
JOIN engines     g ON g.name  = v.engine_name;

-- ---------- PART 6: row-count verification -----------------------------
SELECT 'regions' AS table_name, COUNT(*) AS row_count FROM regions
UNION ALL SELECT 'countries',          COUNT(*) FROM countries
UNION ALL SELECT 'sectors',            COUNT(*) FROM sectors
UNION ALL SELECT 'engines',            COUNT(*) FROM engines
UNION ALL SELECT 'clients',            COUNT(*) FROM clients
UNION ALL SELECT 'engagements',        COUNT(*) FROM engagements
UNION ALL SELECT 'engagement_engines', COUNT(*) FROM engagement_engines
UNION ALL SELECT '*** TOTAL ***', (
      (SELECT COUNT(*) FROM regions)  + (SELECT COUNT(*) FROM countries)
    + (SELECT COUNT(*) FROM sectors)  + (SELECT COUNT(*) FROM engines)
    + (SELECT COUNT(*) FROM clients)  + (SELECT COUNT(*) FROM engagements)
    + (SELECT COUNT(*) FROM engagement_engines));

-- Public vs sample split
SELECT data_source, COUNT(*) AS engagements
FROM   engagements
GROUP  BY data_source
ORDER  BY data_source;
