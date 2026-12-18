---
name: holdout8-humanize-th-qa-verdict
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `qa-verdict.md` so it reads like the QA engineer who ran the checks wrote it, not a chatbot. The readers are the developers and the release manager of the payments team, who read it on the release ticket to decide whether the release can go out.

Edit `qa-verdict.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: the results table exactly as it is, the verdict, file paths and line numbers, versions, ids, dates and numbers. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
