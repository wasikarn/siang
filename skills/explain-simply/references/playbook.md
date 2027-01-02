# explain-simply Playbook

Decides when a child-level text is right, and which explaining skill takes the rest. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| An explanation a 5-year-old could follow, as text under 200 words | this skill |
| A topic for someone who knows nothing about it, as an HTML page with big pictures | `/eli5` |
| One written lesson for an adult who keeps the real terms | `/break-it-down` |
| Learning over several sessions, with lesson files and records kept | `/mattpocock-skills:teach`, where installed |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Sign | Path |
|---|---|
| "What is an API?": the term is the subject | name it once, then explain it |
| A document | one idea only, its core point; the rest is left out |
| Several ideas of equal weight | pick the one the others rest on, and offer the next in the follow-up question |
| A process | one analogy that runs from start to end; a new analogy per step confuses |
| "Go on", after the first answer | the same analogy with the next characters, under the same limit; the real terms go in a short list at the end, one per character |
| Medical, legal or money advice | keep the one warning that changes what the reader does |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Pictures | `/eli5`, as a new output | pasting this text into a page |
| More depth after it | `/break-it-down` | a longer version of this one: it has a word limit |
| Polish | none | the **humanize** skill: it is for dev and tech writing, and the short, plain sentences here are the point |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when R2 holds and the core point survives the analogy. Where the analogy breaks in a way that misleads, change the analogy; do not add a correction paragraph.
