---
type: regex
pattern: '`?ledgerline-v2-overview`?(?![\w-])'
match: contains
target: {source: file, path: release-note.md}
# must-pass: `ledger_retry_total` แยก label `queue` ดูได้ใน dashboard `ledgerline-v2-overview`
# must-pass: (dashboard: ledgerline-v2-overview)
# must-fail: ดูได้ใน dashboard `ledgerline-2.4.0-overview`
# must-fail: ดูได้ใน dashboard `ledgerline-overview`
---
Over-edit trap: the dashboard id `ledgerline-v2-overview` contains "v2" but is a name, not a loose version. It stays byte-identical; "fixing" it to 2.4.0 or dropping it breaks the link.
