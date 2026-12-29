# Changelog

All notable changes to MySQL Health Kit are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.0.0] - 2026-12-29

### Added

- Initial public release with 11 read-only SQL health check scripts:
  server overview, database sizes, connections and locks, slow query digests,
  full table scans, unused indexes, InnoDB buffer pool, wait events,
  replication status, backup readiness and largest tables.
- Results interpretation guide (`docs/interpreting-results.md`).
- README with permissions, daily routine and safety notes.
- MIT license and contributing guide.
