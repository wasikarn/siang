---
type: regex
pattern: '(?:\bno\b[^.,;\n]{1,30}[.,;]\s*){2}\bno\b'
match: not_contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: Without these webhooks we cannot run settlement tests, and the launch slips.
# must-pass: No webhooks means no settlement tests. We have no live traffic yet, so we have only seen this in the sandbox.
# must-fail: No webhooks. No settlement tests. No launch.
# must-fail: No webhooks, no settlement tests, no launch.
# must-fail: No signing; no tests; no go-live.
---
The three-fragment punchline goes, whatever punctuation joins the fragments.
