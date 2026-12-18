---
name: holdout8-humanize-th-clean-control
tags: [holdout, holdout8, humanize, climb]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `handoff.md` so it reads like a person on our team wrote it, not a chatbot. The reader is the teammate taking over this work during the writer's leave, who reads it as a direct message in our work chat.

Edit `handoff.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: dates, cluster, worker and ticket names, counts, the threshold, the command and the dashboard name. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
