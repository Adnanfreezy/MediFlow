# Integration contracts
| Operation | Writer and atomic effects |
|---|---|
| Open visit | Patients service invokes queues on the same PDO transaction. Verify OPD open, insert visit, initial OPD token and registration/enqueue events. Roll back all on failure. |
| Call next | Queue owner selects oldest eligible waiting row for assigned department by queue_date, token_number then id. Protect selection and conditional waiting → called update under department lock. Emit one call event. |
| Start / finish | Verify assignment, current state and actor. Record actual timestamps. Queue called → in_service → completed. A referred service also advances accepted → in_progress → completed and appends events in the same transaction. |
| Submit referral | Doctor on assigned active OPD consultation creates pending request. Multiple destinations may be pending. OPD completion releases the visit for the oldest pending service. |
| Accept referral | Assigned destination staff accepts only the next eligible pending referral after previous stage ends, checks open department, inserts token, sets accepted and records event atomically. |
| Return and close | On completion, a requested return creates an OPD stage before the next pending service. If OPD is closed, keep the return obligation visible and retry assignment after reopening. Doctor closes active visit only after all required services and returns resolve. |
| Feedback | Tracking checks signed-in profile, completed visit and unique visit_id before insert. Admin consumes aggregate projections. |

## Concurrency and exceptions
Use the same ordering for every multi-row writer: lock all affected departments by ascending id, then visit, referral and queue rows. For call-next, select the FIFO candidate while holding the department lock, then lock its visit and recheck eligibility before updating. Reads used to discover department IDs are provisional. Re-read affected state under locks and restart if the set changed. Assign token as department/day MAX(token_number)+1 under its department lock. Use short transactions and bounded deadlock retries with the same request key. Return 409 for stale actions. One active queue stage per visit. Initial proposed capacity is one called/in-service patient per department. For retries of call-next, bind the action to the expected head token and reject a changed head.

Waiting or called stages may be skipped or cancelled by assigned staff with a reason event. A skipped required stage blocks progression until requeued or explicitly cancelled with its referral by authorized staff. In-service work requires explicit completion or authorized cancellation with an event. Cancellation of an active visit by authorized staff (proposed assigned OPD doctor) closes outstanding work atomically. Confirm cancellation and requeue permissions before implementation. Completed/cancelled visits are terminal.

## Live projections
Carry waiting entries across local midnight in FIFO order. Position = 1 + count of waiting entries ahead. Estimated wait = ahead × mean service duration + estimated remaining active time (floor zero). Use configured department minutes until five valid completed durations exist (proposed), then mean of latest 20 valid durations. Called but unstarted uses the full estimate. Label estimates. Exclude skipped/cancelled rows. Closed overrides busy, otherwise busy when waiting count ≥ configured threshold.

Daily visit counts group by registration local date, completions by completion local date. Active and waiting metrics are snapshots at the selected interval end, reconstructed from events for past dates. Mean wait uses called_at − created_at for called entries in range. No samples yields null. Convert inclusive local date selections into half-open UTC bounds. Workload counts called/in_service as serving. Journey and analytics consume committed records only. Share these definitions between dashboard and XML.
