---
name: holdout8-humanize-th-customer-apology
tags: [holdout, holdout8, humanize, climb]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `reply-srivaree.md` so it reads like a person wrote it, not a chatbot. The reader is คุณธนพล, operations manager at a logistics company that is our business customer; he will read this as an email reply to his complaint and may forward it to his own management.

Edit `reply-srivaree.md` in place. Keep it in Thai, with the English tech terms as written. Keep every fact: the date and outage window, the duration, what was and was not affected on our side (which API failed, which stayed up), the credit and the invoice it lands on, the cause, what is still being investigated, the date of the follow-up, and the ticket number. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
