# Interdepartmental referral and service management
**Assigned owner:** N. ADNAN · Backend & Database Architect.

Assigned OPD doctors request LAB or PHARM services. Assigned destination staff accept, process and finish them through one reusable interface. Admin configures assignments and availability.

Own src/modules/referrals/ (views, handlers, services, repositories, local JS/CSS and tests) and src/api/referrals/. Use the shared layout, PDO connection, session/permission helpers, validation, CSRF checks and JSON envelope. Tables involved: users, staff_assignments, departments, referrals, visits, queue_entries, visit_events. Proposed endpoints under /api/: referrals/create.php, list.php and transition.php. See [HTTP specifications](../../../docs/api/API_CONTRACTS.md) and [transaction boundaries](../../../docs/architecture/INTEGRATION_CONTRACTS.md).

## Implementation issue
1. Prepare PDO, role/assignment guards and schema with reviewed constraints.
2. Build doctor referral form with CSRF and idempotency key, then implement pending list scoped to assignment.
3. Compose acceptance and service transitions with the queue owner, including optional return to OPD.
4. Implement administrator setup and XML serialization from tracking's aggregate projection.

## Data flow and acceptance
HTML forms or JavaScript send validated fields to the PHP handler. Resolve the session actor, authorize the resource, validate inputs again and call the service. The repository binds SQL parameters on shared PDO. Commit state and events together, then return JSON or render an escaped view. On polling reads, render the committed projection and preserve keyboard focus.

Submit a duplicate request, accept concurrently, close a destination and try the wrong staff account. Confirm the event count, queue state and authorized department view after each action.

## Handover
This milestone defines contracts. Functional handlers, fixtures and runtime evidence are pending. Use synthetic records and record real results in the shared test plan.

**Viva questions:** What prevents duplicate active referrals? How is a return obligation preserved when OPD closes?
