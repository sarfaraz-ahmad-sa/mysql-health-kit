/* ============================================================
   MySQL Health Kit — 05: Statements doing full table scans
   Read-only. Uses the sys schema (installed by default in
   MySQL 8 and MariaDB 10.6+; enabled by default on MariaDB).
   ============================================================ */

/* Statements with full table scans, ordered by rows examined */
SELECT
    schema_name AS database_name,
    LEFT(digest_text, 200) AS normalized_query,
    exec_count AS executions,
    ROUND(avg_timer_wait / 1000000000, 4) AS avg_ms,
    rows_examined_per_scan AS rows_per_scan,
    rows_sent_per_scan AS rows_sent_per_scan,
    no_index_used_count AS no_index_executions,
    ROUND(no_index_used_pct, 1) AS pct_no_index
FROM sys.statements_with_full_table_scans
ORDER BY rows_examined_per_scan DESC
LIMIT 25;

/* Tables with the most rows read without an index */
SELECT
    object_schema AS database_name,
    object_name AS table_name,
    count_read AS total_reads,
    count_fetch AS rows_fetched
FROM performance_schema.table_io_waits_summary_by_table
WHERE object_schema = DATABASE()
  AND count_read > 0
ORDER BY count_read DESC
LIMIT 25;
