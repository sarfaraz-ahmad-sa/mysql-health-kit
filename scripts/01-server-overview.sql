/* ============================================================
   MySQL Health Kit — 01: Server overview
   Read-only. Works on MySQL 8.0+ and MariaDB 10.5+.
   ============================================================ */

SELECT
    @@version          AS version,
    @@version_comment  AS edition,
    @@hostname         AS hostname,
    @@port             AS port;

SELECT
    VARIABLE_NAME   AS variable_name,
    VARIABLE_VALUE  AS value
FROM performance_schema.global_variables
WHERE VARIABLE_NAME IN (
    'max_connections',
    'innodb_buffer_pool_size',
    'innodb_log_file_size',
    'innodb_redo_log_capacity',
    'innodb_file_per_table',
    'innodb_flush_log_at_trx_commit',
    'sync_binlog',
    'sql_mode',
    'lower_case_table_names',
    'character_set_server',
    'collation_server',
    'tmp_table_size',
    'max_allowed_packet',
    'wait_timeout',
    'long_query_time',
    'slow_query_log'
)
ORDER BY VARIABLE_NAME;

SELECT
    VARIABLE_NAME   AS status_name,
    VARIABLE_VALUE  AS value
FROM performance_schema.global_status
WHERE VARIABLE_NAME IN (
    'Uptime',
    'Threads_connected',
    'Threads_running',
    'Max_used_connections',
    'Questions',
    'Queries',
    'Slow_queries',
    'Aborted_connects',
    'Aborted_clients',
    'Innodb_buffer_pool_read_requests',
    'Innodb_buffer_pool_reads',
    'Innodb_row_lock_waits',
    'Innodb_deadlocks'
)
ORDER BY VARIABLE_NAME;

/* Active sessions right now */
SELECT
    ID              AS connection_id,
    USER            AS user_name,
    HOST            AS client_host,
    DB              AS database_name,
    COMMAND         AS command,
    TIME            AS seconds_in_state,
    STATE           AS state,
    LEFT(INFO, 200) AS current_query
FROM information_schema.PROCESSLIST
WHERE COMMAND <> 'Sleep'
ORDER BY TIME DESC;
