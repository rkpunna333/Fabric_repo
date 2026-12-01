CREATE VIEW observability.vw_drift_timeline AS
SELECT
    d.detected_at,
    s.source_name,
    d.event_category,
    d.event_type,
    d.column_name,
    d.old_value,
    d.new_value,
    d.severity,
    d.action_taken
FROM observability.drift_events d
JOIN observability.source_registry s ON s.source_id = d.source_id
WHERE d.detected_at >= DATEADD(DAY, -30, GETDATE());

GO