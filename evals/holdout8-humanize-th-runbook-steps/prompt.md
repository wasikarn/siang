---
name: holdout8-humanize-th-runbook-steps
tags: [holdout, holdout8, humanize, climb]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `restore-ledger.md` so it reads like a person wrote it, not a chatbot. The readers are on-call engineers who may run this at 3 a.m. during an incident, reading it in our internal runbook wiki with a terminal open beside it.

Edit `restore-ledger.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep the 7 steps, their order, and every command and expected-output line byte-identical. Keep both warnings and every fact: host and service names, the snapshot ID, the sizes and the times. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
