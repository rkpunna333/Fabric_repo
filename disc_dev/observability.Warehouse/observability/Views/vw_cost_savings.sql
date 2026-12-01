CREATE VIEW observability.vw_cost_savings AS
SELECT
    CAST(started_at AS DATE)                            AS run_date,
    COUNT(*)                                            AS total_runs,
    SUM(CASE WHEN skipped_reason IS NOT NULL THEN 1 ELSE 0 END)  AS skipped_runs,
    SUM(CASE WHEN final_decision = 'STOP'    THEN 1 ELSE 0 END)  AS stopped_runs,
    SUM(CASE WHEN final_decision = 'PROCEED' AND skipped_reason IS NULL THEN 1 ELSE 0 END) AS clean_runs
FROM observability.pipeline_run_log
GROUP BY CAST(started_at AS DATE);

GO