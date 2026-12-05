# Ownership and integration review
| Owner and leadership role | Module branch | Shared responsibility |
|---|---|---|
| M.H HAMDHAN AHAMED · CT-2022-006 · Project Manager & UX/UI Lead | feature/patient-registration | patients, layout templates, navigation, CSS tokens, documentation and integration coordination |
| N. ADNAN · CT/2022/017 · Backend & Database Architect | feature/referral-management | referrals, config, sessions/auth, validation/security, schema/migrations, admin accounts/departments/assignments and XML serializer |
| M.N.F.M SAJITH · CT/2022/088 · Frontend & JavaScript Lead | feature/queue-management | queues, JS polling/forms, queue service contract, token-only display |
| M.R.M ASIF · CT/2022/011 · Integration, Multimedia & QA Lead | feature/journey-analytics | tracking, workload/analytics/feedback views and aggregate queries, media, integration tests and evidence |

Each owns src/modules/<module>, src/api/<module> and associated tests. Shared JSON helper belongs to Adnan and polling client to Sajith. Asif supplies the aggregate report projection for Adnan's serializer. Hamdhan coordinates changes to shared navigation with affected owners. Keep global CSS, bootstrap code, API envelopes, schema and fixture IDs under steward review to prevent conflicting edits. Use per-module migrations reviewed centrally. Confirm repository administration with the team: GitHub shows Adnanfreezy as repository owner while the brief names Hamdhan as official leader and identifies the repository owner as leader. Preserve named academic roles pending clarification.
