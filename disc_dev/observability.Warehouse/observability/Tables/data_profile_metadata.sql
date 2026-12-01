CREATE TABLE [observability].[data_profile_metadata] (
    [run_id]              VARCHAR (200) NOT NULL,
    [source_id]           VARCHAR (100) NOT NULL,
    [column_name]         VARCHAR (200) NOT NULL,
    [row_count]           BIGINT        NULL,
    [null_count]          BIGINT        NULL,
    [null_pct]            FLOAT (53)    NULL,
    [distinct_count]      BIGINT        NULL,
    [distinct_ratio]      FLOAT (53)    NULL,
    [min_value_numeric]   FLOAT (53)    NULL,
    [max_value_numeric]   FLOAT (53)    NULL,
    [avg_length]          FLOAT (53)    NULL,
    [duplicate_key_count] BIGINT        NULL,
    [profile_vector]      VARCHAR (200) NULL,
    [captured_at]         DATETIME2 (3) NULL
);


GO