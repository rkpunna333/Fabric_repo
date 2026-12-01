CREATE VIEW observability.vw_source_health AS
SELECT
    s.source_id,
    s.source_name,
    s.source_type,
    r.final_decision,
    r.critical_event_count,
    r.warning_event_count,
    r.finished_at AS last_checked_at,
    r.duration_seconds,
    CASE
        WHEN r.final_decision = 'STOP'    THEN 'RED'
        WHEN r.warning_event_count > 0     THEN 'AMBER'
        ELSE                                    'GREEN'
    END AS health_status
FROM observability.source_registry s
LEFT JOIN observability.pipeline_run_log r
    ON  r.source_id = s.source_id
    AND r.run_id = (
        SELECT TOP 1 run_id
        FROM   observability.pipeline_run_log
        WHERE  source_id = s.source_id
        ORDER  BY started_at DESC
    )
WHERE s.is_active = 1;

GO