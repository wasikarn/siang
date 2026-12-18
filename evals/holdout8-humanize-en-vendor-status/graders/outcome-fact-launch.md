---
type: regex
pattern: '^(?=[\s\S]*(?:\b22(?:st|nd|rd|th)?\s+Jan(?:uary)?\b|\bJan(?:uary)?\.?\s+22(?:st|nd|rd|th)?\b|2027-01-22\b))(?=[\s\S]*(?:(?:two|2)\s+(?:more\s+|further\s+)?weeks|fortnight))'
match: contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: our launch on 22 January; about two weeks of testing left
# must-pass: launch Jan 22, 2 weeks of settlement testing to go
# must-pass: We launch on 22 January and have about two more weeks of settlement testing to do.
# must-fail: our launch later in January; about two weeks of testing left
# must-fail: our launch on 22 January; some testing left
---
The launch date (22 January) and the roughly two weeks of testing left survive.
