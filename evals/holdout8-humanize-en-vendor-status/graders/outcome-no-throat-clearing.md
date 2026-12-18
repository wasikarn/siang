---
type: regex
pattern: '\b(?:to be honest|honestly|to be frank|frankly|truth be told|just wanted to|quickly reach(?:ing)? out)\b|\b(?:sorry|apolog)[\s\S]*\b(?:sorry|apolog)|\b(?:super|so|hugely|incredibly) grateful\b'
match: not_contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: We expected this to clear up on its own, which is why you are only hearing from us now.
# must-pass: Sorry for only writing now; we waited a day or two in case it cleared up.\nThanks,\nNadia
# must-fail: We just wanted to quickly reach out about the failing webhooks.
# must-fail: Apologies for the slow follow-up. ... Sorry again for the trouble.
# must-fail: To be honest, we expected this to clear up on its own.
# must-fail: Thanks, we'd be super grateful for anything you can share.
---
The throat-clearing goes: the "just wanted to quickly reach out" hedge stack, a second apology that repeats the first, and "super grateful". One plain apology for the late email may stay.
