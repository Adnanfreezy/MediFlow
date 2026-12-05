# Proposed HTTP contracts
Routes below are relative to /api/. Serve JSON with UTF-8. GET takes query parameters. POST takes JSON and a session CSRF token in X-CSRF-Token. IDs are positive integers, dates are YYYY-MM-DD, requestKey is an opaque per-submission UUID. Ignore client role claims. Always derive actor from session.

| Method and route | Allowed caller | Input → response data |
|---|---|---|
| GET patients/search.php | reception | q, page → bounded list of matching profile summaries |
| POST patients/register.php | reception | fullName, birthDate, optional phone/gender, requestKey → patientReference |
| POST patients/update.php | reception | patientReference, validated demographic fields → updated profile summary |
| POST patients/visit.php | reception | patientReference, requestKey → visitReference, protected pass URL, OPD token |
| GET queues/status.php | owning patient or assigned staff | visitReference → token, state, position, estimatedMinutes |
| GET queues/public.php | public | departmentCode → serving token numbers only |
| POST queues/call.php | assigned doctor/staff | departmentCode, expectedHeadId → queueEntryId, called state |
| POST queues/transition.php | assigned doctor/staff | queueEntryId, action (start, finish, skip, cancel, requeue), reason when required → resulting stage |
| POST referrals/create.php | assigned OPD doctor | visitReference, destination, serviceRequest, returnToOPD, requestKey → referralId, pending |
| GET referrals/list.php | assigned staff or treating doctor | departmentCode or visitReference → scoped requests and statuses |
| POST referrals/transition.php | destination staff for accept/start/finish, treating doctor for cancellation | referralId, action → resulting referral and queue state |
| POST patients/complete.php | treating doctor | visitReference → completedAt |
| GET tracking/journey.php | owning patient or authorized treating staff | visitReference → current, completed and pending stages, next department and ordered events |
| GET tracking/workload.php | admin or assigned staff for their own department | optional departmentCode → counts, availability, updatedAt |
| GET tracking/analytics.php | admin | from, to → visits, completions, waiting, mean waits, department and feedback summaries |
| POST tracking/feedback.php | owning patient | visitReference, rating 1–5, optional comment up to 500 chars → feedbackId |

Queue and referral handlers delegate to the same service transition for a referred stage. Handlers return 201 on creation and 200 on reads, transitions or replay. Example success: `{"success":true,"message":"Patient called.","data":{"queueEntryId":31,"status":"called"}}`. Example failure: `{"success":false,"message":"Check the rating.","errors":{"rating":"Choose 1 to 5."}}`. For every route use 400 malformed request, 401 expired/missing session when required, 403 forbidden role or invalid CSRF, 404 missing or out-of-scope object, 409 stale state/duplicate/closed department, 422 invalid fields, 500 unexpected failure. Use 405 for unsupported methods.

GET /reports/operational.php uses the same admin check, date parameters and aggregation query as analytics. Return application/xml with attachment disposition and server-generated filename. Root operationalReport contains generatedAt, local date range, totals, department summaries and aggregated feedback. Serialize with XMLWriter or DOMDocument. No patient identifiers or comments.

Poll queue, journey, referral list and workload every configurable 5–10 seconds. Schedule the next request after completion, pause in background tabs, refresh on visibility return and back off on network failure. Keep last successful data with timestamp, show retry and stop on expired session.
