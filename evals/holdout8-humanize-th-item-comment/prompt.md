---
name: holdout8-humanize-th-item-comment
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `comment.md` so it reads like a person on our payments team wrote it, not a chatbot. It is a comment I am about to post on work item SETL-212 in our tracker. The readers are the reviewer and the QA engineer on that item, who read it to decide whether the fix is ready to take to staging.

Edit `comment.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: file paths with their line numbers, commit hashes, the command and its exit code, the config key and its values, what was and was not tested, and what I said in my earlier comment. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
