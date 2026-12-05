# Journey tracking and operational analytics
**Assigned owner:** M.R.M ASIF · Integration, Multimedia & QA Lead.

Patients read their own journey and submit feedback. Assigned staff see relevant stages and workload. Administrators review analytics, workload and feedback.

Own src/modules/tracking/ (views, handlers, services, repositories, local JS/CSS and tests) and src/api/tracking/. Use the shared layout, PDO connection, session/permission helpers, validation, CSRF checks and JSON envelope. Tables involved: visit_events, visits, referrals, departments, queue_entries, feedback, patients. Proposed endpoints under /api/: tracking/journey.php, workload.php, analytics.php and feedback.php. See [HTTP specifications](../../../docs/api/API_CONTRACTS.md) and [transaction boundaries](../../../docs/architecture/INTEGRATION_CONTRACTS.md).

## Implementation issue
1. Project stages from actual events and outstanding referrals, rendering synchronized SVG and text.
2. Build polling workload counts and filtered admin summaries shared with XML export.
3. Enforce completed-owner-only feedback in a transaction, then render escaped comments and aggregates.
4. Prepare captioned media, accessible dashboards and integrated manual/automated coverage.

## Data flow and acceptance
HTML forms or JavaScript send validated fields to the PHP handler. Resolve the session actor, authorize the resource, validate inputs again and call the service. The repository binds SQL parameters on shared PDO. Commit state and events together, then return JSON or render an escaped view. On polling reads, render the committed projection and preserve keyboard focus.

Replay direct, multi-service and return paths. Compare the 09:10 fixture to the dashboard and parsed XML. Exercise keyboard-only use and two simultaneous feedback attempts.

## Handover
This milestone defines contracts. Functional handlers, fixtures and runtime evidence are pending. Use synthetic records and record real results in the shared test plan.

**Viva questions:** How do event and service timestamps differ? How do empty samples affect analytics?
