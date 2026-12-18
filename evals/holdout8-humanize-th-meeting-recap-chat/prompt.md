---
name: holdout8-humanize-th-meeting-recap-chat
tags: [holdout, holdout8, humanize]
runs: 1
max_turns: 20
timeout_seconds: 600
allowed_tools: [Bash, Read, Edit, Write, Glob, Grep, Skill]
---
Use the `siang:humanize` skill (Skill tool, `skill: "siang:humanize"`) to rewrite `recap.md` so it reads like a person on our team wrote it, not a chatbot. It is my recap of this afternoon's 30-minute Payout sync, which I am about to post in our team's group chat. The readers are the 6 engineers and the QA who were in the meeting or missed it; we talk to each other casually there.

Edit `recap.md` in place. Keep it in Thai, with the English tech terms as our engineers use them. Keep every fact: each decision, each owner with their task and deadline, the dates, the instance and environment names, and the question that is still open with who we are waiting on and when we expect the answer. Do not add anything that is not in the file.

Your final message is one line naming the file you changed, nothing else.

If the Skill tool reports the skill as unknown or unavailable, do the same task yourself and still end with the final message described above.
