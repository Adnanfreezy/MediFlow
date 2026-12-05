# Patient registration and digital visit pass
**Assigned owner:** M.H HAMDHAN AHAMED · Project Manager & UX/UI Lead.

Reception registers, searches and updates demographics, creates visits and prints passes. Patients see only their own profile, pass and history. Assigned OPD doctors request visit completion.

Own src/modules/patients/ (views, handlers, services, repositories, local JS/CSS and tests) and src/api/patients/. Use the shared layout, PDO connection, session/permission helpers, validation, CSRF checks and JSON envelope. Tables involved: patients, users, visits, queue_entries, visit_events. Proposed endpoints under /api/: patients/search.php, register.php, update.php, visit.php and complete.php. See [HTTP specifications](../../../docs/api/API_CONTRACTS.md) and [transaction boundaries](../../../docs/architecture/INTEGRATION_CONTRACTS.md).

## Implementation issue
1. Build the accessible search and registration forms with native validity checks and a stable request key.
2. Implement scoped patient lookup and demographic validation. Link verified accounts independently from walk-in registration.
3. Compose visit insertion, initial OPD token and event in one transaction with Sajith.
4. Render a protected QR/print pass and personal visit history. Coordinate final closure checks with referrals.

## Data flow and acceptance
HTML forms or JavaScript send validated fields to the PHP handler. Resolve the session actor, authorize the resource, validate inputs again and call the service. The repository binds SQL parameters on shared PDO. Commit state and events together, then return JSON or render an escaped view. On polling reads, render the committed projection and preserve keyboard focus.

Submit twice and assert one visit and token. Scan as a different patient and verify denial. Close OPD before submission and confirm no partial visit exists.

## Handover
This milestone defines contracts. Functional handlers, fixtures and runtime evidence are pending. Use synthetic records and record real results in the shared test plan.

**Viva questions:** Why does an opaque reference still require an ownership check? Which writes roll back if token allocation fails?
