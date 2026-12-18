---
name: holdout8-humanize-th-mixed-good-bad
tags: [holdout, holdout8, humanize, climb]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `why-sabai-queue.md` so it reads like a person on our platform team wrote it, not a chatbot. It is a section of the README for our internal job-queue library, `sabai-queue`. The readers are backend engineers in other teams who open the repo to decide whether to move their background jobs onto it.

Edit `why-sabai-queue.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: versions, benchmark numbers and how they were measured, the retry schedule, queue names, commands, limitations and the issue number. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
