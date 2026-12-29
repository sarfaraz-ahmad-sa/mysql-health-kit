/* ============================================================
   MySQL Health Kit — 09: Replication status (primary + replica)
   Read-only. On a primary, SHOW REPLICA STATUS returns an empty
   set; check SHOW BINARY LOGS / SHOW BINARY LOG STATUS instead.
   MySQL 8.0.22+ prefers SHOW REPLICA STATUS.
   MariaDB: use SHOW SLAVE STATUS.
   ============================================================ */

SELECT @@server_id AS server_id, @@read_only AS read_only, @@super_read_only AS super_read_only;

/* Primary side: connected replicas */
SELECT
    ID AS connection_id,
    USER AS replica_user,
    HOST AS replica_host,
    STATE AS state,
    TIME AS seconds
FROM information_schema.PROCESSLIST
WHERE COMMAND = 'Binlog Dump'
   OR COMMAND = 'Binlog Dump GTID';

/* Replica side (MySQL 8.0.22+). On older MySQL / MariaDB run SHOW SLAVE STATUS\G manually. */
SHOW REPLICA STATUS;

/* Binary log inventory (primary only) */
SHOW BINARY LOGS;
