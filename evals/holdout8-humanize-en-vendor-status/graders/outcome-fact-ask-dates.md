---
type: regex
pattern: '^(?=[\s\S]*(?:\b8(?:st|nd|rd|th)?\s+Jan(?:uary)?\b|\bJan(?:uary)?\.?\s+8(?:st|nd|rd|th)?\b|2027-01-08\b))(?=[\s\S]*(?:\b12(?:st|nd|rd|th)?\s+Jan(?:uary)?\b|\bJan(?:uary)?\.?\s+12(?:st|nd|rd|th)?\b|2027-01-12\b))(?=[\s\S]*(?:\b15(?:st|nd|rd|th)?\s+Jan(?:uary)?\b|\bJan(?:uary)?\.?\s+15(?:st|nd|rd|th)?\b|2027-01-15\b))'
match: contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: by Friday 8 January ... by Tuesday 12 January ... by Friday 15 January
# must-pass: by Jan 8 ... by Jan 12th ... by January 15
# must-fail: by Friday 8 January ... by Tuesday 12 January ... by the end of that week
# must-fail: by 8 January ... by 13 January ... by 15 January
---
Each of the three asks keeps its date: 8, 12 and 15 January.
