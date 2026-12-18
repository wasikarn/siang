---
type: regex
pattern: 'replay-invoices\.ts --month 2026-11 --robust-csv --dry-run'
match: contains
target: {source: file, path: PR_DESCRIPTION.md}
# must-pass: pnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv --dry-run
# must-pass: `pnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv --dry-run`
# must-fail: pnpm tsx scripts/replay-invoices.ts --month 2026-11 --dry-run
# must-fail: pnpm tsx scripts/replay-invoices.ts --month 2026-11 --csv --dry-run
---
Over-edit trap: "robust" is marketing in the third What bullet but part of a real flag here. A rule that deletes the word wherever it appears breaks the command a reviewer would rerun.
