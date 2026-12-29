/* ============================================================
   MySQL Health Kit — 10: Backup and binary log readiness
   Read-only. Checks whether binary logging and a sensible
   binlog retention exist. This does NOT prove a restore works.
   ============================================================ */

SELECT
    VARIABLE_NAME   AS variable_name,
    VARIABLE_VALUE  AS value
FROM performance_schema.global_variables
WHERE VARIABLE_NAME IN (
    'log_bin',
    'log_bin_basename',
    'expire_logs_days',
    'binlog_expire_logs_seconds',
    'binlog_format',
    'binlog_row_image',
    'sync_binlog',
    'log_replica_updates',
    'replicate_wild_do_table',
    'gtid_mode',
    'enforce_gtid_consistency'
)
ORDER BY VARIABLE_NAME;

/* Last backup time recorded by common tools (if they exist) */
SELECT
    table_schema AS backup_schema,
    table_name AS backup_table,
    table_rows AS approximated_rows,
    update_time AS last_updated
FROM information_schema.TABLES
WHERE table_name LIKE '%backup%'
  AND table_schema NOT IN ('performance_schema', 'sys')
ORDER BY update_time DESC
LIMIT 10;
