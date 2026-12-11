# Captiv Business Entities & Processes

Day 1 deliverable · CPCC internship · Prepared by: Abinaya · Source: public pages of captivtech.com

## 1. Page-by-page study

| Page | What the page describes | Entities found |
|---|---|---|
| Home | Company positioning, headline figures, the six engines, Assess → Design → Build → Run, case studies, regions, client list, "Build with Captiv" call to action | Engine, Region, Country, Client, Engagement (case study), Lead |
| About | Founding (December 2020), Chennai headquarters, operating philosophy: build, then stay and run the system | Company context (no table needed) |
| Our Work | Delivered systems: who the client was, where, which sector, which engine(s), what result | Engagement, Client, Country, Sector, Engine |
| SkyVerse | Cloud and infrastructure layer | Engine, capabilities |
| ProAug | Embedded engineering teams that own delivery outcomes | Engine, Engineer |
| Optima 360 | Operations and workflow automation | Engine, capabilities |
| AION | Financial systems for regulated institutions | Engine, capabilities |
| SonicLynk | Governance, smart city, ports, defence | Engine, capabilities |
| QLens | AI, document processing and decision intelligence | Engine, capabilities |
| Careers | Roles and hiring at Captiv | Engineer (role, skills) |
| Contact | Enquiry form and office details | Lead (enquiry) |

## 2. Business entities

| Entity | Meaning | Key attributes | Data source |
|---|---|---|---|
| Region | Geographic group Captiv operates in | name (India, Africa, Middle East, International) | Public |
| Country | Country where a client is based | name, region | Public |
| Sector | Industry of a client | name (Banking, Government, Defence, Education...) | Public |
| Engine | One of Captiv's six performance engines | name, layer, description | Public |
| Client | Organisation Captiv works for | name, country, sector | Public (18 listed) |
| Engagement | A live system Captiv built and runs for a client | title, client, start date, status, contract value | Public for 10 case studies; dates and values are sample |
| Engagement–Engine | Which engines an engagement uses | engagement, engine | Public / inferred |
| Engineer | Captiv team member assigned to engagements | name, role, email | Sample |
| Metric (SLA reading) | Measured performance of an engagement | engagement, metric type, target, actual value, date | Sample |
| Incident | Problem affecting an engagement | engagement, title, severity, status, opened / resolved dates | Sample |
| Lead | Enquiry from the website form | name, organisation, email, region, message, date | Sample |

## 3. Relationships

A Region has many Countries. A Country has many Clients. A Sector has many Clients. A Client has many Engagements. An Engagement uses one or more Engines, and an Engine is used by many Engagements (many-to-many, via Engagement–Engine). An Engagement has many SLA readings and many Incidents. Engineers can be assigned to many Engagements.

## 4. Business processes

**Process 1: Lead to engagement.** A visitor submits the "Build with Captiv" enquiry → Captiv reviews the lead → assessment of the client's performance gaps → engine(s) recommended → engagement created for the client.

**Process 2: Engagement lifecycle (Assess → Design → Build → Run).** Assess the problem → design the system layers → build and go live → run: stay embedded and keep improving performance.

**Process 3: SLA monitoring.** During Run, performance readings are recorded for each engagement → each reading is compared with its target → SLA compliance % is calculated → shown to leadership on the dashboard.

**Process 4: Incident management.** A problem is raised against an engagement → Open → Investigating → Resolved → Closed → time to resolve feeds the reports.

**Process 5: Reporting.** Leadership views engagements, SLA performance and incidents by region, engine, sector and client.

## 5. How this feeds the project

The entities in section 2 become the database tables on Days 2–8. Processes 1, 3 and 4 become the enquiry form, SLA module and incident module, and process 5 becomes the dashboard and reports.
