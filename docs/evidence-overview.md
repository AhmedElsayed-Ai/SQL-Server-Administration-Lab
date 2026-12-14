# Evidence overview

## Available artifacts reviewed

| Artifact | What it documents |
| --- | --- |
| Database recovery T-SQL script | Latest full-backup selection, transaction log backup, restore into a separate database, DBCC CHECKDB and employee record-count comparison. Script existence is confirmed; execution output has not yet been included. |
| Disk Usage Summary | Report generated December 13, 2026; database and transaction log disk usage and growth history. |
| Query Statistics History | Report generated December 13, 2026; query execution statistics and ranking by performance metrics such as CPU and I/O. |
| Server Activity History | Report generated December 13, 2026; resource consumption and server activity. The report indicates the collection set was running. |

## Evidence pending review

The original academic project also specifies maintenance plans, security permissions, integrity checks, replication, log shipping, performance traces and alert configuration. These are project scope items, not individually verified completion claims in this portfolio.

Raw PDF exports, backup files, screenshots and query outputs are not included yet. They must be checked for sensitive information and publication permissions before upload.

## Recovery script limitations

The script is preserved from the academic lab. It uses fixed database names, file paths and logical file names; it requires matching lab configuration and a valid backup chain. A single log backup might not bridge all intervening log backups. Test only in an authorized non-production environment and validate recovery results before relying on it.
