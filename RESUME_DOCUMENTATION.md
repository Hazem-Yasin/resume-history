# Resume Ecosystem Master Reference & ERD Documentation

This document serves as the **central reference manual, Entity-Relationship Diagram (ERD), and cross-reference catalog** for the modular resume suite. It maps each career track, resume template, company experience, project, skill set, and live editing tools.

---

## 1. High-Level Architecture & ERD

```mermaid
erDiagram
    CAREER_TRACK ||--|{ RESUME_TEMPLATE : implements
    RESUME_TEMPLATE ||--|{ RESUME_SECTION : structures
    RESUME_SECTION ||--o{ WORK_EXPERIENCE : presents
    RESUME_SECTION ||--o{ PROJECT_ENTRY : showcases
    RESUME_SECTION ||--o{ SKILL_GROUP : categorizes

    WORK_EXPERIENCE }o--o{ PROJECT_ENTRY : develops
    PROJECT_ENTRY }o--o{ TECH_STACK : utilizes

    CAREER_TRACK {
        string track_id PK "fullstack | backend | data_eng | it_support_customer_service"
        string track_name "Target Professional Domain"
        string primary_value "Core value proposition"
    }

    RESUME_TEMPLATE {
        string file_name PK "01_fullstack_developer.tex | 02_backend_developer.tex | 03_data_engineer.tex | 04_it_support_customer_service.tex"
        string track_id FK "Career Track"
        string layout "Single-page LaTeX"
    }

    WORK_EXPERIENCE {
        string company PK "IBM | Smartly Techs | Concentrix | Raya CX | Teleconnect | Egyliere"
        string tailored_role "Domain-tailored title"
        string duration "Dates of tenure"
        string core_impact "Quantified metric (CSAT, latency, query speed)"
    }

    PROJECT_ENTRY {
        string project_id PK "QuizBee | BreakBaton | DiscountRadar360 | Queue Catcher | AssetDesk | SprintBoard | OrderStream | SalesFlow | SupportKit"
        string origin "IBM Internal | GitHub Public | Portfolio"
        string repo_url "Repository link"
    }

    TECH_STACK {
        string tech_name PK "C# | .NET Core | MAUI | Unity | Maya | Blender | Python | SQL Server | MySQL | Angular | React | Docker | Azure | AWS"
        string domain "GameDev | 3DArt | Backend | Database | Frontend | Cloud | DevOps"
    }
```

---

## 2. Interactive Tools & Editors

* **[`resume_studio.html`](resume_studio.html)** — **Live Overleaf-Style Resume Studio & Compiler:**
  * **Interactive LaTeX Editor:** Line numbers, syntax-aware live editing, undo/redo, auto-recompiling.
  * **Real-Time Live Sheet Preview:** HTML approximation of the LaTeX layout. Use the compiled PDFs linked on the landing page for final formatting and page count.
  * **Export & Print Tools:** One-click "Copy LaTeX Code" (to paste into chats for quick modifications), "Download .tex", and "Print / Save as PDF".
  * Preloaded with the 4 active resumes (in `resumes/`) in a single dropdown. After editing a `.tex` file, run `node scripts/sync-studio.cjs` and `powershell -ExecutionPolicy Bypass -File scripts/build-pdfs.ps1` to refresh the embedded sources and downloadable PDFs.
* **[`resume_erd_reference.html`](resume_erd_reference.html)** — **Interactive Visual ERD & Knowledge Matrix:**
  * Interactive database schema cards, entity flows, and searchable tables for projects, companies, and skills.

---

## 3. Target Resume Suites & Purpose Matrix

| Template File | Target Track | Core Tech / Focus | Highlighted Projects & Experience |
|---|---|---|---|
| [`resumes/01_fullstack_developer.tex`](resumes/01_fullstack_developer.tex) | **Full-Stack Developer** (Priority 1) | C#, ASP.NET Core, Angular, React, SQL Server, MySQL, Docker, CI/CD | IBM internal projects: `QuizBee`, `Queue Catcher`, `BreakBaton`; portfolio: `AssetDesk`, `SprintBoard` |
| [`resumes/02_backend_developer.tex`](resumes/02_backend_developer.tex) | **Backend Developer** (Priority 2) | C#, ASP.NET Core, EF Core, SQL, xUnit, RabbitMQ, Redis | `AssetDesk`, `OrderStream`, `QuizBee`, `DiscountRadar360` |
| [`resumes/03_data_engineer.tex`](resumes/03_data_engineer.tex) | **Data Engineer** (Priority 3) | Python, SQL, incremental ETL, star schema, SCD Type 2, data quality | `SalesFlow`, QuizBee reporting, SQL Server tuning |
| [`resumes/04_it_support_customer_service.tex`](resumes/04_it_support_customer_service.tex) | **IT Support & Customer Service** (Priority 4) | L1 support, ServiceNow, CRM, Windows diagnostics, PowerShell | `SupportKit`, IBM, Concentrix, Raya CX, Teleconnect, Egylière |

> **Archive:** the previous six tracks (backend, cloud/devops, game dev, plus older full-stack/data/customer-service versions) are kept in [`archive/`](archive/) and in git history. The game-dev (Unity/Maya/Blender) content only exists there.

---

**Support applications:** For customer service, lead with English/Arabic, CRM, and multichannel support. For application support, lead with incident triage, logs, escalation, and demonstrated SQL/API tooling. Use the same source as a base for both.

## 3.1 Portfolio Repositories (built from the Egypt market gap analysis)

| Repo | Fills this gap | Stack | Verified by |
|---|---|---|---|
| [OrderStream](https://github.com/Hazem-Yasin/OrderStream) | Message queues (RabbitMQ), Redis caching, async/event-driven design | .NET 8, ASP.NET Core, Worker Service, RabbitMQ, Redis, EF Core, Docker Compose | 13 xUnit tests (fakes for broker/cache); Docker stack not run end to end |
| [SalesFlow](https://github.com/Hazem-Yasin/SalesFlow) | Watermark-based incremental ETL, SCD Type 2, and data quality | Python, pandas, SQLAlchemy, SQLite | 26 pytest tests + sample run |
| [SupportKit](https://github.com/Hazem-Yasin/SupportKit) | Hands-on PowerShell/Windows diagnostics for IT support | PowerShell 5.1, CIM/WMI, Event Log | 8 Pester tests + live run |

**Still not covered (do not claim on resumes until built/learned):** Kafka, Spark, Airflow, Azure Data Factory/Databricks, Kubernetes/OpenShift, Active Directory / Microsoft 365 / Intune administration, ITIL, CompTIA/Microsoft certifications.

---

## 4. Work Experience Master Database

### 4.1 IBM (Sep 2024 – Present, Giza, Egypt · On-site)
* **Role:** Technical Support Specialist (also built internal tools)
* **Primary L1 Responsibilities:**
  * Support enterprise clients globally for Lenovo devices (ThinkPad, ThinkCentre, ThinkStation).
  * Resolve complex hardware and software issues using **Lenovo Diagnostics**, **Device Manager**, and **Windows Event Viewer**.
  * Escalate high-priority hardware defects to global engineering with full telemetry logs, adhering to strict SLAs.
  * Sustained **95% CSAT** on **100+ cases monthly**; authored KB articles cutting repeat tickets by **25%**.
* **Internal Tools Developed:**
  * **QuizBee:** Internal onboarding assessment app. Angular 20, TypeScript, RxJS, route guards, ASP.NET Core (.NET 8), Swagger/OpenAPI, JWT, EF Core, and SQL Server. The app supports quiz authoring and assignments, randomized questions, automated multiple-choice grading, and manual essay review. Reporting includes date filters, department-level access, monthly pass rates, average scores, and score distributions. Docker Compose runs the web app, API, and database with Nginx, health checks, and startup migrations. Source also contains xUnit tests for quiz creation and question ordering. The project docs list Visual Studio, Visual Studio Code, SSMS, Angular CLI, and npm as development tools.
  * **BreakBaton:** Shift break scheduling platform with role-based access, cooldown timers, and slot management to prevent queue coverage conflicts.
  * **DiscountRadar360:** Smart notification engine built on .NET Web API delivering location- and time-triggered company discount alerts.
  * **Queue Catcher:** Browser extension monitoring IBM Pulse queue indicators and dispatching Slack alerts to 15+ agents, cutting response delays by **40%**.
  * **Automation:** Custom Python and PowerShell ticket-handling automation scripts built with a custom Linux + Neovim environment.

---

### 4.2 Smartly Techs (Jun 2024 – Jul 2024, Cairo, Egypt · On-site)
* **Role:** Backend Intern (.NET)
* **Impact Highlights:**
  * Developed full-lifecycle CRUD RESTful APIs and custom plugins for 2 NopCommerce platforms serving 10,000+ users.
  * Engineered end-to-end data pipelines from relational tables to controllers and frontend consumption.
  * Optimized SQL Server stored procedures and indexing strategies, speeding up query execution by **25%**.
  * Wrote automated xUnit unit and integration tests; enforced JWT token validation and role-based authorization.

---

### 4.3 Customer Operations, Call Center & Travel History
* **Concentrix** (Jan 2023 – Jul 2023, 6th of October): Customer Service Representative (Multi-channel voice/email/chat, CRM ticketing, FCR, exceeded AHT & CSAT KPIs).
* **Raya CX** (Jul 2021 – Oct 2022 & Aug 2019 – Feb 2020, 6th of October): Account Advisor (Account management, dispute de-escalation, retention, SLA compliance, re-hired based on top performance).
* **Teleconnect Contact Center** (Oct 2017 – Mar 2018, 6th of October): Telesales Agent (Outbound consultative sales discovery, lead qualification, monthly quota achievement).
* **Egylière** (Mar 2016 – Sep 2016, Cairo): Travel & Customer Support Intern (Itinerary planning, booking management, customer service).

---

## 5. Education & Professional Development
1. **Diploma in Full-Stack (.NET) Software Development** (May 2023 – May 2024)
   * *Meta Classroom Learning Center (6th of October, Giza, Egypt)*
   * 1-year intensive software engineering program covering C#, ASP.NET Core Web API, Angular, SQL Server, and Clean Architecture.
2. **Autodesk Maya & 3D Art Specialization** (Feb 2020 – Apr 2021)
   * *Russian Cultural Center (Cairo, Egypt)*
   * Coursework in 3D modeling, asset pipelines, topology, UV unwrapping, and animation in Autodesk Maya and Blender.
3. **Coursework:**
   * *.NET Core MVC -- Complete Guide [.NET 8 E-Commerce]* (Udemy, Bhrugen Patel, 2025)
   * *The Complete JavaScript Course: Zero to Expert* (Udemy, Jonas Schmedtmann, 2024)
   * *The Web Developer Bootcamp* (Udemy, Colt Steele, 2024)
