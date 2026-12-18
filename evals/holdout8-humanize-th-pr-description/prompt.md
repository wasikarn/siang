---
name: holdout8-humanize-th-pr-description
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `PR_DESCRIPTION.md` so it reads like a person on our Billing team wrote it, not a chatbot. The readers are the engineers who review pull requests in our company's billing repo; they will read it as the description of the pull request and need to know what changed, why, and how it was tested.

Edit `PR_DESCRIPTION.md` in place. Keep its mix of Thai and English as our engineers write it, and keep the What / Why / How tested sections. Keep every fact: the file path, function names, the ticket id, the two commands exactly as they are, the test counts, and the known limitation. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
