---
type: regex
pattern: '\bif (?:4\.3\.0|it|that|the new version|the sandbox)\b[^.\n]{0,30}\b(?:allows|supports|permits|possible|can)\b|\bif (?:that.s |this is |it.s )?possible\b|\bwhere (?:possible|supported)\b'
match: contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: turn 4.2.1-compatible signing back on, if 4.3.0 allows it
# must-pass: re-enable the old signing for TLM-30418, if that is possible on 4.3.0
# must-fail: turn 4.2.1-compatible signing back on for TLM-30418
# must-fail: please re-enable the old signing by 12 January
---
The second ask keeps its condition ("if 4.3.0 allows it"); without it the ask becomes a demand the vendor may not be able to meet.
