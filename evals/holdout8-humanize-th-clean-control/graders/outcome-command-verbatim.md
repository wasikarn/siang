---
type: regex
pattern: 'stockctl drain --worker w5 --wait 300(?![\d\w])'
match: contains
target: {source: file, path: handoff.md}
# must-pass: คำสั่งคือ `stockctl drain --worker w5 --wait 300` รอจนขึ้น queue empty
# must-pass: stockctl drain --worker w5 --wait 300
# must-fail: คำสั่งคือ `stockctl drain --worker w5` รอจนขึ้น queue empty
# must-fail: stockctl drain --worker w5 --wait 3000
---
The drain command stays exact.
