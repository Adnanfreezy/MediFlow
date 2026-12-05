# Relational design
Use InnoDB, utf8mb4, BIGINT UNSIGNED primary keys named id, matching FK types and UTC DATETIME(6) timestamps. All rows have created_at or an equivalent business timestamp. Mutable rows have updated_at. Required relationships are non-null unless marked optional below. Retain historical rows using restricted deletes and account deactivation. See [ER diagram](../diagrams/ERD.md).

| Table | Field groups, constraints and access paths |
|---|---|
| users | Unique username and email, password_hash VARCHAR(255), full_name, role enum, is_active. Five roles per scope. |
| patients | Optional unique user_id → users, unique patient_reference, full_name, date_of_birth DATE, optional gender and phone strings. Index searchable name. Link only verified patient-role accounts. |
| departments | Unique department_code, department_name, description, is_open, average_service_minutes and busy_threshold both positive. Seed OPD, LAB, PHARM. |
| staff_assignments | user_id → users, department_id → departments, assigned_at. Unique pair. Validate doctor/OPD and staff/service department eligibility. |
| visits | patient_id → patients, registered_by → users, unique visit_reference, request_key unique per registering user, status, nullable completed_at. Index patient/date and status/date. |
| referrals | visit_id → visits, from_department_id and to_department_id → departments, referred_by and optional assigned_staff_id → users, service_request, return_to_opd boolean, request_key unique per requester, status, accepted_at and completed_at nullable. Index visit/status/id and destination/status. |
| queue_entries | visit_id, department_id, optional referral_id, optional handled_by reference their parent tables. queue_date DATE, token_number positive integer, stage_kind (initial, service, return), status, called_at, started_at, completed_at nullable. Unique (department_id,queue_date,token_number). Index department/status/queue_date/token_number and visit/status. |
| visit_events | visit_id, optional department_id, actor_user_id for initiating actor, event_type, event_description and created_at. Append only. Index (visit_id,created_at,id). |
| feedback | Unique visit_id → visits, rating TINYINT CHECK 1–5, optional comment VARCHAR(500). Completion and actor ownership checked under visit lock. |

## Integrity decisions
Generate high-entropy printable visit references with a unique index and retry collisions. Request keys persist across HTTP retries. Same key and equivalent input returns the original result, conflicting reuse gets 409. Persist a registration request key scoped to the receptionist on new patient profiles as well. Never infer a duplicate person solely from name and birth date.

Use a generated nullable active_visit_id on queue_entries, equal to visit_id only for waiting/called/in_service rows, with a unique index. Lock the visit before selecting its next stage. Link service and return rows to their originating referral using a composite FK (referral_id,visit_id) to a unique (id,visit_id) on referrals. Enforce stage/referral nullability with CHECK and validate destination against stage. Allow requeue after skip/cancel through a new token and explicit authorized action. Never re-open completed work. For referrals, a generated destination key populated only for pending/accepted/in_progress rows with a unique (visit_id, active_destination) prevents duplicate open requests to the same department. A later request after closure has its own identity.

Locking, statuses and retry semantics are detailed in [integration contracts](INTEGRATION_CONTRACTS.md). Installation proposal: create a fresh local mediflow database, apply versioned DDL in dependency order (referrals before queue_entries), load synthetic accounts and verify FK, uniqueness and CHECK behavior. Record applied revisions before later migrations. Re-import into a new database for repeatable tests.
