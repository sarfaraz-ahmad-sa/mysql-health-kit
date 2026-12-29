# Interpreting the results

What to look for in each script's output. Always confirm findings in your own environment before changing production settings.

## 01 — Server overview

- **Uptime** — a recent restart explains unusual cache, memory or connection numbers.
- **Threads_running vs Threads_connected** — many connected but few running is normal (connection pool). High running threads means real concurrency.
- **Max_used_connections close to max_connections** — you are near the connection ceiling; check for connection leaks or raise the limit carefully.
- **Aborted_connects** climbing — network issues, wrong credentials or `max_allowed_packet` problems.
- **innodb_buffer_pool_size** — should hold the working set. 60–75% of RAM is a common starting point on a dedicated DB server.
- **innodb_flush_log_at_trx_commit** and **sync_binlog** — `1` is the durable choice for financial data; `2`/`0` trades durability for speed.

## 02 — Database sizes

- Data + index size growth over time helps plan disk and archival.
- A large `free_mb` after deleting data means InnoDB did not return space to the OS. `OPTIMIZE TABLE` can reclaim it but may lock or rebuild the table — schedule it.
- A high `index_mb` relative to `data_mb` can mean redundant indexes (see script 06).

## 03 — Connections and locks

- Sleeping connections with large `TIME` are normal for pools, but thousands of them waste memory.
- Long-running queries in `COMMAND = 'Query'` should be investigated; check `STATE` to see if they wait on locks or sending data.
- `sys.schema_table_lock_waits` shows metadata lock (MDL) blockers — often a long transaction or a DDL statement waiting on active queries. The `kill_statement` column is a suggestion: confirm the blocker before running it.

## 04 — Slow queries

- `events_statements_summary_by_digest` normalizes queries so literals become `?`. Compare `executions` and `avg_seconds`.
- High `rows_examined_per_row_sent` means the query reads many rows to return few — a classic missing-index symptom.
- `pct_no_index > 0` shows how often the digest ran without an index.
- Data is cumulative since server start or until the summary table is truncated.

## 05 — Full table scans

- `sys.statements_with_full_table_scans` ranks statements by rows examined per scan.
- Small reference tables (countries, settings) are fine to scan; large transactional tables are not.
- A query with `rows_examined_per_scan` close to table size needs an index or a rewritten predicate.

## 06 — Unused and duplicate indexes

- "Unused" means zero reads since `performance_schema` was reset or the server started. If the server restarted recently, usage data is incomplete.
- Before dropping an index, check for periodic reports, month-end jobs and ad-hoc queries that may not have run in the observation window.
- Every index adds write cost on INSERT/UPDATE/DELETE and uses buffer pool memory.

## 07 — Buffer pool and cache

- **buffer_pool_hit_ratio_pct** below ~99% on an OLTP workload usually means the buffer pool is too small or queries scan too much data.
- **buffer_pool_pages_free** near zero with rising `Innodb_buffer_pool_wait_free` indicates memory pressure.
- **buffer_pool_pages_dirty** very high can slow shutdown and checkpoints.
- **Innodb_row_lock_waits / time** rising shows row-level contention.
- Query cache is removed in MySQL 8.0 — do not try to tune it there; MariaDB keeps it but it is rarely a win on busy write workloads.

## 08 — Wait events

- IO waits (`wait/io/file/innodb/...`, `wait/io/table/...`) point to disk latency or buffer pool size.
- Lock waits (`wait/lock/...`) point to contention or long transactions.
- `wait/synch/...` waits can indicate CPU contention or internal mutexes.
- Always correlate the top wait with an actual slow query or user complaint before tuning.

## 09 — Replication status

- On a primary, `PROCESSLIST` shows `Binlog Dump` threads — one per connected replica.
- On a replica, `SHOW REPLICA STATUS` (MySQL 8.0.22+) shows `Replica_IO_Running` and `Replica_SQL_Running`; both should be `Yes` (or `Connecting` only briefly).
- `Seconds_Behind_Source` (or `Seconds_Behind_Master` on older builds) shows replication lag.
- `SHOW BINARY LOGS` on the primary confirms binlogs exist for point-in-time recovery.

## 10 — Backup readiness

- `log_bin = ON` enables point-in-time recovery together with a base backup (`mysqldump`, `mysqlbackup`, `mariabackup`, `xtrabackup`).
- `binlog_expire_logs_seconds` (or `expire_logs_days`) should be long enough for your restore window.
- `sync_binlog = 1` makes binlog writes durable on every commit.
- This script does not prove a backup restores. Test restores regularly.

## 11 — Largest tables by rows

- `table_rows` in InnoDB is an estimate and can be off by a lot until `ANALYZE TABLE` runs.
- A high `index_ratio_pct` (indexes much larger than data) suggests over-indexing or redundant indexes.
- Very large tables may need partitioning, archival or pagination in the application.
