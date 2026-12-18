---
type: regex
pattern: '^(?=[\s\S]*ledger-nightly)(?=[\s\S]*DATA-4417)(?=[\s\S]*load_gl_entries)(?=[\s\S]*test_batch_memory_ceiling)(?=[\s\S]*test_empty_partition)'
match: contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: pipeline ledger-nightly (DATA-4417) task load_gl_entries เพิ่ม test_batch_memory_ceiling กับ test_empty_partition
# must-pass: `ledger-nightly` DATA-4417 `load_gl_entries` `test_batch_memory_ceiling` `test_empty_partition`
# must-fail: pipeline ledger-nightly (DATA-4417) task load_gl_entries เพิ่ม test 2 ตัว
# must-fail: pipeline ledger (DATA-4417) task load_gl_entries test_batch_memory_ceiling test_empty_partition
---
Identifiers stay exact: the pipeline, the ticket, the failing task and the two test names.
