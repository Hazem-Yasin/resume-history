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
        string track_id PK "backend | fullstack | data_eng | cloud_devops | game_dev | customer_service_it"
        string track_name "Target Professional Domain"
        string primary_value "Core value proposition"
    }

    RESUME_TEMPLATE {
        string file_name PK "resume_backend_dev.tex | resume_fullstack_dev.tex | resume_data_engineer.tex | resume_cloud_devops.tex | resume_game_dev.tex | resume_customer_service.tex"
        string track_id FK "Career Track"
        string layout "Clean ATS Single-Page LaTeX"
    }

    WORK_EXPERIENCE {
        string company PK "IBM | Smartly Techs | Concentrix | Raya CX | Teleconnect | Egyliere"
        string tailored_role "Domain-tailored title"
        string duration "Dates of tenure"
        string core_impact "Quantified metric (CSAT, latency, query speed)"
    }

    PROJECT_ENTRY {
        string project_id PK "QuizBee | BreakBaton | DiscountRadar360 | Queue Catcher | AssetDesk | SprintBoard | SalesFlow | HR_DataMart"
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
  * **Real-Time Live Sheet Preview:** High-fidelity Latin Modern / Computer Modern typesetting, exact Letter margins (0.45in), section titlerules, and bullet alignments matching pdflatex.
  * **Export & Print Tools:** One-click "Copy LaTeX Code" (to paste into chats for quick modifications), "Download .tex", and "Print / Save as PDF".
  * Preloaded with all 6 resume tracks in a single dropdown.
* **[`resume_erd_reference.html`](resume_erd_reference.html)** — **Interactive Visual ERD & Knowledge Matrix:**
  * Interactive database schema cards, entity flows, and searchable tables for projects, companies, and skills.

---

## 3. Target Resume Suites & Purpose Matrix

| Template File | Target Track | Core Tech / Focus | Highlighted Projects & Experience |
|---|---|---|---|
| [`resume_backend_dev.tex`](resume_backend_dev.tex) | **Backend Developer** | C#, .NET 8 / .NET Core, ASP.NET Core Web API, Clean Architecture, EF Core, SQL Server 2022, MySQL 8, Docker, REST APIs, JWT/2FA, Linux + Neovim | `AssetDesk`, `SprintBoard`, `QuizBee`, `BulkyBook`, `DiscountRadar360`, Smartly Techs (25% Query Optimization) |
| [`resume_fullstack_dev.tex`](resume_fullstack_dev.tex) | **Full-Stack Developer** | C#, .NET 8, Angular 20 (Signals, RxJS), React 18 (TypeScript), SQL Server, MySQL, Azure, AWS S3, Docker, CI/CD | `QuizBee` (Angular 20 + .NET 8), `AssetDesk` (React + .NET 8 + S3), `SprintBoard`, `BulkyBook`, `Queue Catcher`, `DiscountRadar360` |
| [`resume_data_engineer.tex`](resume_data_engineer.tex) | **Data Systems & Integration Engineer** | Python (pandas, SQLAlchemy), T-SQL, SQL Server 2022, Azure SQL, MySQL 8, Stored Procedures, Index Tuning, Star Schema, SCD Type 2, CDC, Power BI | `SalesFlow` (ETL, CDC, Star Schema), `HR Analytics Data Mart` (SCD Type 2), `QuizBee` (Analytics Engine), Smartly Techs (25% Query Optimization) |
| [`resume_cloud_devops.tex`](resume_cloud_devops.tex) | **Cloud & DevOps Engineer** | Microsoft Azure (App Service, Azure SQL), AWS (S3, CloudFormation), Docker, Docker Compose, Nginx, Azure DevOps Pipelines, GitHub Actions, Bicep IaC, PowerShell | `SprintBoard` (Multi-stage Azure Pipeline & Bicep IaC), `AssetDesk` (GitHub Actions CI & MySQL service containers), `QuizBee` (Docker & Nginx) |
| [`resume_game_dev.tex`](resume_game_dev.tex) | **Game Developer / Gameplay Programmer** | Unity (2D/3D), C#, Autodesk Maya, Blender 3D, Godot, Finite State Machines (FSM), Object Pooling, Character Controllers, Game Physics, Vector Math, Game AI | `Action Gameplay Prototype` (Custom physics, FSM AI, Object Pooling, Blender assets), `SprintBoard`, `QuizBee`, Russian Cultural Center (Maya/3D) |
| [`resume_customer_service.tex`](resume_customer_service.tex) | **Customer Service & IT Technical Support** | Enterprise L1/L2 Support, Lenovo Diagnostics, Device Manager, Windows Event Viewer, BSOD Diagnostics, Hardware/OS Diagnostics, CSAT (95%), SLAs | IBM (Lenovo Enterprise Support), `Queue Catcher`, `QuizBee`, `BreakBaton`, `DiscountRadar360`, Concentrix, Raya CX, Teleconnect, Egylière (8+ yrs) |

---

## 4. Work Experience Master Database

### 4.1 IBM (Sep 2024 – Present, Giza, Egypt · On-site)
* **Domain Roles:** Technical Support Specialist / Software Developer & Technical Specialist
* **Primary L1/L2 Responsibilities:**
  * Support enterprise clients globally for Lenovo devices (ThinkPad, ThinkCentre, ThinkStation).
  * Resolve complex hardware and software issues using **Lenovo Diagnostics**, **Device Manager**, and **Windows Event Viewer**.
  * Escalate high-priority hardware defects to global engineering with full telemetry logs, adhering to strict SLAs.
  * Sustained **95% CSAT** on **100+ cases monthly**; authored KB articles cutting repeat tickets by **25%**.
* **Internal Tools Developed:**
  * **QuizBee:** Web-based training and certification platform with automated pass/fail grading used for agent onboarding.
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
3. **Professional Certifications:**
   * *IBM DataStage Essentials* (in progress, 2025)
   * *Google Data Engineering Professional Certificate* (in progress, Coursera)
   * *.NET Core MVC -- Complete Guide [.NET 8 E-Commerce]* (Udemy, Bhrugen Patel, 2025)
   * *The Complete JavaScript Course: Zero to Expert* (Udemy, Jonas Schmedtmann, 2024)
   * *The Web Developer Bootcamp* (Udemy, Colt Steele, 2024)
