/* ============================================================
   MySQL Health Kit — 08: Top wait events
   Read-only. Uses performance_schema wait summaries.
   High IO waits usually mean disk or buffer pool pressure;
   lock waits mean contention; CPU waits can mean oversubscription.
   ============================================================ */

SELECT
    EVENT_NAME AS wait_event,
    COUNT_STAR AS waits,
    ROUND(SUM_TIMER_WAIT / 1000000000000, 2) AS total_seconds,
    ROUND(AVG_TIMER_WAIT / 1000000000, 3)    AS avg_ms,
    ROUND(MAX_TIMER_WAIT / 1000000000, 2)    AS max_ms
FROM performance_schema.events_waits_summary_global_by_event_name
WHERE COUNT_STAR > 0
  AND EVENT_NAME NOT LIKE 'idle%'
  AND EVENT_NAME NOT LIKE 'wait/io/file/sql/FRM%'
ORDER BY SUM_TIMER_WAIT DESC
LIMIT 25;
