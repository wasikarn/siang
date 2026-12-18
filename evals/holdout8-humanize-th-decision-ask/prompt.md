---
name: holdout8-humanize-th-decision-ask
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `storage-decision.md` so it reads like a person on our Platform team wrote it, not a chatbot. The reader is our engineering manager, who will get it as a message in our team's chat and has to pick one of the three options this week.

Edit `storage-decision.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: costs, durations, sizes, the cluster name, the deadline, which option can be undone, which statements are the writer's guesses and which number was measured, and the team's recommendation with its reason. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
