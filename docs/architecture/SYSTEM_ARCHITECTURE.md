# System architecture
One Apache-compatible modular PHP monolith serves HTML and JSON from the same origin. Each request enters a public handler, loads shared configuration and session, validates inputs and checks permissions, then calls a module service. Repositories share one PDO connection per request. A service owns the transaction across modules. Views render escaped data with shared layouts. Read-only polling queries return projections after commit. Reports stream aggregate XML using XMLWriter or DOMDocument.

## Proposed tree
```text
README.md  AGENTS.md  CONTRIBUTING.md  .env.example  .gitignore
src/
  index.php  auth/  admin/  reports/
  config/  includes/{auth,security,validation,helpers,layouts}/
  assets/{css,js,images,svg,videos,captions,vendor}/
  modules/{patients,referrals,queues,tracking}/
    views/  controllers/  services/  repositories/  assets/  tests/  README.md
  api/{patients,referrals,queues,tracking}/
database/schema_and_seed.sql  database/migrations/
docs/{proposal,architecture,wireframes,diagrams,api,modules,user-guide}/
tests/{unit,integration,manual}/
qa_evidence/{w3c,lighthouse,accessibility,security,testing}/
```
The final report belongs at docs/Project_Report.pdf after assessment evidence exists. Serve module pages via approved public controllers. Deny direct web requests to internal module trees.

## Navigation
Public landing, sign-in, token display, forbidden and missing-page views share a shell. Reception navigates search → profile/registration → visit/pass. Patients see dashboard, pass, queue, journey, history, feedback and profile. Doctors see assigned OPD queue → consultation → referral/status or completion. Both service departments reuse incoming requests → queue → active service → completion. Admin manages accounts, departments, assignments and availability and reviews workload, analytics, feedback and XML exports.

See [workflow](../diagrams/WORKFLOW.md), [integration](INTEGRATION_CONTRACTS.md), [design system](DESIGN_SYSTEM.md) and [synthetic fixtures](DEMO_DATA.md).
