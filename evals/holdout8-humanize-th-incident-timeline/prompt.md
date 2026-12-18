---
name: holdout8-humanize-th-incident-timeline
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `incident-note.md` so it reads like a person on our Payments team wrote it, not a chatbot. The readers are engineers on other product teams, who will see it posted in our company's incidents channel and need to know what happened, when and why.

Edit `incident-note.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: every time in the timeline, versions, counts, ticket and incident ids, the channel name, the two log lines exactly as they are, and the root cause. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
