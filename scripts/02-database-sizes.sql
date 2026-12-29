/* ============================================================
   MySQL Health Kit — 02: Database and table sizes
   Read-only. Uses information_schema (can be slow on servers
   with thousands of tables; prefer off-peak hours).
   ============================================================ */

/* Size per schema (data + indexes) */
SELECT
    table_schema AS database_name,
    COUNT(*) AS tables_count,
    ROUND(SUM(data_length) / 1024 / 1024, 2)   AS data_mb,
    ROUND(SUM(index_length) / 1024 / 1024, 2)  AS index_mb,
    ROUND(SUM(data_free) / 1024 / 1024, 2)     AS free_mb,
    ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS total_mb
FROM information_schema.TABLES
WHERE table_schema NOT IN ('information_schema', 'performance_schema', 'mysql', 'sys')
GROUP BY table_schema
ORDER BY total_mb DESC;

/* Top 30 largest tables in the current database */
SELECT
    table_schema AS database_name,
    table_name,
    engine,
    table_rows AS estimated_rows,
    ROUND(data_length / 1024 / 1024, 2)  AS data_mb,
    ROUND(index_length / 1024 / 1024, 2) AS index_mb,
    ROUND((data_length + index_length) / 1024 / 1024, 2) AS total_mb
FROM information_schema.TABLES
WHERE table_schema = DATABASE()
  AND table_type = 'BASE TABLE'
ORDER BY (data_length + index_length) DESC
LIMIT 30;
