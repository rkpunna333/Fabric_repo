CREATE TABLE [observability].[schema_baseline] (
    [source_id]              VARCHAR (100) NOT NULL,
    [baseline_type]          VARCHAR (50)  NOT NULL,
    [baseline_run_id]        VARCHAR (200) NOT NULL,
    [table_fingerprint_hash] VARCHAR (64)  NULL,
    [promoted_at]            DATETIME2 (3) NULL,
    [promoted_by]            VARCHAR (200) NULL
);


GO