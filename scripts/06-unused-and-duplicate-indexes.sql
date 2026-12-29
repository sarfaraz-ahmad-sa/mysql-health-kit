/* ============================================================
   MySQL Health Kit — 06: Unused indexes and index usage
   Read-only. "Unused" means zero index reads since the
   performance_schema table was last reset / server start.
   Always confirm usage over a full business cycle.
   ============================================================ */

/* Indexes never read (excludes PRIMARY) */
SELECT
    object_schema AS database_name,
    object_name AS table_name,
    index_name,
    count_star AS total_index_accesses,
    count_read AS index_reads
FROM performance_schema.table_io_waits_summary_by_index_usage
WHERE object_schema = DATABASE()
  AND index_name IS NOT NULL
  AND index_name <> 'PRIMARY'
  AND count_read = 0
ORDER BY object_name, index_name;

/* Most-used indexes in the current database */
SELECT
    object_schema AS database_name,
    object_name AS table_name,
    index_name,
    count_read AS index_reads,
    count_fetch AS rows_fetched
FROM performance_schema.table_io_waits_summary_by_index_usage
WHERE object_schema = DATABASE()
  AND index_name IS NOT NULL
ORDER BY count_read DESC
LIMIT 30;
