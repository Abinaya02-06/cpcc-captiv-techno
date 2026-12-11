# CPCC Data Dictionary (v1)

Day 2 deliverable · Prepared by: Abinaya · Matches ERD v1 (erd-v1.dbml)

Conventions: table names are lowercase plural; columns are snake_case; PK = primary key, FK = foreign key, NN = not null, UQ = unique.

## 1. regions
| Column | Type | Constraint | Description |
|---|---|---|---|
| region_id | SERIAL | PK | Unique ID of the region |
| name | VARCHAR(50) | NN, UQ | Region name: India, Africa, Middle East, International |

## 2. countries
| Column | Type | Constraint | Description |
|---|---|---|---|
| country_id | SERIAL | PK | Unique ID of the country |
| name | VARCHAR(80) | NN, UQ | Country name, e.g. Zambia |
| region_id | INTEGER | NN, FK → regions | Region the country belongs to |

## 3. sectors
| Column | Type | Constraint | Description |
|---|---|---|---|
| sector_id | SERIAL | PK | Unique ID of the sector |
| name | VARCHAR(80) | NN, UQ | Industry, e.g. Banking, Government, Defence |

## 4. engines
| Column | Type | Constraint | Description |
|---|---|---|---|
| engine_id | SERIAL | PK | Unique ID of the engine |
| name | VARCHAR(50) | NN, UQ | SkyVerse, ProAug, Optima 360, AION, SonicLynk, QLens |
| layer | VARCHAR(50) | NN | Stack layer, e.g. Foundation, Intelligence |
| description | TEXT | – | What the engine does |

## 5. clients
| Column | Type | Constraint | Description |
|---|---|---|---|
| client_id | SERIAL | PK | Unique ID of the client |
| name | VARCHAR(150) | NN, UQ | Client organisation name |
| country_id | INTEGER | NN, FK → countries | Country where the client is based |
| sector_id | INTEGER | NN, FK → sectors | Client's industry |
| created_at | TIMESTAMP | DEFAULT now() | When the record was created |

## 6. engagements
| Column | Type | Constraint | Description |
|---|---|---|---|
| engagement_id | SERIAL | PK | Unique ID of the engagement (live system) |
| client_id | INTEGER | NN, FK → clients | Client the system belongs to |
| title | VARCHAR(200) | NN | Name of the system / case study |
| status | VARCHAR(20) | NN, CHECK (Assess, Design, Build, Run, Closed) | Current stage |
| start_date | DATE | – | When work started |
| go_live_date | DATE | – | When the system went live |
| contract_value | NUMERIC(14,2) | CHECK ≥ 0 | Contract value (sample data) |
| is_case_study | BOOLEAN | DEFAULT false | true if listed on captivtech.com |

## 7. engagement_engines (link table)
| Column | Type | Constraint | Description |
|---|---|---|---|
| engagement_id | INTEGER | PK (part), FK → engagements | The engagement |
| engine_id | INTEGER | PK (part), FK → engines | An engine used in that engagement |

## 8. engineers
| Column | Type | Constraint | Description |
|---|---|---|---|
| engineer_id | SERIAL | PK | Unique ID of the engineer |
| full_name | VARCHAR(120) | NN | Engineer's name (sample) |
| email | VARCHAR(150) | NN, UQ | Work email |
| role | VARCHAR(60) | – | Developer, Architect, SRE, Analyst… |

## 9. engagement_engineers (link table)
| Column | Type | Constraint | Description |
|---|---|---|---|
| engagement_id | INTEGER | PK (part), FK → engagements | The engagement |
| engineer_id | INTEGER | PK (part), FK → engineers | Engineer assigned to it |
| assigned_on | DATE | – | Date of assignment |

## 10. metrics
| Column | Type | Constraint | Description |
|---|---|---|---|
| metric_id | SERIAL | PK | Unique ID of the SLA reading |
| engagement_id | INTEGER | NN, FK → engagements | Engagement being measured |
| metric_type | VARCHAR(50) | NN | e.g. Availability %, Response time (ms) |
| target_value | NUMERIC(10,2) | NN | SLA target |
| actual_value | NUMERIC(10,2) | NN | Measured value |
| recorded_at | TIMESTAMP | NN | When it was measured |

## 11. incidents
| Column | Type | Constraint | Description |
|---|---|---|---|
| incident_id | SERIAL | PK | Unique ID of the incident |
| engagement_id | INTEGER | NN, FK → engagements | Affected engagement |
| title | VARCHAR(200) | NN | Short description of the problem |
| severity | VARCHAR(10) | NN, CHECK (Low, Medium, High, Critical) | How serious it is |
| status | VARCHAR(20) | NN, CHECK (Open, Investigating, Resolved, Closed) | Current state |
| opened_at | TIMESTAMP | NN | When it was raised |
| resolved_at | TIMESTAMP | CHECK ≥ opened_at | When it was resolved (empty if open) |

## Relationships (cardinality)
| From | To | Type |
|---|---|---|
| regions | countries | 1 : N |
| countries | clients | 1 : N |
| sectors | clients | 1 : N |
| clients | engagements | 1 : N |
| engagements | engines | M : N (via engagement_engines) |
| engagements | engineers | M : N (via engagement_engineers) |
| engagements | metrics | 1 : N |
| engagements | incidents | 1 : N |
