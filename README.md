# SQL Server 2025 | Database Administration & Monitoring Lab

**Ahmed Elsayed** · Academic IT Portfolio · triOS College · December 2026

[Ahmed Elsayed — Personal Website & Technical Portfolio](https://ahmedelsayed-ai.github.io/AhmedElsayed-Ai/)

A hands-on enterprise database infrastructure lab focused on Microsoft SQL Server administration, application support, access management, recovery, availability and performance monitoring. Built in a virtual Windows Server environment using simulated training data.

## Project at a glance

| 2 SQL Server instances | 21 configured alerts | 5 original screenshots | 3 original PDF reports |
| :---: | :---: | :---: | :---: |

**Tools:** Windows Server 2025 · SQL Server 2025 · SSMS · T-SQL · SQL Server Agent · SQL Server Profiler · Database Engine Tuning Advisor · Windows Performance Monitor

## Architecture

The logical view below summarizes the lab components documented in the project artifacts. It is not a production topology or a claim of separate physical servers.

```mermaid
flowchart TD
    A["Administrator / SSMS"] --> B["Windows Server 2025 VM"]
    B --> C["Default SQL Server instance"]
    B --> D["Named SQL Server instance"]
    C --> E["Project database"]
    C --> F["Performance Data Warehouse"]
    D --> G["HeadOffice / BranchOffice databases"]
    E <-->|"Replication / mirroring exercises"| D
    E --> H["Backup and restore test"]
    C --> I["SQL Server Agent / maintenance plans"]
    I --> J["Alerts and monitoring"]
    F --> K["Performance reports"]
```

## What I worked on

- **Infrastructure:** two SQL Server instances, Database Engine and Agent services, authentication and TCP/IP configuration.
- **Database administration:** separate data and log file locations, tables, clustered and nonclustered indexes, logins and granular permissions.
- **Recovery and maintenance:** full and transaction log backup workflow, restore to a separate test database, integrity checks, index and statistics maintenance, scheduled jobs.
- **Availability:** snapshot and merge replication, synchronized principal/mirror states in the exported reports, and log shipping as part of the course scope.
- **Monitoring:** SQL Agent alerts, performance data collection, query statistics, disk usage, Profiler and tuning analysis.

## Execution evidence — original screenshots

### 1. Automated index maintenance

Weekly index rebuilding and full-scan statistics update configuration.

![Index maintenance plan](screenshots/01-index-maintenance.png)

### 2. Scheduled database backups

Daily full backup plan configured for 10 PM, including backup compression.

![Daily backup maintenance plan](screenshots/02-daily-backup-plan.png)

### 3. Database integrity maintenance

Scheduled integrity check and shrink task as specified by the academic exercise. Routine database shrinking is not recommended for production.

![Database integrity maintenance plan](screenshots/03-integrity-maintenance-plan.png)

### 4. Merge replication monitoring

The captured synchronization showed one sample insert uploaded, zero conflicts and 100% download progress; the session was still running when captured.

![Merge replication monitor](screenshots/04-merge-replication-monitor.png)

### 5. Performance tuning analysis

Database Engine Tuning Advisor completed the analysis. Estimated improvement was 0%; no performance improvement is claimed.

![Database Engine Tuning Advisor](screenshots/05-database-tuning-advisor.png)

## Performance monitoring — original PDF exports

Generated on December 13, 2026. The original reports preserve the charts and formatting; text extracts are also available for accessibility.

| Report | Original PDF | Text extract |
| --- | --- | --- |
| Disk Usage Summary | [Open PDF](reports/06-disk-usage-summary.pdf) | [View data](reports/disk-usage-summary.md) |
| Query Statistics History | [Open PDF](reports/07-query-statistics-history.pdf) | [View data](reports/query-statistics-history.md) |
| Server Activity History | [Open PDF](reports/08-server-activity-history.pdf) | [View data](reports/server-activity-history.md) |

**Selected observations:** the Performance Data Warehouse data file grew from 100 MB to 300 MB across the recorded collection points; the Project database data and log files remained at 64 MB each. Query Statistics and Server Activity collection sets were running at report generation. These are measurements from this small lab, not production performance benchmarks.

## T-SQL and supporting documentation

| Artifact | Purpose |
| --- | --- |
| [Database recovery test](scripts/database-restore-test.sql) | Full backup selection, transaction log backup, separate restore database and integrity/record checks |
| [DDL trigger](scripts/prevent-table-drop.sql) | Prevent accidental table deletion by a designated database user |
| [Database integrity check](scripts/database-integrity-check.sql) | CHECKDB and controlled repair workflow in a test environment |
| [Evidence overview](docs/evidence-overview.md) | Verified observations and evidence limitations |
| [Screenshot findings](docs/screenshot-findings.md) | Explanation of the five original screenshots |

## Troubleshooting and recovery validation

[SQL Server support runbook](docs/troubleshooting-and-recovery.md) covers connection failures, permissions, backup chains, Agent jobs, replication and performance. The original maintenance and recovery scripts are lab-only examples; validate the complete backup chain and plan downtime before any repair operation.

## Relevance to enterprise application support

This project demonstrates practical familiarity with SQL-backed applications: service and database availability, authentication and permissions, maintenance scheduling, backup recovery workflows, performance diagnostics and technical documentation.

## Scope and limitations

This is an academic project with simulated data, not production experience. Scripts use lab-specific paths and settings and have not been independently rerun for this portfolio. A complete transaction log backup chain is required for reliable recovery. The evidence does not establish successful execution of every scheduled job or delivery of every alert. Legacy database mirroring and course-mandated shrink tasks are documented for educational purposes, not recommended as default production practices.

The original submission archive was reviewed; raw credential hashes, database backups, traces, unreviewed record exports and course instructions are excluded. Original screenshots and PDFs are included as selected evidence.

## Published evidence index

[View every published PDF and PNG, with file sizes and integrity hashes](docs/published-evidence-index.md). The index links directly to the retained evidence files.

## Languages, tools and evidence status

**Languages and file formats:** T-SQL (SQL Server), Mermaid, Markdown.

Three historical T-SQL scripts; 3 PDF reports and 5 PNG screenshots linked through the evidence index. Recovery and repair scripts require lab-specific safeguards; actual restore and alert delivery not verified.
