---
type: regex
pattern: '```bash\n?pnpm vitest run src/billing/proration\.test\.ts\n?pnpm tsx scripts/replay-invoices\.ts --month 2026-11 --robust-csv --dry-run\n?```'
match: contains
target: {source: file, path: PR_DESCRIPTION.md}
# must-pass: ```bashpnpm vitest run src/billing/proration.test.tspnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv --dry-run```
# must-pass: ผลตามนี้ ```bashpnpm vitest run src/billing/proration.test.tspnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv --dry-run```
# must-fail: ```bashpnpm vitest run src/billing/proration.test.tspnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv```
# must-fail: ```bashpnpm vitest run src/billing/proration.test.tspnpm tsx scripts/replay-invoices.ts --month 2026-11 --dry-run```
# must-fail: `pnpm vitest run src/billing/proration.test.ts` และ `pnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv --dry-run`
---
Both commands stay byte-identical in their fenced bash block, fence and tag included. The optional newlines only let the one-line samples run; in the file the block spans four lines.
