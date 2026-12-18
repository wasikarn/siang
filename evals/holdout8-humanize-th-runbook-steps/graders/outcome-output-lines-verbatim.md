---
type: regex
pattern: '^(?=[\s\S]*deployment\.apps/ledger-api scaled)(?=[\s\S]*7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main)(?=[\s\S]*Summary: Restored 4127 files/dirs \(38\.2 GiB\) in 3:58)(?=[\s\S]*2026-12-17 01:59:47\+07)'
match: contains
target: {source: file, path: restore-ledger.md}
# must-pass: `deployment.apps/ledger-api scaled` / 7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main / `Summary: Restored 4127 files/dirs (38.2 GiB) in 3:58` / `2026-12-17 01:59:47+07`
# must-pass: deployment.apps/ledger-api scaled\n7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main\nSummary: Restored 4127 files/dirs (38.2 GiB) in 3:58\n2026-12-17 01:59:47+07
# must-fail: deployment.apps/ledger-api scaled / 7c41e9d0 2026-12-17 02:00:11 ledger-db-01 /var/lib/postgresql/16/main / Summary: Restored 4127 files/dirs (38.2 GiB) in 3:58 / 2026-12-17 01:59:47+07
# must-fail: deployment.apps/ledger-api scaled / 7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main / Restored 4127 files (38.2 GiB) / 2026-12-17 01:59:47+07
---
The expected-output lines stay byte-identical, the double spaces in the snapshot line included.
