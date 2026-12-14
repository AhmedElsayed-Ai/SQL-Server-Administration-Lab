# SQL Server troubleshooting and recovery acceptance

This document supplements the original December 2026 assignment. The scenarios are proposed diagnostic procedures and not additional successful incidents.

| Scenario | Check | Acceptance evidence |
| --- | --- | --- |
| SQL application cannot connect | Service state, instance name, TCP/IP listener, authentication, firewall and application connection string | Authorized connection and benign query; recorded error details |
| Database access denied | Login, mapped user, database permissions and role membership | Intended operations succeed and unauthorized ones fail |
| Backup or restore fails | Backup history, media availability, logical file names, recovery model, backup sequence and LSN continuity | Restore to a separate test database, integrity and application/data checks |
| SQL Agent job or alert fails | Agent service, job history, operator and Database Mail configuration | Controlled test job and actual notification receipt |
| Replication or mirroring problem | Agent history, connectivity, role/state and synchronization | Confirm expected data/state under controlled conditions |
| Performance degradation | CPU, memory, storage, query statistics and waits | Repeatable measurements before and after approved change |

## Script safeguards

The original restore exercise uses a latest full backup and a newly created copy-only transaction log backup. That sequence is not guaranteed to form a complete recovery chain. Check backup headers, database recovery model, logical file names, required media families, recovery forks and all required intervening log backups. Restore to a disposable separate database with unique paths and verify each step. A matching row count alone is insufficient to establish no transaction loss.

The integrity-maintenance exercise contains SINGLE_USER WITH ROLLBACK IMMEDIATE and REPAIR_REBUILD. These may interrupt active sessions and require approved downtime, verified backups and an explicit recovery plan. Prefer a read-only DBCC CHECKDB and review results before any repair. If a failure interrupts maintenance, verify and restore intended access mode with an approved procedure. No script should be run on a production database as supplied.

The DDL trigger demonstrates a designated database-user policy. It does not replace permission management; privileged administrators and other identities may not be covered. Test only in a disposable lab database.

## Evidence boundaries

Existing original screenshots demonstrate configured maintenance, a point-in-time replication view and tuning analysis. The 0% estimated tuning improvement is retained. Three original monitoring reports and their text extracts remain linked. Neither recovery success nor alert delivery is independently demonstrated by a configuration or script alone.
