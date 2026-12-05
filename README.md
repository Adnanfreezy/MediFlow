# MediFlow
MediFlow - An Integrated Web-Based Patient Flow and Hospital Workflow Management System | CTEC 31013 – Web Programming II | University of Kelaniya

**Less Waiting. Better Care.** A four-member BICT project for 2025/2026 Semester II. Reception, OPD, laboratory and pharmacy coordinate walk-in visits through a shared queue and referral workflow.

## Development setup
The current milestone provides architecture and interface specifications. To review them, clone the repository, open [the system architecture](docs/architecture/SYSTEM_ARCHITECTURE.md) and follow the linked contracts. GitHub can render the Mermaid diagrams directly.

For the shared foundation, provision Apache 2.4, PHP 8.x with PDO MySQL, sessions, mbstring and DOM or XMLWriter, and MySQL 8.0.16+ (enforced CHECK constraints). Verify with `php -v`, `php -m`, `mysql --version` and `apachectl -v`. Set the site's document root to src/ only after configuring the allow/deny rules in [security requirements](docs/architecture/SECURITY_REQUIREMENTS.md). Set database connection options through the server environment outside the web root. Use a local mediflow database, utf8mb4 and a UTC connection. Use Asia/Colombo for operational dates. After schema review the database owner supplies the installation SQL, local seed procedure and synthetic sign-in instructions. No schema import, application entry point or runtime tests are available at this milestone.

## Team review
Start with the [roadmap](docs/architecture/DEVELOPMENT_ROADMAP.md), [database design](docs/architecture/DATABASE_DESIGN.md), [API contracts](docs/api/API_CONTRACTS.md) and [test plan](docs/architecture/TEST_PLAN.md). See [CONTRIBUTING](CONTRIBUTING.md) before working on a feature.
