# Planned verification
Use a disposable MySQL 8 database and [synthetic fixtures](DEMO_DATA.md). Unit-test validation, transitions, estimate/date arithmetic. Integration-test real PDO, cookies and HTTP response contracts. Use independent connections and a synchronization barrier for races. Record fixture, steps, expected/observed result, revision and tester in qa_evidence after execution.

| Area | Exercise and expected outcome |
|---|---|
| Authentication | Valid account enters correct dashboard with rotated session ID. Invalid/inactive logins fail generically, throttling limits repeats, logout invalidates cookie and protected reads. |
| Registration | Invalid demographics yield field errors. Retry same submission yields one profile/visit/token. Search and update work for reception. QR/print contains opaque reference. Another patient cannot retrieve the pass. Closed OPD rolls back visit creation. |
| Queue | Two workers allocate tokens concurrently and receive distinct numbers. Concurrent calls on one head produce one call event. Repeat start/finish fails safely. Skips/cancellations leave FIFO; requeue uses a fresh token. Check midnight rollover, empty queue and fallback estimate. |
| Referrals | Deny invalid destinations and wrong department. Retry creation and accept concurrently: one active referral and one queue stage. Exercise direct completion, two referrals, OPD return and closure before acceptance. Required work blocks visit closure. |
| Journey and AJAX | Only selected stages appear in SVG and equivalent text. Timestamps/events remain ordered. Hidden tabs pause, slow responses never overlap, offline and expired session have recoverable UI states. Verify separate accounts cannot cross-read visits. |
| Workload and reports | Compare threshold boundary, closed-state precedence, snapshot counts, mean wait and local-date filters against hand-calculated fixtures. Parse downloaded XML, compare dashboard counts and verify admin restriction and absence of identifiers. |
| Feedback | Completed owner can rate once; concurrent submit yields one row. Reject wrong owner, active visit, ratings outside range and long comments. Escape text in admin view; aggregate only rated visits. |
| Security | Verify parameter binding, contextual escaping, role and object checks, CSRF rejection, safe logs, opaque pass URLs, token-only public JSON and HTTP denial of internal paths. |
| Accessibility and media | Exercise keyboard and screen reader flows, focus after AJAX/modal, labels, visible focus, contrast, reduced motion, caption timing, responsive layouts at phone/tablet/desktop and print. Validate HTML/CSS, record actual Lighthouse accessibility and performance scores (targets ≥85 each). |

No application suite exists at the inspected revision. Attach genuine outputs and note environment limitations at each checkpoint.
