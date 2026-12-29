/* ============================================================
   MySQL Health Kit — 07: InnoDB buffer pool and cache health
   Read-only. Values are cumulative since server start.
   ============================================================ */

SELECT
    'buffer_pool_hit_ratio_pct' AS metric,
    CASE
        WHEN (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_read_requests') = 0 THEN NULL
        ELSE ROUND(
            (1 - (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_reads')
                / (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_read_requests')) * 100,
        2)
    END AS value
UNION ALL
SELECT 'buffer_pool_pages_total', (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_pages_total')
UNION ALL
SELECT 'buffer_pool_pages_free', (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_pages_free')
UNION ALL
SELECT 'buffer_pool_pages_dirty', (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_pages_dirty')
UNION ALL
SELECT 'buffer_pool_wait_free', (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_wait_free');

/* InnoDB row operations and lock activity since server start */
SELECT
    VARIABLE_NAME AS status_name,
    VARIABLE_VALUE AS value
FROM performance_schema.global_status
WHERE VARIABLE_NAME IN (
    'Innodb_rows_read',
    'Innodb_rows_inserted',
    'Innodb_rows_updated',
    'Innodb_rows_deleted',
    'Innodb_row_lock_waits',
    'Innodb_row_lock_time',
    'Innodb_row_lock_time_avg',
    'Innodb_row_lock_time_max',
    'Innodb_deadlocks',
    'Innodb_buffer_pool_wait_free'
)
ORDER BY VARIABLE_NAME;
