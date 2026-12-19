# Walkthrough and expected reporting figures
Fixture date: 5 December 2026. All displayed times are Asia/Colombo. Interpret snapshots immediately after all events at the stated minute. Called and in-service entries count as serving. The Week 2 seed stores the final state; use event/interval timestamps to reconstruct earlier states.

| Service | Queue / call / finish | Wait |
|---|---|---:|
| A · first OPD | 08:00 / 08:02 / 08:10 | 2 min |
| B · first OPD | 08:03 / 08:11 / 08:16 | 8 min |
| B · laboratory | 08:17 / 08:20 / 08:25 | 3 min |
| B · return OPD | 08:25 / 08:28 / 08:32 | 3 min |

| Local time | Active visits | Waiting | Serving | Closed visits | Journey detail |
|---|---:|---:|---:|---:|---|
| 08:03 | 2 | 1 | 1 | 0 | A in OPD and B waiting |
| 08:17 | 1 | 1 | 0 | 1 | Laboratory accepts B |
| 08:20 | 1 | 0 | 1 | 1 | Laboratory serves B |
| 08:25 | 1 | 1 | 0 | 1 | B waiting for return to OPD |
| 08:32 | 0 | 0 | 0 | 2 | Both visits closed |

For the local reporting day [00:00, next midnight), the UTC bounds are 4 December 18:30 inclusive and 5 December 18:30 exclusive. Registered visits: 2. Completed visits: 2. Completed services: OPD 3, LAB 1, PHARM 0. OPD mean wait = 13/3 minutes; LAB = 3 minutes. Overall mean = 16/4 = 4 minutes. PHARM has no observations, so report its mean as unavailable. No ratings were submitted; the satisfaction mean is also unavailable. Patient A may submit feedback from 08:10 and B from 08:32, once per completed visit.

Replay with database/verify_week02.sql after installing the two SQL files. The two-page wireframe provides both a visual path and an ordered text equivalent for the same visits.
