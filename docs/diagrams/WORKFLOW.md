# Operational workflow
```mermaid
flowchart TD
  A[Reception searches or registers patient] --> B[Open visit and issue OPD token and pass]
  B --> C[Doctor calls and starts consultation]
  C --> D[Record optional referrals and finish OPD service]
  D --> E{Pending referral?}
  E -->|Yes| F[Assigned open department accepts next referral]
  F --> G[Queue then call, start and finish service]
  G --> H{Return requested?}
  H -->|Yes| I[Queue for OPD after availability check]
  I --> C
  H -->|No| E
  E -->|No| J[Doctor verifies obligations and closes visit]
  J --> K[Patient may submit feedback once]
  J --> L[Admin views aggregate reports]
```
A closed destination keeps the obligation pending. The patient dashboard reads committed stage changes and the public display reads serving tokens only.
