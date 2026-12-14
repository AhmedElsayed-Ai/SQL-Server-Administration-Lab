# SQL Server 2025 Administration & Monitoring Lab

**Ahmed Elsayed | Academic IT Portfolio | December 2026**

## Overview

A hands-on database infrastructure project completed in a virtual lab for the Managing Infrastructure Services course at triOS College. The project focuses on SQL Server administration, application infrastructure, database recovery and performance monitoring rather than application development.

## Lab environment

- Windows Server 2025 virtual machine
- Microsoft SQL Server 2025 Database Engine
- SQL Server Management Studio (SSMS)
- T-SQL, SQL Server Agent and Windows administration tools

## Project scope

The academic lab covers the following administration workflows. The original 25-file submission archive was reviewed, and the evidence inventory distinguishes verified configuration from unverified execution results.

| Area | Topics |
| --- | --- |
| Installation and connectivity | SQL Server instances, authentication, TCP/IP, service configuration |
| Database administration | Database files, schemas, tables, logins and permissions |
| Availability and maintenance | Full and transaction log backups, restore testing, maintenance plans, integrity checks |
| Monitoring | Performance Data Warehouse, server activity, disk usage and query statistics |
| Replication and diagnostics | Snapshot and merge replication, database mirroring, log shipping, SQL Server Profiler, Database Engine Tuning Advisor and alerts |

## Selected findings

- Configured two SQL Server instances with running Database Engine and SQL Server Agent services.
- Separated database data and transaction log storage; configured a clustered primary key and two nonclustered indexes.
- Configured granular table permissions and a database-level DDL trigger in the lab.
- Exported snapshot replication status and verified synchronized principal/mirror states from both instance reports.
- Configured SQL Agent monitoring alerts and collected a Windows Performance Monitor baseline.

- Configured scheduled full backups, index maintenance and database integrity checks.
- Observed a merge replication upload of one sample insert with zero conflicts; completed a Database Engine Tuning Advisor analysis with no estimated performance gain.

See [reviewed screenshot findings](docs/screenshot-findings.md) for details and limitations.

## Available project evidence

- An original T-SQL recovery test script that selects the latest full backup, creates a transaction log backup and restores to a separate test database. It includes database integrity and record-count checks.
- Three SQL Server monitoring reports generated December 13, 2026, available as text extracts from the original PDF exports:
  - [Disk Usage Summary](reports/disk-usage-summary.md)
  - [Query Statistics History](reports/query-statistics-history.md)
  - [Server Activity History](reports/server-activity-history.md)

The text extracts preserve available report values but do not reproduce the original PDF graphs or layout.

See [evidence overview](docs/evidence-overview.md), [database recovery script](scripts/database-restore-test.sql), [DDL trigger](scripts/prevent-table-drop.sql) and [integrity check](scripts/database-integrity-check.sql).

## Relevance to IT and application support

The lab develops practical understanding of database-dependent enterprise applications, including service availability, connectivity, authentication, recovery workflows, monitoring and technical troubleshooting.

## Notes

This is an academic lab with simulated training data, not a production deployment. The recovery script is specific to the original lab configuration; it is not a universal recovery procedure or proof of zero data loss. Additional screenshots and outputs will be included only after review for accuracy, privacy and permission to publish. No credentials or course assignment documents are included.
