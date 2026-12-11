# Captiv Domain Brief

Day 1 deliverable · Captiv Performance Command Centre (CPCC) internship · Prepared by: Abinaya · Source: public information on captivtech.com, reviewed December 2026

## 1. Business overview

Captiv Techno Solutions was incorporated in December 2020 and is headquartered in Chennai, India. It builds and then operates the core systems that governments, banks and large enterprises rely on. Its positioning is "institutional performance engineering": rather than delivering a system and leaving, Captiv stays on to run and improve it, and each engagement is measured by how the system performs (via SLAs) rather than hours billed.

Headline figures published on the website: 5+ years of operation, 24+ live systems, 12+ countries, 4 continents, and 11 banks running on one African platform.

The problem Captiv says it solves: organisations already own ERP, cloud, automation and data platforms, but still suffer delayed decisions, rising costs, inefficient operations and poor visibility. Captiv's view is that systems are deployed once, but performance must be engineered continuously. This idea is the inspiration for our CPCC project.

## 2. The six performance engines

Captiv organises its offering as a five-layer stack, where each layer depends on the one below it.

| Layer | Engine | What it does | Typical capabilities |
|---|---|---|---|
| 1 · Foundation | SkyVerse | Cloud and infrastructure architected for performance | AWS / Azure / GCP, GPU infrastructure, FinOps, managed cloud |
| 2 · Execution | ProAug | Embedded Captiv engineers who own delivery outcomes inside the client (not staff augmentation) | Embedded teams, continuous delivery, SLA-backed outcomes |
| 3 · Operations | Optima 360 | Turns approvals, transactions and workflows into governed, measurable events | BPM / low-code, P2P, O2C, AP automation, RPA |
| 3 · Financial | AION | Full lifecycle of money movement for regulated institutions | Loan origination, collections, trade finance, SWIFT, GRC |
| 4 · Governance | SonicLynk | Compliance and control enforced at the point of action | Smart city, eGovernance, safe city, port systems, defence, fund monitoring |
| 5 · Intelligence | QLens | AI layer that turns institutional data into decisions | AI/ML, intelligent document processing (IDP), OCR, NLP, decision intelligence |

Engines are frequently combined in one engagement, for example AION + SonicLynk for public fund accountability, or Optima 360 + QLens for enterprise automation. Optima 360 is also described as the platform underneath AION. **Design implication:** one engagement can use many engines, so the database needs a many-to-many link table (engagement_engines).

## 3. Operating model: Assess → Design → Build → Run

| Step | Meaning | Example from the website |
|---|---|---|
| Assess | Find performance gaps and root causes; recommend the right engine(s) | Gulf sovereign ministry gained visibility into national logistics gaps |
| Design | Architect system layers for the client's scale and sector | GPU cloud architecture for a global SaaS company in the UAE |
| Build | Implement and own the outcome until it is live | Enterprise systems live across six major Indian ports |
| Run | Stay embedded, measure and improve continuously | Recurring platform revenue sustained across the African fintech portfolio |

Engagements can start as a new build ("build from scratch") or by taking over and extending existing systems (e.g. AION extending existing core banking in Africa).

## 4. Client sectors

Government and sovereign bodies; banking and financial services; manufacturing and automotive; enterprise / critical infrastructure; defence and security; smart city and public safety; maritime and ports; education; cloud and technology; telecom.

## 5. Regions and countries

| Region | Countries / locations listed | Published activity |
|---|---|---|
| India | Chennai, Bengaluru, Kolkata, Pondicherry, Tamil Nadu, Coimbatore | 10+ active deployments |
| Africa | Zambia, Mozambique, Zimbabwe, Tanzania, Uganda, DRC, Ghana | 13+ active clients |
| Middle East | Oman, UAE | 3+ strategic engagements |
| International | United Kingdom, USA, Singapore, Australia, Netherlands | 5+ global clients |

Note: India entries are cities/states, so for the database the India row becomes country "India" with cities stored separately (or ignored).

## 6. Listed client organisations (18)

Johnson Controls, Vertiv, Ford, Philips, Redington, Tech Mahindra, Indian Army, IIT Madras, NIT Calicut, Lion Finance, Xtenda Finance, Zamtel, FNB Zambia, BancABC, Tamil Nadu Police, Indian Ports Association, Government of Oman (MTCIT), Royal Enfield.

## 7. Published case studies (10)

| # | Case study | Region / country | Sector | Engine(s) |
|---|---|---|---|---|
| 1 | 6 Major Port Enterprise System | India | Maritime / Government | SonicLynk, ProAug* |
| 2 | National Port Community System | Oman | Sovereign Government | SonicLynk |
| 3 | Pan-African Financial Operating System (11 banks, 4 countries) | Africa | Banking | AION |
| 4 | Vendor Payment & Finance Automation (Ford) | USA | Automotive | Optima 360, QLens |
| 5 | Perimeter Security - Indian Army | India | Defence | SonicLynk |
| 6 | Central Bank Decision Support System | Africa | Sovereign / Banking regulation | QLens |
| 7 | Multi-Layer Enterprise Transformation (5 engagements) | India | Critical infrastructure | Optima 360, QLens* |
| 8 | GPU Cloud Infrastructure | UAE | Technology / SaaS | SkyVerse* |
| 9 | Urban Safety & Smart City (Chennai, Puducherry) | India | Smart City / Government | SonicLynk |
| 10 | IIT Madras & NIT Calicut Systems | India | Education | Optima 360* |

\* Engine inferred from the description and the engine pages; confirm with your mentor.

## 8. Business entities and processes (input for Day 2)

**Entities:** Region, Country, Sector, Client, Engine, Engagement (a live system for a client), Engagement–Engine link, Engineer, Metric / SLA reading, Incident, Lead (website enquiry).

**Key relationships:** a Region has many Countries; a Client belongs to one Country and one Sector; a Client has many Engagements; an Engagement uses one or more Engines; an Engagement has many SLA readings and Incidents; Engineers are assigned to Engagements.

**Core processes:** enquiry received ("Build with Captiv" form) → assessment → engagement created and engines assigned → build and go-live → run (SLA measured continuously, incidents raised and resolved) → reporting to leadership.

## 9. Data-source note

Everything above comes from public pages on captivtech.com (home, About, Our Work, engine pages, Careers, Contact). Contract values, SLA readings, incidents and engineer details are not published and will be illustrative sample data, clearly labelled, in later days. No logos or proprietary images are reused.
