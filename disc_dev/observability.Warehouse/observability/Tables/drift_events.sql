CREATE TABLE [observability].[drift_events] (
    [event_id]       VARCHAR (50)  NOT NULL,
    [run_id]         VARCHAR (200) NOT NULL,
    [source_id]      VARCHAR (100) NOT NULL,
    [event_category] VARCHAR (20)  NOT NULL,
    [event_type]     VARCHAR (50)  NOT NULL,
    [column_name]    VARCHAR (200) NULL,
    [old_value]      VARCHAR (500) NULL,
    [new_value]      VARCHAR (500) NULL,
    [severity]       VARCHAR (20)  NOT NULL,
    [action_taken]   VARCHAR (20)  NULL,
    [detected_at]    DATETIME2 (3) NULL
);


GO