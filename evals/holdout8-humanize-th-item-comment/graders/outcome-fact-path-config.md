---
type: regex
pattern: 'config/settlement\.yaml:12(?!\d)'
match: contains
target: {source: file, path: comment.md}
# must-pass: `SETTLE_TIMEOUT` ใน `config/settlement.yaml:12` เป็น 45 วินาที
# must-pass: ดูที่ config/settlement.yaml:12
# must-fail: `SETTLE_TIMEOUT` ใน `config/settlement.yaml` เป็น 45 วินาที
# must-fail: ดูที่ config/settlement.yml:12
---
The config path with its line number stays byte-identical.
