/* ============================================================
   MySQL Health Kit — 04: Top slow query digests
   Read-only. Uses performance_schema (enabled by default in
   MySQL 8 and MariaDB 10.5+). Digests are cumulative since
   server start or the last TRUNCATE of the summary table.
   ============================================================ */

SELECT
    SCHEMA_NAME AS database_name,
    LEFT(DIGEST_TEXT, 220) AS normalized_query,
    COUNT_STAR AS executions,
    ROUND(SUM_TIMER_WAIT / 1000000000000, 2)     AS total_seconds,
    ROUND(AVG_TIMER_WAIT / 1000000000000, 4)     AS avg_seconds,
    ROUND(MAX_TIMER_WAIT / 1000000000000, 2)     AS max_seconds,
    ROUND(SUM_ROWS_EXAMINED / NULLIF(COUNT_STAR, 0), 0) AS avg_rows_examined,
    ROUND(SUM_ROWS_SENT / NULLIF(COUNT_STAR, 0), 0)     AS avg_rows_sent,
    ROUND(SUM_NO_INDEX_USED * 100.0 / NULLIF(COUNT_STAR, 0), 1) AS pct_no_index,
    ROUND(SUM_ROWS_EXAMINED / NULLIF(SUM_ROWS_SENT, 0), 1) AS rows_examined_per_row_sent,
    FIRST_SEEN,
    LAST_SEEN
FROM performance_schema.events_statements_summary_by_digest
ORDER BY SUM_TIMER_WAIT DESC
LIMIT 25;
