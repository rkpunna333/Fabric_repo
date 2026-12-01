CREATE   PROCEDURE observability.sp_reset_baseline
    @source_id VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM observability.schema_baseline WHERE source_id = @source_id;
    PRINT 'Baselines cleared for source: ' + @source_id;
END;

GO