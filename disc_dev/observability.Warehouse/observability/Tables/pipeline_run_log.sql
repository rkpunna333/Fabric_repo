CREATE TABLE [observability].[pipeline_run_log] (
    [run_id]               VARCHAR (200) NOT NULL,
    [adf_pipeline_run_id]  VARCHAR (100) NULL,
    [source_id]            VARCHAR (100) NOT NULL,
    [skipped_reason]       VARCHAR (500) NULL,
    [schema_drift_found]   BIT           NULL,
    [data_drift_found]     BIT           NULL,
    [critical_event_count] INT           NULL,
    [warning_event_count]  INT           NULL,
    [final_decision]       VARCHAR (10)  NOT NULL,
    [started_at]           DATETIME2 (3) NULL,
    [finished_at]          DATETIME2 (3) NULL,
    [duration_seconds]     FLOAT (53)    NULL
);


GO