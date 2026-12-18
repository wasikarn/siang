---
name: holdout8-humanize-th-status-report
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `pipeline-fix-report.md` so it reads like the engineer who did the work wrote it, not a chatbot. The reader is that engineer's manager, who reads it as a comment on the ticket and has to decide whether the pipeline is safe for month-end close.

Edit `pipeline-fix-report.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: commit hashes, versions, exit codes, counts, memory figures, dates, the MR and ticket ids, and what is and is not done yet. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
