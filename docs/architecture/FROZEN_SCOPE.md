# Scope v1.0 · frozen 04 December 2026
| Feature | Acceptance boundary |
|---|---|
| Digital visit pass | Reception searches, registers or edits a profile and opens a visit once. An opaque random reference opens a protected printable QR pass and patient history. |
| Dynamic queues | Department/day tokens, FIFO calling, service, skip/cancel, own position and estimated wait. Anonymous display exposes serving token numbers only. |
| Journey | Timestamped events drive accessible text and interactive SVG stages, including optional services and return to OPD. |
| Referrals | Doctor requests laboratory/pharmacy service, assigned staff accept and complete it, optional OPD return. |
| Workload | Waiting, serving and completed counts, availability and configurable busy thresholds refresh asynchronously. |
| Analytics | Admin filters by local date, sees counts, mean waits and satisfaction and exports aggregate XML. |
| Feedback | Authenticated owner rates a completed visit once, 1–5, with optional escaped comment. Admin reviews. |

Roles are patient, receptionist, doctor, department_staff and admin. Use synthetic data. Exclusions include appointments, telemedicine, AI diagnosis or triage, payments, insurance, EMRs, prescriptions, inventory, lab equipment/results, SMS/WhatsApp, native apps, multi-hospital networking and paid APIs. Scope changes require explicit team approval.
