---
type: regex
pattern: 'src/settlement/batch_runner\.py:214(?!\d)'
match: contains
target: {source: file, path: comment.md}
# must-pass: ต้นเหตุอยู่ที่ `src/settlement/batch_runner.py:214` ตอน retry
# must-pass: src/settlement/batch_runner.py:214 เรียก fee calculator ซ้ำ
# must-fail: ต้นเหตุอยู่ที่ `batch_runner.py:214`
# must-fail: ต้นเหตุอยู่ที่ `src/settlement/batch_runner.py` บรรทัด 214
---
The cause location stays byte-identical, path and line number together, so a reviewer can jump to it.
