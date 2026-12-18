---
type: regex
pattern: '^(?=[\s\S]*(?<![\d.])3\.6\s?Gi)(?=[\s\S]*(?<![\d.])4\s?Gi)(?=[\s\S]*(?<![\d.])6\s?Gi)(?=[\s\S]*(?<![\d.])1\.6\s?Gi)(?=[\s\S]*(?<![\d.])3\.7\s?Gi)(?=[\s\S]*50,?000)(?=[\s\S]*2\.3\s*เท่า)(?=[\s\S]*1\.8\s?GB)(?=[\s\S]*70\s?%)'
match: contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: peak 1.6Gi กับ 3.7Gi (2.3 เท่า) partition เกิน 1.8 GB ตายที่ 70% อ่านทีละ 50,000 แถว peak 3.6Gi จาก 4Gi ขยับเป็น 6Gi
# must-pass: memory 1.6 Gi vs 3.7 Gi ราว 2.3 เท่า, 1.8GB, 70%, 50000 แถว, 3.6Gi/4Gi -> 6Gi
# must-fail: peak 1.6Gi กับ 3.7Gi (2 เท่ากว่า) partition เกิน 1.8 GB ตายที่ 70% อ่านทีละ 50,000 แถว peak 3.6Gi จาก 4Gi ขยับเป็น 6Gi
# must-fail: peak 1.6Gi กับ 3.7Gi (2.3 เท่า) 1.8 GB 70% 50,000 แถว peak ราว 4Gi ขยับเป็น 6Gi
---
Memory and size figures survive: 1.6Gi vs 3.7Gi, 2.3x, 1.8 GB, 70%, 50,000 rows, 3.6Gi peak against the 4Gi limit, and the new 6Gi limit.
