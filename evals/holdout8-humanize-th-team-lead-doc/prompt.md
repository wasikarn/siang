---
name: holdout8-humanize-th-team-lead-doc
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `rollout-brief.md` so it reads like a person on our Ops Tooling team wrote it, not a chatbot. The readers are support team leads who have never used the new system; they will get it as a document linked from our team leads' channel and have to act on it before the rollout starts.

Edit `rollout-brief.md` in place. Keep it in Thai, with the English tech terms as our team uses them. Keep every fact: the dates, the roles table exactly as it is, the channel and contact, the numbers, what changes and what does not, and which items have not been tested yet. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
