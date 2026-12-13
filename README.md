
<div align="center">

# 🏥 MediFlow

### Less Waiting. Better Care.

**An Integrated Web-Based Patient Flow and Hospital Workflow Management System**

---

![Version](https://img.shields.io/badge/Version-1.0--dev-103C49?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-In%20Development-0D9488?style=for-the-badge)
![University](https://img.shields.io/badge/University-Kelaniya-103C49?style=for-the-badge)

![PHP](https://img.shields.io/badge/PHP-8%2B-777BB4?style=flat-square&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8-4479A1?style=flat-square&logo=mysql&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=flat-square&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=flat-square&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5-7952B3?style=flat-square&logo=bootstrap&logoColor=white)
![jQuery](https://img.shields.io/badge/jQuery-0769AD?style=flat-square&logo=jquery&logoColor=white)

**CTEC 31013 — Web Programming II**

University of Kelaniya, Sri Lanka  
Academic Year 2025/2026 | Semester II

[Overview](#-overview) •
[Features](#-core-features) •
[Architecture](#-system-architecture) •
[Team](#-development-team) •
[Installation](#-getting-started) •
[Roadmap](#-development-roadmap)

</div>

---

## 📖 Overview

**MediFlow** is a web-based healthcare workflow management
system designed to simplify and coordinate the patient journey
across hospital departments.

The platform connects reception, outpatient departments,
laboratories, pharmacies, patients and hospital administrators
through a unified digital environment.

MediFlow aims to improve operational efficiency, reduce
unnecessary waiting, enhance interdepartmental coordination
and provide greater visibility into the patient journey.

> One connected system. Every department. Every patient journey.

---

## 🎯 Project Objectives

- Streamline patient registration and hospital check-in.
- Improve queue and token management.
- Enable efficient interdepartmental referrals.
- Provide real-time patient journey visibility.
- Monitor departmental workload and availability.
- Support data-driven hospital operational decisions.
- Deliver a responsive, accessible and secure web experience.

---

## ✨ Core Features

| Feature | Description |
| :--- | :--- |
| 🪪 Digital Patient Pass | Patient registration and QR-based visit identification |
| 🎟️ Dynamic Queue Management | Department-specific tokens and estimated waiting times |
| 📍 Patient Journey Tracking | Interactive, real-time visit progress visualization |
| 🔄 Interdepartmental Referrals | Coordinated workflows between OPD, laboratory and pharmacy |
| 📊 Workload Monitoring | Live department availability and operational status |
| 📈 Operational Analytics | Waiting-time statistics, dashboards and XML reporting |
| 💬 Patient Feedback | Post-visit feedback and service evaluation |

These features represent the approved core development scope.
Implementation is progressing through weekly milestones.

---

## 🖥️ Application Portals

| Portal | Primary Responsibilities |
| :--- | :--- |
| 🌐 Public Website | Hospital information and anonymous queue displays |
| 👤 Patient Portal | Digital visit pass, queue position and journey tracking |
| 🏥 Reception Portal | Patient registration, lookup and visit creation |
| 🩺 Doctor Portal | OPD queue management, referrals and visit completion |
| 🔬 Department Portal | Laboratory and pharmacy service workflows |
| ⚙️ Admin Portal | User management, department configuration and analytics |

---

## 🔄 Patient Journey

```mermaid
flowchart TD
    A[Patient Arrival] --> B[Reception and Registration]
    B --> C[Digital Visit Pass]
    C --> D[OPD Queue]
    D --> E[Doctor Consultation]
    E --> F{Referral Required?}
    F -->|Yes| G[Department Referral]
    G --> H[Laboratory or Pharmacy Queue]
    H --> I[Service Completion]
    I --> J{Doctor Review Required?}
    J -->|Yes| D
    J -->|No| K[Doctor Confirms Completion]
    F -->|No| K
    K --> L[Patient Feedback]

    classDef primary fill:#103C49,color:#FFFFFF,stroke:#103C49
    classDef secondary fill:#0F766E,color:#FFFFFF,stroke:#0F766E
    classDef decision fill:#65E3D0,color:#103C49,stroke:#0D9488

    class A,B,C,K,L primary
    class D,E,G,H,I secondary
    class F,J decision
```

---

## 🏗️ System Architecture

MediFlow follows a modular full-stack architecture with
centralized authentication, shared services and a relational
database.

```mermaid
flowchart TD
    A[Public and User Portals]
    B[HTML5 / CSS3 / Bootstrap]
    C[JavaScript / jQuery / AJAX]
    D[PHP Application Layer]
    E[Authentication and Authorization]
    F[Patient Management]
    G[Referral Management]
    H[Queue Management]
    I[Tracking and Analytics]
    J[(MySQL Database)]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    E --> G
    E --> H
    E --> I
    F --> J
    G --> J
    H --> J
    I --> J

    classDef primary fill:#103C49,color:#FFFFFF,stroke:#103C49
    classDef secondary fill:#0F766E,color:#FFFFFF,stroke:#0F766E

    class A,D,E,J primary
    class F,G,H,I secondary
```

### Technology Stack

| Layer | Technologies |
| :--- | :--- |
| Frontend | HTML5, CSS3, Bootstrap 5 |
| Client-side scripting | JavaScript, jQuery |
| Backend | PHP 8+, PDO |
| Database | MySQL 8 |
| Asynchronous communication | AJAX, JSON |
| Data exchange | XML |
| Multimedia | SVG, HTML5 Video, QR Codes |
| Web server | Apache |
| Version control | Git and GitHub |
| Development environment | VS Code, XAMPP, MySQL Workbench |

---

## 🗄️ Database Architecture

The core relational database consists of nine tables.

| Table | Purpose |
| :--- | :--- |
| `users` | User accounts and authentication |
| `patients` | Patient registration records |
| `departments` | Hospital departments and availability |
| `staff_assignments` | Staff-to-department assignments |
| `visits` | Patient encounters and visit lifecycle |
| `queue_entries` | Queue tokens and service stages |
| `referrals` | Interdepartmental referral records |
| `visit_events` | Patient journey events |
| `feedback` | Patient service feedback |

The database architecture emphasizes normalization,
referential integrity, transactional consistency and secure
data access.

---

## 🎨 Design System

<div align="center">

### Clinical Teal + Outfit

![Deep Clinical Teal](https://img.shields.io/badge/103C49-103C49?style=for-the-badge)
![Medical Teal](https://img.shields.io/badge/0D9488-0D9488?style=for-the-badge)
![Mint Aqua](https://img.shields.io/badge/65E3D0-65E3D0?style=for-the-badge&labelColor=65E3D0)
![Clinical Mist](https://img.shields.io/badge/F1F5F9-F1F5F9?style=for-the-badge)
![Pure White](https://img.shields.io/badge/FFFFFF-FFFFFF?style=for-the-badge)

</div>

| Design Token | Specification |
| :--- | :--- |
| Primary brand | `#103C49` |
| Secondary brand | `#0D9488` |
| Accent | `#65E3D0` |
| Background | `#F1F5F9` |
| Surface | `#FFFFFF` |
| Accessible primary action | `#0F766E` |
| Typography | Outfit |
| Font weights | 400, 500, 600, 700 |
| Design direction | Modern Healthcare SaaS |
| Default theme | Light |

The interface is designed around clarity, accessibility,
consistency and a professional healthcare experience.

---

## 👥 Development Team

<table>
    <thead>
        <tr>
            <th>Student ID</th>
            <th>Team Member</th>
            <th>Leadership Role</th>
            <th>Assigned Module</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>CT-2022-006</td>
            <td><b>M.H. Hamdhan Ahamed</b></td>
            <td>Project Manager & UX/UI Lead</td>
            <td>Patient Registration & Digital Visit Pass</td>
        </tr>
        <tr>
            <td>CT/2022/017</td>
            <td><b>N. Adnan</b></td>
            <td>Backend & Database Architect</td>
            <td>Interdepartmental Referral & Service Management</td>
        </tr>
        <tr>
            <td>CT/2022/088</td>
            <td><b>M.N.F.M. Sajith</b></td>
            <td>Frontend & JavaScript Lead</td>
            <td>Dynamic Queue Management</td>
        </tr>
        <tr>
            <td>CT/2022/011</td>
            <td><b>M.R.M. Asif</b></td>
            <td>Integration, Multimedia & QA Lead</td>
            <td>Patient Journey Tracking & Operational Analytics</td>
        </tr>
    </tbody>
</table>

**Project Leader:** M.H. Hamdhan Ahamed

Each member is responsible for implementing, testing,
documenting and submitting their assigned full-stack module
through individual Git contributions.

---

## 📁 Repository Structure

The repository follows an incremental, modular development
structure.

```text
MediFlow/
│
├── database/
│   ├── migrations/
│   │   └── 001_core.sql
│   ├── seeds/
│   │   └── 001_week02.sql
│   ├── README.md
│   └── verify_week02.sql
│
├── docs/
│   ├── architecture/
│   ├── modules/
│   │   └── week-01/
│   ├── reports/
│   └── wireframes/
│
└── README.md
```

The following directories will be introduced during
subsequent implementation milestones.

```text
src/
├── config/
├── core/
├── shared/
├── modules/
│   ├── patients/
│   ├── referrals/
│   ├── queues/
│   └── tracking/
└── public/
    ├── patient/
    ├── reception/
    ├── doctor/
    ├── department/
    ├── admin/
    ├── api/
    └── assets/

tests/
qa_evidence/
```

---

## 🚀 Getting Started

### Prerequisites

Ensure the following software is available:

- PHP 8 or later
- MySQL 8
- Apache Web Server
- Git
- Visual Studio Code
- MySQL Workbench or MySQL CLI

### Clone the Repository

```bash
git clone https://github.com/Adnanfreezy/MediFlow.git
cd MediFlow
```

### Database Setup

Create a fresh MySQL database for the Week 2 demonstration.

```sql
CREATE DATABASE mediflow_week2_demo
CHARACTER SET utf8mb4;

USE mediflow_week2_demo;
```

Using MySQL Workbench, execute the following scripts
in order:

1. `database/migrations/001_core.sql`
2. `database/seeds/001_week02.sql`
3. `database/verify_week02.sql`

Run the migration and seed only once in a fresh schema.

### Expected Database Verification

| Verification | Expected Result |
| :--- | :--- |
| Core database tables | 9 |
| Closed visits | 2 |
| Completed services | 4 |
| Overall mean waiting time | 4 minutes |

For detailed instructions, refer to the
[Database Installation Guide](database/README.md).

> The project is currently under development.
> The complete web application is not yet available.

---

## 📅 Development Roadmap

| Week | Development Milestone | Status |
| :---: | :--- | :--- |
| 01 | Project planning and requirements | 🟢 Completed |
| 02 | Database architecture and UI design | 🟡 In Progress |
| 03 | Shared application foundation | ⚪ Upcoming |
| 04 | Core module implementation | ⚪ Upcoming |
| 05 | Hospital workflow implementation | ⚪ Upcoming |
| 06 | AJAX and live functionality | ⚪ Upcoming |
| 07 | System integration and XML reporting | ⚪ Upcoming |
| 08 | Multimedia and accessibility | ⚪ Upcoming |
| 09 | Testing and quality assurance | ⚪ Upcoming |
| 10 | Documentation and final release | ⚪ Upcoming |

### Current Development Progress

![Progress](https://img.shields.io/badge/Current%20Milestone-Week%2002-0D9488?style=for-the-badge)

---

## 🤝 Git Collaboration

MediFlow follows a structured collaborative development
workflow.

```mermaid
flowchart LR
    A[Assigned Weekly Task] --> B[Individual Feature Branch]
    B --> C[Implementation]
    C --> D[Testing]
    D --> E[Commit and Push]
    E --> F[Pull Request]
    F --> G[Team Review]
    G --> H[Merge to Main]
```

### Collaboration Guidelines

- Each member works on their assigned module.
- Individual contributions are submitted every week.
- Feature branches are used for development.
- Commits contain meaningful descriptions.
- Pull requests are reviewed before integration.
- Existing Git history is preserved.
- Credentials and sensitive information must never be committed.

### Commit Conventions

```text
feat: introduce new functionality
fix: resolve an existing issue
docs: update documentation
style: improve visual presentation
refactor: improve code structure
test: add or update tests
chore: maintain project structure
```

---

## 🔐 Security and Privacy

MediFlow is designed to incorporate:

- Role-based access control.
- Secure session-based authentication.
- Password hashing.
- Prepared SQL statements.
- Server-side input validation.
- CSRF protection.
- Cross-site scripting prevention.
- Transactional database operations.
- Anonymous public queue displays.
- Restricted access to patient information.

All development and demonstrations use synthetic patient
records. Real medical information must not be committed
to this repository.

---

## 🔮 Future Development

Potential extensions beyond the approved core scope include:

- Online appointment scheduling.
- Advanced doctor and clinic directories.
- Electronic clinical records.
- Laboratory information management.
- Electronic prescriptions.
- Pharmacy inventory management.
- Billing and digital receipts.
- Family and dependent profiles.
- Advanced hospital operational analytics.

These extensions are proposed for future development and
remain subject to scope approval, implementation and testing.

---

## 🎓 Academic Information

| | |
| :--- | :--- |
| University | University of Kelaniya |
| Faculty | Faculty of Computing and Technology |
| Course | CTEC 31013 |
| Subject | Web Programming II |
| Academic Year | 2025/2026 |
| Semester | II |
| Project Type | Group Software Development Project |
| Development Duration | 10 Weeks |

---

## ⚠️ Disclaimer

MediFlow is an academic software development project created
for educational and demonstration purposes.

It is not a clinically validated medical system and must not
be used for real patient care, clinical decision-making or
hospital production operations without appropriate professional
validation and regulatory compliance.

---

<div align="center">

### MediFlow

**Less Waiting. Better Care.**

Designed with purpose. Developed through collaboration.

![University](https://img.shields.io/badge/University%20of%20Kelaniya-Sri%20Lanka-103C49?style=for-the-badge)

**© 2026 MediFlow Development Team**

</div>
