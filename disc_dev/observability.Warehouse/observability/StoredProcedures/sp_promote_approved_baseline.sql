CREATE   PROCEDURE observability.sp_promote_approved_baseline
    @source_id   VARCHAR(100),
    @run_id      VARCHAR(200),
    @promoted_by VARCHAR(200) = 'MANUAL'
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @hash VARCHAR(64);
    SELECT @hash = table_fingerprint_hash
    FROM   observability.table_fingerprint
    WHERE  run_id = @run_id AND source_id = @source_id;

    IF @hash IS NULL
    BEGIN
        RAISERROR('Run ID %s not found for source %s.', 16, 1, @run_id, @source_id);
        RETURN;
    END

    MERGE observability.schema_baseline AS tgt
    USING (SELECT @source_id AS source_id) AS src
        ON tgt.source_id = src.source_id AND tgt.baseline_type = 'APPROVED_BASELINE'
    WHEN MATCHED THEN
        UPDATE SET baseline_run_id         = @run_id,
                   table_fingerprint_hash   = @hash,
                   promoted_at               = GETDATE(),
                   promoted_by                = @promoted_by
    WHEN NOT MATCHED THEN
        INSERT (source_id, baseline_type, baseline_run_id, table_fingerprint_hash, promoted_by)
        VALUES (@source_id, 'APPROVED_BASELINE', @run_id, @hash, @promoted_by);

    PRINT 'Approved baseline promoted for source: ' + @source_id + ', run: ' + @run_id;
END;

GO