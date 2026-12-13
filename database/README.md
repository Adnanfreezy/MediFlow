# Install the Week 2 demo database
Use MySQL 8.0.16 or later (verified on 8.0.44). From the repository root create a new empty database with a local account allowed to create tables. If the name is already in use, choose a fresh database name and substitute it throughout. The migration contains no DROP statements. MySQL DDL commits separately; recover a partial installation in a new empty schema.

```sh
mysql -u root -p -e "CREATE DATABASE mediflow CHARACTER SET utf8mb4"
mysql -u root -p mediflow < database/migrations/001_core.sql
mysql -u root -p mediflow < database/seeds/001_week02.sql
mysql -u root -p mediflow < database/verify_week02.sql
```

Import each file once in that order. In Workbench, select the new default schema and execute each SQL script in turn. The seed inserts all related rows in one transaction. Keep sessions in UTC and convert to Asia/Colombo on display. Local 08:25 on 5 December is 02:55 UTC. queue_date follows the Sri Lankan calendar.

Local-only synthetic usernames: reception, doctor, lab, pharmacy, admin, patient-a, patient-b. The demonstration password is LocalDemo-Week2! and the seed stores its bcrypt hash. There is no login handler in this milestone.

Expect nine tables, two closed visits, four completed services and a four-minute mean wait. OPD has three completions; LAB one; PHARM zero and NULL mean. At 08:25 B is waiting for OPD return. No feedback was submitted. Synthetic patients and staff can be identified by their demo names. The separate queue screen uses an independent fixture to exercise live states.

Database keys enforce uniqueness and referential integrity. Application transactions in later milestones lock department and visit rows, check staff assignments/closed departments, authorize feedback, and write events before commit. The schema assumes one active queue stage per visit. The team still needs to confirm cancellation/requeue authority and desk capacity.
