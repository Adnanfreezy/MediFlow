# OPD queue reads
Run the sample from src/modules/queues/prototype with `python3 -m http.server 3030`. Open http://localhost:3030. Select a view and sample; Refresh repeats the read. Failed request deliberately requests a missing fixture. The selector demonstrates two layouts using synthetic local JSON. Protected PHP handlers are a later milestone.

| Planned read | Caller and parameter | Successful data |
|---|---|---|
| GET /api/queues/public.php | Public; departmentCode=OPD | servingTokens, a list of formatted token strings |
| GET /api/queues/status.php | Owning patient or assigned authorized staff; visitReference | token, state, position, estimatedMinutes |

Fixtures contain complete success examples. Public empty returns an empty list. A known private visit with no active stage returns empty data. Unknown department or inaccessible visit returns 404, missing sign-in on a private read 401, forbidden role 403 and invalid parameters 422. Sample error: `{"success":false,"message":"Visit unavailable.","errors":{}}`. Use no-store for private responses. Derive permissions server-side. Public data contains serving tokens only.

Token 002 has four estimated minutes remaining. Two people are waiting ahead of token 006. Position is 3; estimated wait is 4 + 2 × 10 = 24 minutes. Leading zeroes are significant on display. This fixture is separate from the A/B analytics scenario.
