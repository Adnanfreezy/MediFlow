# Relationships
```mermaid
erDiagram
  USERS o|--o| PATIENTS : links
  USERS ||--o{ STAFF_ASSIGNMENTS : holds
  DEPARTMENTS ||--o{ STAFF_ASSIGNMENTS : assigns
  PATIENTS ||--o{ VISITS : attends
  USERS ||--o{ VISITS : registers
  VISITS ||--o{ REFERRALS : requires
  USERS ||--o{ REFERRALS : orders
  USERS o|--o{ REFERRALS : accepts
  DEPARTMENTS ||--o{ REFERRALS : sends
  DEPARTMENTS ||--o{ REFERRALS : receives
  VISITS ||--o{ QUEUE_ENTRIES : progresses
  DEPARTMENTS ||--o{ QUEUE_ENTRIES : serves
  REFERRALS o|--o{ QUEUE_ENTRIES : schedules
  USERS o|--o{ QUEUE_ENTRIES : handles
  VISITS ||--o{ VISIT_EVENTS : records
  USERS ||--o{ VISIT_EVENTS : initiates
  DEPARTMENTS o|--o{ VISIT_EVENTS : contextualizes
  VISITS ||--o| FEEDBACK : receives
```
