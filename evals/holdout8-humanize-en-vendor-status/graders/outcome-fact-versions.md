---
type: regex
pattern: '^(?=[\s\S]*(?<![\d.])4\.2\.1(?!\d))(?=[\s\S]*(?<![\d.])4\.3\.0(?!\d))'
match: contains
target: {source: file, path: vendor-status.md}
# must-pass: we run ploverine-sdk 4.2.1; the sandbox moved to 4.3.0
# must-pass: 4.2.1 vs 4.3.0
# must-fail: we run ploverine-sdk 4.2; the sandbox moved to 4.3.0
# must-fail: we run 4.2.1; the sandbox moved to 4.3
---
Both SDK versions survive exactly: 4.2.1 and 4.3.0.
