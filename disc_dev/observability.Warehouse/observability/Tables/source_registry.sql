CREATE TABLE [observability].[source_registry] (
    [source_id]                    VARCHAR (100) NOT NULL,
    [source_name]                  VARCHAR (200) NOT NULL,
    [source_type]                  VARCHAR (50)  NOT NULL,
    [adls_container]               VARCHAR (200) NULL,
    [adls_path]                    VARCHAR (500) NULL,
    [key_columns]                  VARCHAR (500) NULL,
    [is_active]                    BIT           NULL,
    [check_schema]                 BIT           NULL,
    [check_data_profile]           BIT           NULL,
    [stop_on_schema_change]        BIT           NULL,
    [adf_downstream_pipeline_name] VARCHAR (200) NULL,
    [created_at]                   DATETIME2 (3) NULL
);


GO