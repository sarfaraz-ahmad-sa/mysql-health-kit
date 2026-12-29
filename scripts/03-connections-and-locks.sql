/* ============================================================
   MySQL Health Kit — 03: Connections, locks and blocking
   Read-only. Requires PROCESS and access to performance_schema.
   ============================================================ */

/* Current sessions including sleeping ones, longest first */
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
ORDER BY TIME DESC
LIMIT 50;

/* Connection usage against max_connections */
SELECT
    @@max_connections AS max_connections,
    (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Threads_connected') AS connected,
    (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Threads_running')   AS running,
    (SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Max_used_connections') AS max_used;

/* Table lock waits — uses the sys schema (MySQL 8 / MariaDB 10.6+).
   If sys is unavailable, inspect information_schema.INNODB_TRX and
   performance_schema.data_lock_waits instead. */
SELECT
    waiting_pid AS waiting_connection_id,
    waiting_lock_type AS waiting_lock,
    waiting_lock_duration AS wait_duration,
    LEFT(waiting_query, 200) AS waiting_statement,
    blocking_pid AS blocking_connection_id,
    blocking_lock_type AS blocking_lock,
    LEFT(blocking_query, 200) AS blocking_statement,
    sql_kill_blocking_connection AS kill_statement
FROM sys.schema_table_lock_waits
ORDER BY waiting_lock_duration DESC
LIMIT 50;
