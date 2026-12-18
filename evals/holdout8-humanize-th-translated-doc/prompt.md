---
name: holdout8-humanize-th-translated-doc
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `retry-policy.md` so it reads like a person wrote it, not a chatbot. The readers are engineers on other product teams who are adding `relaykit` to their services and will read this page on our internal developer docs site. It was written in English first and translated, and it still reads that way.

Edit `retry-policy.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact, and keep the yaml block and the log line exactly as they are. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
