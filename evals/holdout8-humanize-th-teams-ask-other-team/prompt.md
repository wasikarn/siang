---
name: holdout8-humanize-th-teams-ask-other-team
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `infra-request.md` so it reads like a person on our Store Apps team wrote it, not a chatbot. The readers are the Platform Infra team, who have never heard of our project; it will be posted in their team chat channel, and they need to understand what we ask and answer the questions.

Edit `infra-request.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: the sender, the sizes, host, port, numbers, times, the date and what it is, and all 6 questions. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
