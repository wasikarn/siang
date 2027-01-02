# break-it-down Playbook

Decides when one written lesson is right, and how deep it goes. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| One written lesson for an adult who keeps the real terms | this skill |
| An explanation a 5-year-old could follow, as text under 200 words | `/explain-simply` |
| A topic for someone who knows nothing about it, as an HTML page with big pictures | `/eli5` |
| Learning over several sessions, with lesson files and records kept | `/mattpocock-skills:teach`, where installed |
| 5 questions to think about a topic or text alone | `/deep-questions` |
| A doc a reader uses to finish a task: README, how-to, reference, runbook, ADR, release note | the **technical-writing** skill |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Sign | Path |
|---|---|
| A topic, no source | start from what the user already said they know; state the level you assumed |
| A document or paper | teach its core point; the parts it rests on come first |
| Code | run or read it first, then teach the one idea that makes it work |
| The user names where they are stuck | that is the first stumbling block; basics they already have are left out |
| A wide field ("teach me databases") | one concept now, and offer the next in the follow-up question; many sessions go to `teach` |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Facts about a library or tool | its own docs or `--help`, read before writing | memory |
| Practice after the lesson | `/deep-questions` for thinking, or an exercise in the follow-up question | a longer self-check |
| Practice on a live system | one read-only command the user runs; explain the output they paste, line by line, and let them guess first | made-up output, unless it is labelled as an example |
| The lesson becomes a page that is kept | the **technical-writing** skill, starting from the lesson as material, then the fact check in its Runbook ("Check the facts with a fresh agent") | pasting the lesson: a simplification that helps in a lesson can be false on a reference page |
| Polish | the **humanize** skill, only when others will read it; the six labels stay, in the language of the lesson | skip it in chat |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when each concept uses only what came before it (R2) and the self-check can be answered from the lesson. Stop at one concept that stands; do not add a second lesson.
