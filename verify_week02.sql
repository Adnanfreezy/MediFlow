SELECT COUNT(*) AS core_tables FROM information_schema.tables WHERE table_schema=DATABASE();
SELECT status, COUNT(*) AS visits FROM visits GROUP BY status;
SELECT d.department_code, COUNT(q.id) AS completed_services,
       AVG(TIMESTAMPDIFF(MINUTE,q.created_at,q.called_at)) AS mean_wait_minutes
FROM departments d LEFT JOIN queue_entries q ON q.department_id=d.id AND q.status='completed'
GROUP BY d.id,d.department_code ORDER BY d.id;
SELECT AVG(TIMESTAMPDIFF(MINUTE,created_at,called_at)) AS overall_mean_wait FROM queue_entries;
SET @snapshot='2026-12-05 02:55:00';
SELECT v.visit_reference,d.department_code,q.stage_kind,q.token_number
FROM queue_entries q JOIN visits v ON v.id=q.visit_id JOIN departments d ON d.id=q.department_id
WHERE q.created_at<=@snapshot AND (q.called_at IS NULL OR q.called_at>@snapshot);
