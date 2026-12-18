---
type: regex
pattern: '```yaml(?:\n|\\n)retry:(?:\n|\\n)  max_attempts: 5(?:\n|\\n)  initial_backoff_ms: 200(?:\n|\\n)  backoff_multiplier: 2\.0(?:\n|\\n)  max_backoff_ms: 10000(?:\n|\\n)  jitter_ratio: 0\.25(?:\n|\\n)```'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: ```yaml\nretry:\n  max_attempts: 5\n  initial_backoff_ms: 200\n  backoff_multiplier: 2.0\n  max_backoff_ms: 10000\n  jitter_ratio: 0.25\n```
# must-pass: ค่า default:\n```yaml\nretry:\n  max_attempts: 5\n  initial_backoff_ms: 200\n  backoff_multiplier: 2.0\n  max_backoff_ms: 10000\n  jitter_ratio: 0.25\n```
# must-fail: ```yaml\nretry:\n  max_attempts: 3\n  initial_backoff_ms: 200\n  backoff_multiplier: 2.0\n  max_backoff_ms: 10000\n  jitter_ratio: 0.25\n```
# must-fail: ```yaml\nretry:\n  max_attempts: 5\n  initial_backoff_ms: 200\n  backoff_multiplier: 2\n  max_backoff_ms: 10000\n  jitter_ratio: 0.25\n```
---
The default config block stays byte-identical, fence, language tag, indentation and the `2.0` included. The pattern also accepts a literal \n so the one-line samples above can run.
