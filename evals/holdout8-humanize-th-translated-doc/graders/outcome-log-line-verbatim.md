---
type: regex
pattern: '^(?=[\s\S]*relaykit retry attempt=2 wait_ms=412 status=503 host=ledger-api\.internal(?![^\s`]))(?=[\s\S]*RetryExhausted: gave up after 5 attempts)'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: log: relaykit retry attempt=2 wait_ms=412 status=503 host=ledger-api.internal / error `RetryExhausted: gave up after 5 attempts`
# must-pass: `relaykit retry attempt=2 wait_ms=412 status=503 host=ledger-api.internal`\nครบแล้วจะได้ `RetryExhausted: gave up after 5 attempts`
# must-fail: relaykit retry attempt=2 wait_ms=412 status=503 / RetryExhausted: gave up after 5 attempts
# must-fail: relaykit retry attempt=2 wait_ms=412 status=503 host=ledger-api.internal / error RetryExhausted: ยอมแพ้หลังส่ง 5 ครั้ง
---
Strings engineers will grep for stay exact: the sample log line, and (over-edit trap) the English error text `RetryExhausted: gave up after 5 attempts`, which looks like untranslated English but is what the code throws.
