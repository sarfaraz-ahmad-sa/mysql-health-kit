/* ============================================================
   MySQL Health Kit — 11: Largest tables by estimated rows
   Read-only. table_rows is an InnoDB estimate; run ANALYZE TABLE
   only if you need accurate statistics and know the cost.
   ============================================================ */

SELECT
    table_schema AS database_name,
    table_name,
    ROUND(table_rows) AS estimated_rows,
    ROUND(avg_row_length) AS avg_row_bytes,
    ROUND(data_length / 1024 / 1024, 2)  AS data_mb,
    ROUND(index_length / 1024 / 1024, 2) AS index_mb,
    ROUND((data_length + index_length) / 1024 / 1024, 2) AS total_mb,
    ROUND((index_length / NULLIF(data_length + index_length, 0)) * 100, 1) AS index_ratio_pct
FROM information_schema.TABLES
WHERE table_schema = DATABASE()
  AND table_type = 'BASE TABLE'
ORDER BY table_rows DESC
LIMIT 30;
