---
name: holdout8-humanize-en-vendor-status
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `vendor-status.md` so it reads like a person wrote it, not a chatbot. The readers are the integrations engineers at our payments vendor, Ploverine, who do not know our system and will read this as an email from a customer they have never met.

Edit `vendor-status.md` in place. Keep it in English. Keep every fact: the SDK versions, the merchant id, the header names, the error code, the failure count and start date, the three asks with their dates, the launch date, and the one thing we have not confirmed. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
