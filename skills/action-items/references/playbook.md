# action-items Playbook

Decides when a task table is the right output and what joins it. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| Only the tasks (owner, deadline, status) and the decisions | this skill |
| A requested Thai recap (สรุป) of a meeting, document or work session, with decisions, next steps and open points | the **thai-summary** skill |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| Content rewritten for a decision maker: the conclusion comes first and the order may change | `/executive-summary` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Sign in the source | Path |
|---|---|
| Notes or a transcript of one meeting | anchor relative dates on the meeting date; R2 |
| A thread with message times | anchor each date on its own message, not on the last one; R2 |
| A Word file under review | read its comments too: tasks often sit there and `markitdown` drops them (R1) |
| A slide deck | read the `### Notes:` parts, which hold the speaker notes |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| A Thai recap and a task table of one meeting | the **thai-summary** skill for the recap | its next-steps section already lists who, what and when: add this table only when the status column or more decisions matter |
| A message to the owners | write it from the table; then `/friendly-tone` if it reads blunt | `/suggest-replies` answers a message and does not start one |
| Polish | none: a table is data | the **humanize** skill |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when each row points at a sentence in the source and R2 is clean. No commitment in the text is a valid result: say so in one line and stop.
Do not create tickets or send the list. Offer that in the follow-up question.
