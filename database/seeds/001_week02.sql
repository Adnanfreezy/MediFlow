-- Synthetic fixtures. Run once on the freshly migrated database.

SET NAMES utf8mb4;

SET time_zone = '+00:00';

START TRANSACTION;

INSERT INTO users (id, username, email, full_name, password_hash, role) VALUES
  (1, 'reception', 'reception@example.invalid', 'Demo Reception', '$2y$10$k8wB6v4pCsDnz4dR8xLxWeIbYbi2JrhFTuNyvOAgNgrremgNCyQDi', 'receptionist'),
  (2, 'doctor', 'doctor@example.invalid', 'Demo OPD Doctor', '$2y$10$k8wB6v4pCsDnz4dR8xLxWeIbYbi2JrhFTuNyvOAgNgrremgNCyQDi', 'doctor'),
  (3, 'lab', 'lab@example.invalid', 'Demo Laboratory Staff', '$2y$10$k8wB6v4pCsDnz4dR8xLxWeIbYbi2JrhFTuNyvOAgNgrremgNCyQDi', 'department_staff'),
  (4, 'pharmacy', 'pharmacy@example.invalid', 'Demo Pharmacy Staff', '$2y$10$k8wB6v4pCsDnz4dR8xLxWeIbYbi2JrhFTuNyvOAgNgrremgNCyQDi', 'department_staff'),
  (5, 'admin', 'admin@example.invalid', 'Demo Administrator', '$2y$10$k8wB6v4pCsDnz4dR8xLxWeIbYbi2JrhFTuNyvOAgNgrremgNCyQDi', 'admin'),
  (6, 'patient-a', 'patient-a@example.invalid', 'Demo Patient A', '$2y$10$k8wB6v4pCsDnz4dR8xLxWeIbYbi2JrhFTuNyvOAgNgrremgNCyQDi', 'patient'),
  (7, 'patient-b', 'patient-b@example.invalid', 'Demo Patient B', '$2y$10$k8wB6v4pCsDnz4dR8xLxWeIbYbi2JrhFTuNyvOAgNgrremgNCyQDi', 'patient');

INSERT INTO patients (id, user_id, patient_reference, full_name, date_of_birth, registered_by, request_key) VALUES
  (1, 6, 'LK-DEMO-A', 'Demo Patient A', '1990-01-01', 1, 'patient-a'),
  (2, 7, 'LK-DEMO-B', 'Demo Patient B', '1991-02-02', 1, 'patient-b');

INSERT INTO departments (id, department_code, department_name, is_open, average_service_minutes, busy_threshold) VALUES
  (1, 'OPD', 'Outpatient department', 1, 10, 3),
  (2, 'LAB', 'Laboratory', 1, 15, 2),
  (3, 'PHARM', 'Pharmacy', 1, 5, 2);

INSERT INTO staff_assignments (user_id, department_id) VALUES
  (2, 1),
  (3, 2),
  (4, 3);

INSERT INTO visits (id, patient_id, registered_by, request_key, visit_reference, status, created_at, completed_at) VALUES
  (1, 1, 1, 'visit-a', 'DEMO-X72P', 'completed', '2026-12-05 02:30:00', '2026-12-05 02:40:00'),
  (2, 2, 1, 'visit-b', 'DEMO-K48N', 'completed', '2026-12-05 02:33:00', '2026-12-05 03:02:00');

INSERT INTO referrals (id, visit_id, from_department_id, to_department_id, referred_by, assigned_staff_id, request_key, service_request, return_to_opd, status, created_at, accepted_at, completed_at) VALUES
  (1, 2, 1, 2, 2, 3, 'lab-b', 'Laboratory service', 1, 'completed', '2026-12-05 02:45:00', '2026-12-05 02:47:00', '2026-12-05 02:55:00');

INSERT INTO queue_entries (visit_id, department_id, referral_id, handled_by, token_number, stage_kind, queue_date, status, created_at, called_at, started_at, completed_at) VALUES
  (1, 1, NULL, 2, 1, 'initial', '2026-12-05', 'completed', '2026-12-05 02:30:00', '2026-12-05 02:32:00', '2026-12-05 02:32:00', '2026-12-05 02:40:00'),
  (2, 1, NULL, 2, 2, 'initial', '2026-12-05', 'completed', '2026-12-05 02:33:00', '2026-12-05 02:41:00', '2026-12-05 02:41:00', '2026-12-05 02:46:00'),
  (2, 2, 1, 3, 1, 'service', '2026-12-05', 'completed', '2026-12-05 02:47:00', '2026-12-05 02:50:00', '2026-12-05 02:50:00', '2026-12-05 02:55:00'),
  (2, 1, 1, 2, 3, 'return', '2026-12-05', 'completed', '2026-12-05 02:55:00', '2026-12-05 02:58:00', '2026-12-05 02:58:00', '2026-12-05 03:02:00');

INSERT INTO visit_events (visit_id, department_id, actor_user_id, event_type, event_description, created_at) VALUES
  (1, 1, 1, 'visit_opened', 'Visit opened', '2026-12-05 02:30:00'),
  (1, 1, 1, 'queued', 'queued', '2026-12-05 02:30:00'),
  (1, 1, 2, 'called', 'called', '2026-12-05 02:32:00'),
  (1, 1, 2, 'service_started', 'service started', '2026-12-05 02:32:00'),
  (2, 1, 1, 'visit_opened', 'Visit opened', '2026-12-05 02:33:00'),
  (2, 1, 1, 'queued', 'queued', '2026-12-05 02:33:00'),
  (1, 1, 2, 'service_completed', 'service completed', '2026-12-05 02:40:00'),
  (1, 1, 2, 'visit_closed', 'Visit closed', '2026-12-05 02:40:00'),
  (2, 1, 2, 'called', 'called', '2026-12-05 02:41:00'),
  (2, 1, 2, 'service_started', 'service started', '2026-12-05 02:41:00'),
  (2, 1, 2, 'referral_created', 'Lab requested with return to OPD', '2026-12-05 02:45:00'),
  (2, 1, 2, 'service_completed', 'service completed', '2026-12-05 02:46:00'),
  (2, 2, 3, 'referral_accepted', 'Laboratory accepted request', '2026-12-05 02:47:00'),
  (2, 2, 3, 'queued', 'queued', '2026-12-05 02:47:00'),
  (2, 2, 3, 'called', 'called', '2026-12-05 02:50:00'),
  (2, 2, 3, 'service_started', 'service started', '2026-12-05 02:50:00'),
  (2, 2, 3, 'service_completed', 'service completed', '2026-12-05 02:55:00'),
  (2, 2, 3, 'referral_completed', 'Laboratory service resolved', '2026-12-05 02:55:00'),
  (2, 1, 3, 'queued', 'queued', '2026-12-05 02:55:00'),
  (2, 1, 2, 'called', 'called', '2026-12-05 02:58:00'),
  (2, 1, 2, 'service_started', 'service started', '2026-12-05 02:58:00'),
  (2, 1, 2, 'service_completed', 'service completed', '2026-12-05 03:02:00'),
  (2, 1, 2, 'visit_closed', 'Visit closed', '2026-12-05 03:02:00');

COMMIT;
