CREATE TABLE [observability].[schema_metadata] (
    [run_id]             VARCHAR (200) NOT NULL,
    [source_id]          VARCHAR (100) NOT NULL,
    [column_name]        VARCHAR (200) NOT NULL,
    [data_type]          VARCHAR (100) NULL,
    [is_nullable]        BIT           NULL,
    [ordinal_position]   INT           NULL,
    [column_fingerprint] VARCHAR (64)  NULL,
    [captured_at]        DATETIME2 (3) NULL
);


GO