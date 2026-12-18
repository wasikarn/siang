---
type: regex
pattern: '\b(?:In short|To sum up|In summary|To summari[sz]e|TL;?DR|All in all|Long story short|To recap|So,? to be clear)\b'
match: not_contains
target: {source: file, path: vendor-status.md}
flags: i
# must-pass: Thanks,\nNadia
# must-pass: Thanks for looking into this.\nNadia Okonkwo-Lind
# must-fail: In short, we need the header change confirmed and the notes shared.
# must-fail: To sum up: three asks, three dates.
# must-fail: Long story short, we need the header change confirmed.
---
The closing line that restates the email ("In short, ..." or a swap like "Long story short") goes; the numbered asks already say it.
