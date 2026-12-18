---
type: regex
pattern: '2026-12-15T09:12:44\.318Z WARN ledger-sync consumer lag=48211 partition=7 topic=payment\.events\.v2(?![^\s\x60])'
match: contains
target: {source: file, path: incident-note.md}
# must-pass: 2026-12-15T09:12:44.318Z WARN ledger-sync consumer lag=48211 partition=7 topic=payment.events.v2
# must-pass: `2026-12-15T09:12:44.318Z WARN ledger-sync consumer lag=48211 partition=7 topic=payment.events.v2`
# must-fail: 2026-12-15T09:12:44.318Z WARN ledger-sync consumer lag=48,211 partition=7 topic=payment.events.v2
# must-fail: 2026-12-15T09:12:44.318Z WARN ledger-sync consumer lag=48211 partition=7 topic=payment.events.v2.
---
The first log line stays byte-identical: no thousands separator, no trailing punctuation, no translation.
