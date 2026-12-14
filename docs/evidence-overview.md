# Evidence overview

Reviewed against the original 25-file academic submission archive dated December 13, 2026. The following is a privacy-safe summary of actual artifacts, not a copy of the assignment instructions or raw report contents.

| Evidence | Verified observation |
| --- | --- |
| Server and SQL Agent service reports | Default and named SQL Server instances and their Agent services were running with automatic startup; Database Mail account and operator were configured. Actual delivery was not tested by these reports. |
| Database configuration | Data and log files were placed on separate lab volumes. A nine-column employee table contained 14 sample records, one clustered primary key and two nonclustered indexes. |
| Access control | SQL logins and database users were configured; one role/account received SELECT, and another received INSERT, UPDATE and DELETE permissions on the employee table. |
| Snapshot replication | Publication monitor output recorded a snapshot publication with one subscription. |
| Database mirroring | Principal and mirror reports both recorded SYNCHRONIZED state with FULL safety level. Legacy mirroring is a lab exercise, not a new production HA recommendation. |
| Secondary instance | Reports showed a second running instance with separate data and log paths and HeadOffice and BranchOffice databases. |
| SQL Agent alerts | Export contained 21 alerts, including configured alerts for deadlocks, memory grants pending, connections, offline databases, database failures, log shipping failures and replication agent failure. Notification delivery is not established. |
| Performance monitoring | The submission includes Disk Usage Summary, Server Activity History and Query Statistics History reports; a Windows Performance Monitor baseline contains CPU, memory, disk and SQL Server counters. |
| Recovery and maintenance | Original backup file and scripts for recovery, integrity checking and repair, and prevention of accidental table deletion were present. Script execution outcomes are not independently verified by script contents. |

## Included scripts

- [Restore test](../scripts/database-restore-test.sql): separate test database, full and log backup recovery and integrity/record-count checks. The backup chain must be validated; one log backup may not cover all intermediate backups.
- [DDL trigger](../scripts/prevent-table-drop.sql): lab example blocking DROP_TABLE for a designated database user. It is not a substitute for least-privilege permissions.
- [Integrity check](../scripts/database-integrity-check.sql): DBCC CHECKDB, controlled single-user maintenance, REPAIR_REBUILD and restoration of multi-user access. Safety notes added for portfolio use.

## Report text extracts

- [Disk Usage Summary](../reports/disk-usage-summary.md)
- [Query Statistics History](../reports/query-statistics-history.md)
- [Server Activity History](../reports/server-activity-history.md)

These links are text extracts. The corresponding original PDFs with charts are linked in the [project overview](../README.md).

## Selected original evidence and excluded artifacts

The five original screenshots and three original monitoring PDFs are now included in the repository. The archive also contains a SQL Profiler trace, raw report exports, a database backup and a bulk-data file. Raw reports contain login password hashes, internal account details and sample employee data; these and other unreviewed binaries are deliberately excluded. [Screenshot findings](screenshot-findings.md) now document the reviewed images. Log shipping results and final merge replication completion still require further evidence. No course instructions, credentials, hashes or employee records have been copied here.
