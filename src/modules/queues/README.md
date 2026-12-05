# Dynamic queue management
**Assigned owner:** M.N.F.M SAJITH · Frontend & JavaScript Lead.

Doctors and service staff manage only assigned queues. Patients see personal position and estimates. Anonymous viewers see serving token numbers.

Own src/modules/queues/ (views, handlers, services, repositories, local JS/CSS and tests) and src/api/queues/. Use the shared layout, PDO connection, session/permission helpers, validation, CSRF checks and JSON envelope. Tables involved: queue_entries, visits, departments, staff_assignments, referrals, visit_events. Proposed endpoints under /api/: queues/status.php, public.php, call.php and transition.php. See [HTTP specifications](../../../docs/api/API_CONTRACTS.md) and [transaction boundaries](../../../docs/architecture/INTEGRATION_CONTRACTS.md).

## Implementation issue
1. Implement department/day allocation with locking and conditional FIFO selection.
2. Build assigned staff queue controls and patient status views with accessible state announcements.
3. Add requeue, skip, cancel, start and finish operations with atomic events.
4. Supply reusable polling, historical-duration estimates and token-only public projection.

## Data flow and acceptance
HTML forms or JavaScript send validated fields to the PHP handler. Resolve the session actor, authorize the resource, validate inputs again and call the service. The repository binds SQL parameters on shared PDO. Commit state and events together, then return JSON or render an escaped view. On polling reads, render the committed projection and preserve keyboard focus.

Use two independent connections to call the same head and allocate simultaneous tokens. Check unique tokens, one call event, valid estimate and no identity fields in public JSON.

## Handover
This milestone defines contracts. Functional handlers, fixtures and runtime evidence are pending. Use synthetic records and record real results in the shared test plan.

**Viva questions:** Why lock the department row even for an empty queue? How do skipped tokens affect position?
