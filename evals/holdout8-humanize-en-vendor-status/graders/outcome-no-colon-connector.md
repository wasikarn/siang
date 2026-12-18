---
type: regex
pattern: '(?:where things stand|is simple|the short version|the upshot|the catch|bottom line|here.s the (?:thing|situation|deal))\s*:'
match: not_contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: Every webhook your sandbox has sent since 16 December has failed verification.
# must-pass: Background: we run ploverine-sdk 4.2.1.\nWhat we need from you:
# must-fail: Here is where things stand: every webhook has failed.
# must-fail: The catch is simple: we cannot tell from the changelog.
# must-fail: Bottom line: every webhook has failed.
---
The colons used as mid-sentence connectors ("where things stand:", "the catch is simple:", or a swap like "Bottom line:") go. List-introducing colons are fine.
