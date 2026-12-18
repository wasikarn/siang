---
type: regex
pattern: 'the (?:part|thing|bit) that (?:really )?matters|the (?:key|main|important|big) (?:point|thing|issue)(?: here)? is|what (?:really )?matters (?:most )?(?:here )?is'
match: not_contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: Our launch is on 22 January, and settlement testing depends on these webhooks.
# must-pass: Settlement testing for our 22 January launch depends on these webhooks.
# must-fail: The part that matters is our launch on 22 January.
# must-fail: The key point here is our launch on 22 January.
# must-fail: What really matters is the launch.
---
"The part that matters is" and its swaps ("the key point here is", "what matters is") go.
