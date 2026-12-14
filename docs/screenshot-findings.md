# Screenshot findings — SQL Server 2025 lab

All screenshots were reviewed from the original academic submission archive. The environment and employee records are simulated training data, as confirmed by the student.

| Screenshot | Observed evidence |
| --- | --- |
| [4.png](../screenshots/01-index-maintenance.png) | Weekly SQL Agent maintenance plan configured to rebuild Employee indexes and update statistics with a full scan every Sunday at 5 AM. |
| [7.png](../screenshots/02-daily-backup-plan.png) | Daily full database backup maintenance plan configured for 10 PM; disk destination and backup compression enabled. |
| [9.png](../screenshots/03-integrity-maintenance-plan.png) | Database integrity check followed by a shrink task, configured for Mondays and Thursdays at 2 AM. This was a course exercise, not a recommendation to routinely shrink production databases. |
| [15.png](../screenshots/04-merge-replication-monitor.png) | Merge replication monitor showed a running synchronization with one Employee insert uploaded to the publisher, zero conflicts and 100% download progress. Final completion of that session was not captured. |
| [16.png](../screenshots/05-database-tuning-advisor.png) | Database Engine Tuning Advisor session finished successfully; estimated improvement was 0%. Existing indexes were displayed. No performance improvement is claimed. |

These observations document actual lab configurations and tool output. They do not establish production experience or successful execution of every scheduled job. Original images are linked above and displayed in the [project overview](../README.md).
