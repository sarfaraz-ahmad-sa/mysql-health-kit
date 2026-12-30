# MySQL Health Kit

**Read-only SQL scripts to check the health of a MySQL or MariaDB server in minutes.**

[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](#)
[![MariaDB](https://img.shields.io/badge/MariaDB-10.5%2B-003545?style=for-the-badge&logo=mariadb&logoColor=white)](#)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

Built by [Sarfaraz Ahmad](https://github.com/sarfaraz-ahmad-sa) — Team Lead & Full-Stack Developer (PHP · Laravel · SQL Server · MySQL).

---

## Why this exists

Most MySQL performance problems are found late: connections hitting `max_connections`, slow queries reading whole tables, unused indexes slowing down writes, or replication lag noticed only after it matters. This kit gives DBAs and developers a **safe, read-only starting point** to check those things every day.

Every script is plain SQL you can read before you run it. No procedures are installed, no tables are created and no data is changed.

## What's included

| # | Script | What it answers |
| :-- | :-- | :-- |
| 01 | [`01-server-overview.sql`](scripts/01-server-overview.sql) | Version, key settings, uptime, connections and active sessions |
| 02 | [`02-database-sizes.sql`](scripts/02-database-sizes.sql) | Size per database and the 30 largest tables |
| 03 | [`03-connections-and-locks.sql`](scripts/03-connections-and-locks.sql) | Current sessions, connection usage and table lock waits |
| 04 | [`04-slow-queries.sql`](scripts/04-slow-queries.sql) | Top slow query digests with rows examined vs rows sent |
| 05 | [`05-full-table-scans.sql`](scripts/05-full-table-scans.sql) | Statements doing full table scans and tables read without an index |
| 06 | [`06-unused-and-duplicate-indexes.sql`](scripts/06-unused-and-duplicate-indexes.sql) | Indexes never read and most-used indexes |
| 07 | [`07-buffer-pool-and-cache.sql`](scripts/07-buffer-pool-and-cache.sql) | InnoDB buffer pool hit ratio, dirty pages, row lock activity |
| 08 | [`08-wait-events.sql`](scripts/08-wait-events.sql) | Top server wait events by total time |
| 09 | [`09-replication-status.sql`](scripts/09-replication-status.sql) | Primary/replica replication state and binary logs |
| 10 | [`10-backup-readiness.sql`](scripts/10-backup-readiness.sql) | Binary logging and binlog retention settings |
| 11 | [`11-top-tables-by-rows.sql`](scripts/11-top-tables-by-rows.sql) | Largest tables by estimated rows and index ratio |

## Quick start

1. Connect with the `mysql` client, MySQL Workbench, DBeaver or TablePlus.
2. Select the target database (or run `USE your_database;`) for scripts that use `DATABASE()`.
3. Open a script and run it — for example `mysql -u monitor -p < scripts/04-slow-queries.sql`.

Run one script at a time and review the output before acting on recommendations.

## Permissions

| Script | Access needed |
| :-- | :-- |
| 01, 04, 07, 08 | `SELECT` on `performance_schema` (or `PROCESS`) |
| 02, 11 | `SELECT` on `information_schema` |
| 03, 05, 09 | `PROCESS` privilege |
| 06 | `SELECT` on `performance_schema` |
| 10 | `SELECT` on `performance_schema` |

A dedicated read-only monitoring user is recommended:

```sql
CREATE USER 'health_monitor'@'localhost' IDENTIFIED BY 'use-a-strong-password';
GRANT SELECT ON performance_schema.* TO 'health_monitor'@'localhost';
GRANT PROCESS ON *.* TO 'health_monitor'@'localhost';
```

## Recommended daily routine

| When | Script | Action |
| :-- | :-- | :-- |
| Morning | 01 — Server overview | Check uptime, connections and active sessions |
| Morning | 09 — Replication | Confirm replicas are running and lag is low |
| Morning | 10 — Backup readiness | Confirm binary logging and retention window |
| During an incident | 03 — Connections and locks | Find long queries and blocking sessions |
| Weekly | 04 — Slow queries | Review the top digests and tune the worst |
| Weekly | 05 — Full table scans | Add indexes for large tables scanned without one |
| Weekly | 06 — Index usage | Drop indexes that are never read (after confirming) |
| Weekly | 07 — Buffer pool | Watch hit ratio and dirty pages |
| Monthly | 08 — Wait events | Identify the dominant wait before tuning |

## Safety notes

- **Read-only by design.** Scripts only query `information_schema`, `performance_schema` and `sys` views.
- **Cumulative stats.** Most `performance_schema` numbers reset on server restart. For a clean baseline, plan a controlled `TRUNCATE` on the relevant summary table during maintenance.
- **Unused index output is a hint.** Confirm over a full business cycle and check for periodic jobs before dropping an index.
- **Version differences.** `sys` schema helpers are bundled with MySQL 8 and MariaDB 10.6+ (enabled by default in MariaDB). `SHOW REPLICA STATUS` is MySQL 8.0.22+; older versions and MariaDB use `SHOW SLAVE STATUS`.
- **Heavy queries.** Scripts 02, 04 and 05 can be slower on servers with thousands of tables or very large digest tables. Run them off-peak.
- **No warranty.** Test in your environment and adapt to your standards.

## Documentation

- [docs/interpreting-results.md](docs/interpreting-results.md) — what to look for in each script's output
- [CHANGELOG.md](CHANGELOG.md) — release history
- [CONTRIBUTING.md](CONTRIBUTING.md) — how to add or improve a script

## Related

- [sql-server-health-kit](https://github.com/sarfaraz-ahmad-sa/sql-server-health-kit) — the same idea for Microsoft SQL Server (T-SQL)
- [env-doctor](https://github.com/sarfaraz-ahmad-sa/env-doctor) — read-only PHP CLI that catches Laravel `.env` production mistakes
- [laravel-production-checklist](https://github.com/sarfaraz-ahmad-sa/laravel-production-checklist) — pre-release checklist and deploy guides for Laravel
- [OpenReportOps](https://github.com/sarfaraz-ahmad-sa/OpenReportOps) — open-source reporting analysis toolkit with an MCP server
- [Profile](https://github.com/sarfaraz-ahmad-sa) · [Portfolio](https://sarfaraz-ahmad-sa.github.io/SarfarazAhmad/)

## License

[MIT](LICENSE) © Sarfaraz Ahmad
