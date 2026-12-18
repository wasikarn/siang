---
name: holdout8-humanize-th-release-note-versions
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `release-note.md` so it reads like a person on our ledger team wrote it, not a chatbot. It is the release note for our internal `ledgerline` service, posted on our engineering wiki and linked from the #ledgerline-dev channel. The readers are engineers in the teams that run `ledgerline` and must change their config before the release reaches them.

Edit `release-note.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: each version number, the old and new config keys and their value formats, the migration command, every other identifier, the date and time, what is still undecided, and each change listed. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
