# deep-questions Playbook

Decides when 5 written questions are right, and what they are aimed at. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| 5 questions to think about a topic or text alone | this skill |
| Live questioning of the user's own plan or decision | `mattpocock-skills:grilling`, where installed |
| One written lesson for an adult who keeps the real terms | `/break-it-down` |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| The skeleton of an essay: thesis, sections, points | `/create-outline` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Input | Aim the questions at |
|---|---|
| An article or paper | its claims, quoted by name |
| A bare topic | the common belief about it; say which belief you took |
| The user's own draft | what the draft takes for granted; a request to fix the draft is another job |
| The user's plan, with a decision to make | `mattpocock-skills:grilling` fits better: it waits for answers and recommends one |
| A source the user has not read | offer `/summarize-as-text` first |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Talk one question through | go on in the chat, one question at a time | running the skill again |
| Turn the answers into an essay | `/create-outline` on the answers | |
| Polish | none | the **humanize** skill: 5 single sentences |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when R2 passes. The questions are the output: do not answer them unless the user asks.
