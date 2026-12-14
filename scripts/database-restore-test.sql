-- Ahmed Elsayed
-- Step 21 - Database Restore Without Transaction Loss

USE master;
GO

DECLARE @FullBackup NVARCHAR(4000);
DECLARE @Position INT;
DECLARE @LogBackup NVARCHAR(4000);

IF @@SERVICENAME <> 'MSSQLSERVER'
    THROW 50001, 'Wrong SQL Server instance.', 1;

IF DB_ID('Project_RestoreTest_Final') IS NOT NULL
    THROW 50002, 'Test database already exists.', 1;

-- Find latest full backup
SELECT TOP (1)
    @FullBackup = m.physical_device_name,
    @Position = b.position
FROM msdb.dbo.backupset b
JOIN msdb.dbo.backupmediafamily m
    ON b.media_set_id = m.media_set_id
WHERE b.database_name = 'Project'
AND b.type = 'D'
ORDER BY b.backup_finish_date DESC;

IF @FullBackup IS NULL
    THROW 50003, 'No full backup found.', 1;

-- Create a new transaction log backup
SET @LogBackup =
    N'C:\SQLBackups\Project_Final_Log_' +
    CONVERT(NVARCHAR(36), NEWID()) + N'.trn';

BACKUP LOG Project
TO DISK = @LogBackup
WITH COPY_ONLY, CHECKSUM, STATS = 10;

-- Restore full backup to a separate database
RESTORE DATABASE Project_RestoreTest_Final
FROM DISK = @FullBackup
WITH FILE = @Position,
MOVE 'Project'
TO 'E:\SQLData\Project_RestoreTest_Final.mdf',
MOVE 'Project_log'
TO 'F:\SQLLogs\Project_RestoreTest_Final_log.ldf',
NORECOVERY,
STATS = 10;

-- Restore transaction log
RESTORE LOG Project_RestoreTest_Final
FROM DISK = @LogBackup
WITH RECOVERY, STATS = 10;

-- Verify restored database
DBCC CHECKDB ('Project_RestoreTest_Final')
WITH NO_INFOMSGS;

SELECT name, state_desc, recovery_model_desc
FROM sys.databases
WHERE name IN ('Project', 'Project_RestoreTest_Final');

SELECT COUNT(*) AS OriginalEmployees
FROM Project.HR.Employee;

SELECT COUNT(*) AS RestoredEmployees
FROM Project_RestoreTest_Final.HR.Employee;

SELECT * 
FROM Project_RestoreTest_Final.HR.Employee
WHERE EmployeeID = 'I701';
GO
