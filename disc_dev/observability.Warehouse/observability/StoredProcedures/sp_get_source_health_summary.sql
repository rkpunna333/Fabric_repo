CREATE   PROCEDURE observability.sp_get_source_health_summary
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        source_id,
        source_name,
        health_status,
        final_decision,
        critical_event_count,
        warning_event_count,
        last_checked_at,
        DATEDIFF(MINUTE, last_checked_at, GETDATE()) AS minutes_since_check
    FROM observability.vw_source_health
    ORDER BY
        CASE health_status WHEN 'RED' THEN 0 WHEN 'AMBER' THEN 1 ELSE 2 END,
        last_checked_at DESC;
END;

GO