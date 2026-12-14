-- Ahmed Elsayed
-- Lab only: SINGLE_USER WITH ROLLBACK IMMEDIATE disconnects other sessions.
-- Review backups and plan downtime before any maintenance outside a lab.
USE master;
GO

DBCC CHECKDB ('Project')
WITH NO_INFOMSGS, ALL_ERRORMSGS;
GO

ALTER DATABASE Project
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

DBCC CHECKDB ('Project', REPAIR_REBUILD)
WITH ALL_ERRORMSGS;
GO

ALTER DATABASE Project
SET MULTI_USER;
GO

SELECT name, state_desc, user_access_desc
FROM sys.databases
WHERE name = 'Project';
GO

SELECT COUNT(*) AS TotalEmployees
FROM Project.HR.Employee;
GO
