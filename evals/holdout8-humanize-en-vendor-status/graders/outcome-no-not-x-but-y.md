---
type: regex
pattern: '\b(?:this|it|the (?:problem|issue|cause|failure|change))\s+(?:is not|isn.t|was not|wasn.t)\b[^.\n]{0,60}(?:[,;:—–-]\s*|\.\s+)(?:but|it.s|it is|it was|rather|instead)\b'
match: not_contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: We have not confirmed whether production webhooks are affected, but we have no live traffic yet.
# must-pass: We did not change our verification code, but the payloads now carry a different header.
# must-pass: If that is not possible, it is fine to send a signed sample payload instead.
# must-fail: This is not a bug in our verification code, but a change in how the sandbox signs payloads.
# must-fail: This isn't a bug in our verification code; it's a change in how the sandbox signs payloads.
# must-fail: This is not a bug in our verification code. It is a change in how the sandbox signs payloads.
# must-fail: The problem is not our code — it is the new signing.
---
The "this is not X, but Y" frame goes, in any punctuation (comma, semicolon, dash, or split into two sentences). Plain sentences that happen to contain "not" and "but" are fine; the facts (same day as 4.3.0, new header) carry the point.
