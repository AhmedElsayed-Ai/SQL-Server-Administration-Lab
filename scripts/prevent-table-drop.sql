-- Academic lab example: database-level DDL trigger.
USE Project;
GO

CREATE TRIGGER trg_PreventDropTable
ON DATABASE
FOR DROP_TABLE
AS
BEGIN
    IF USER_NAME() = 'woot'
    BEGIN
        PRINT 'Dropping tables is not allowed.';
        ROLLBACK TRANSACTION;
    END
END;
GO
