# Contributing

Thanks for helping improve **MySQL Health Kit**.

## Guidelines

- Scripts must be **read-only** — no `INSERT`, `UPDATE`, `DELETE`, `DROP`, `ALTER`, `TRUNCATE` or `SET GLOBAL` outside comments.
- Target **MySQL 8.0+** and **MariaDB 10.5+** where possible. If a statement needs a newer version or the `sys` schema, say so in the header comment.
- One script per concern, numbered in sequence: `01-...`, `02-...`.
- Update the README table and `CHANGELOG.md` when you add or change a script.

## Pull requests

1. Fork the repository and create a branch.
2. Describe what changed, which MySQL/MariaDB version you tested on, and the expected output.
3. Open the pull request.

## Reporting issues

Include the version (`SELECT VERSION();`), which script failed, the error message and whether you ran it in `mysql` CLI or a GUI client. Never paste credentials, server IPs or production data.
