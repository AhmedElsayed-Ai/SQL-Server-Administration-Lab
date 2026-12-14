# Query Statistics History

Original SQL Server report generated December 13, 2026. Text extracted from the student's PDF export; layout, graphical charts and interactive elements are not reproduced. Simulated academic lab data.

```text
Query Statistics History
on DBSERVER at 12/13/2026 2:36:50 AM

This report provides an overview of query execution statistics for the SQL Server instance.




Navigate through the historical snapshots of data using the time line below.




                                               Selected time range: 12/12/2026 10:36:45 PM to 12/13/2026 2:36:45 AM




                                                                                  Rank Queries By:
                              CPU                         Duration                       Total I/O              Physical Reads             Logical Writes



Query #      Query                                                                Executions / min   CPU ms /    Total Duration   Physical Reads / Logical Writes
                                                                                                          sec             (sec)                sec          / sec

           1 SELECT CONVERT(INT, ROW_NUMBER() OVER (ORDER                                       5          16              301                   0             0
             ...
           2 SELECT @operator=operator FROM core.snapshots...                               1,504           3               80                   0             0
           3 SELECT [sql_handle], statement_start_offset,...                                    0           2               45                   0             0
           4 insert into #MSrepl_exec_script(scriptText) e...                                   0           1               17                   0             0
           5 )SELECT SCHEMA_NAME(sp.schema_id) AS [Schema]...                                   0           0               16                   0             0
           6 insert into #snapshot exec [distribution].dbo...                                   1           0                9                   0             0
           7 SELECT @plan_handle AS plan_handle, @stateme...                                    1           0                7                   0             0
           8 )SELECT SCHEMA_NAME(udf.schema_id) AS [Schema...                                   0           0                5                   0             0
           9 SELECT @publisher_database_id = publisher_dat...                                  11           0                3                   0             0
          10 IF IS_MEMBER('db_owner') = 1 AND sys.fn_repl...                                    6           0                3                   0             0


Data for this report has been collected by the Query Statistics collection set.
Collection set state: Running.
Last upload time: 12/13/2026 2:30:28 AM
```
