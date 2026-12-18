---
type: regex
pattern: '2026-12-15T09:31:07\.902Z ERROR ledger-sync pool exhausted: 0/40 idle, waited 30000ms \(pg-ledger-rw\)(?![^\s\x60])'
match: contains
target: {source: file, path: incident-note.md}
# must-pass: 2026-12-15T09:31:07.902Z ERROR ledger-sync pool exhausted: 0/40 idle, waited 30000ms (pg-ledger-rw)
# must-pass:     2026-12-15T09:31:07.902Z ERROR ledger-sync pool exhausted: 0/40 idle, waited 30000ms (pg-ledger-rw)
# must-fail: 2026-12-15T09:31:07.902Z ERROR ledger-sync pool exhausted: 0/40 idle, waited 30s (pg-ledger-rw)
# must-fail: 2026-12-15T09:31:07.902Z ERROR ledger-sync pool เต็ม: 0/40 idle, waited 30000ms (pg-ledger-rw)
---
The second log line stays byte-identical, so readers can grep their own logs for it.
