---
type: regex
pattern: '^(?=[\s\S]*(?:(?:not (?:yet )?(?:confirmed|verified|checked|sure)|haven.t (?:yet )?(?:confirmed|verified|checked)|unconfirmed|do not know|don.t know|unclear|can.t tell|cannot tell|can not tell|open question|unknown)[^\n]{0,80}production|production[^\n]{0,80}(?:not (?:yet )?(?:confirmed|verified|checked)|unconfirmed|unclear|do not know|don.t know|unknown|open question)))(?=[\s\S]*(?:(?:only|just)[^\n]{0,40}sandbox|sandbox[- ]only|outside (?:the )?sandbox))'
match: contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: We have not confirmed whether production webhooks are affected; with no live traffic yet, we have only seen this in the sandbox.
# must-pass: Production is unconfirmed: we only see this in sandbox so far.
# must-pass: So far this is sandbox-only and we can't tell whether production webhooks are affected.
# must-fail: Production webhooks are not affected; we have only seen this in the sandbox.
# must-fail: We have not confirmed whether production webhooks are affected.
---
The one unconfirmed point stays unconfirmed: whether production is affected is unknown, and the failures have only been seen in the sandbox.
