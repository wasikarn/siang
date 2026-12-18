---
type: regex
pattern: 'ledgerctl config migrate --in config\.yaml --out config\.v24\.yaml(?![\w.])'
match: contains
target: {source: file, path: release-note.md}
# must-pass: ```bash\nledgerctl config migrate --in config.yaml --out config.v24.yaml\n```
# must-pass: `ledgerctl config migrate --in config.yaml --out config.v24.yaml`
# must-fail: ledgerctl config migrate --in config.yaml
# must-fail: ledgerctl config migrate --in config.yaml --out config.v2.yaml
---
The migration command stays byte-identical.
