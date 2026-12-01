CREATE TABLE [observability].[table_fingerprint] (
    [run_id]                 VARCHAR (200) NOT NULL,
    [source_id]              VARCHAR (100) NOT NULL,
    [table_fingerprint_hash] VARCHAR (64)  NOT NULL,
    [column_count]           INT           NULL,
    [file_last_modified]     VARCHAR (100) NULL,
    [file_size_bytes]        BIGINT        NULL,
    [captured_at]            DATETIME2 (3) NULL
);


GO