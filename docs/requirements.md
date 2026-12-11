# CPCC Requirements (v1)

Day 2 deliverable · Prepared by: Abinaya

## Functional requirements (what the system does)

| ID | Requirement |
|---|---|
| FR-01 | The system shall store Captiv's regions and the countries in each region. |
| FR-02 | The system shall store client sectors. |
| FR-03 | The system shall store the six performance engines with their layer and description. |
| FR-04 | Users shall be able to add, view, edit and delete clients, each linked to one country and one sector. |
| FR-05 | Users shall be able to create engagements (live systems) for a client. |
| FR-06 | Each engagement shall be linked to one or more engines. |
| FR-07 | Each engagement shall have a status: Assess, Design, Build, Run or Closed. |
| FR-08 | Users shall be able to assign engineers to engagements. |
| FR-09 | The system shall record SLA metric readings (target and actual value) for each engagement. |
| FR-10 | The system shall calculate SLA compliance % per engagement, engine and region. |
| FR-11 | Users shall be able to log incidents against an engagement with severity and status. |
| FR-12 | The system shall track incident resolution time (opened to resolved). |
| FR-13 | The dashboard shall show totals: clients, live engagements, open incidents and average SLA compliance. |
| FR-14 | Users shall be able to filter engagements by region, country, sector and engine. |
| FR-15 | The system shall flag which engagements are public case studies from captivtech.com. |
| FR-16 | Website visitors shall be able to submit an enquiry (lead) through a "Build with Captiv" form. |
| FR-17 | Users shall log in with an email and password before accessing the dashboard. |

## Non-functional requirements (how well it works)

| ID | Requirement |
|---|---|
| NFR-01 | Passwords shall be stored hashed (never as plain text). |
| NFR-02 | Dashboard pages shall load in under 2 seconds with the sample data. |
| NFR-03 | The database shall enforce data integrity with primary keys, foreign keys and CHECK constraints. |
| NFR-04 | The interface shall work on desktop and mobile screen sizes. |
| NFR-05 | All sample (non-public) data shall be clearly labelled as illustrative. |
| NFR-06 | Code shall be version-controlled in Git with a commit for every working day. |
