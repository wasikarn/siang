# shorten-text Playbook

Decides when to cut in place, how far, and what may follow the cut. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| The same text at about half its length, with its order and voice kept | this skill |
| Content rewritten for a decision maker: the conclusion comes first and the order may change | `/executive-summary` |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| Dev or tech text that reads machine-written; its meaning stays | the **humanize** skill |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Sign | Path |
|---|---|
| Wordy prose | cut toward half |
| Text that is already lean | cut what does no work, stop early and report the real percentage |
| The user names a limit (a character cap, "one screen") | that limit replaces the 50% target; count in its unit (R2) |
| The source is a file | the result goes in the reply and the file stays as it is; the user asks to change or save it: write it there |
| The text asks for something ("tell me whether you can...") | the shorter line asks for the same thing; a question does not become an order |
| Steps, commands, legal or policy text | cut the prose around them; each step, condition and number stays |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Shorter and more natural | this skill, then the **humanize** skill | **humanize** first: it would polish sentences that are then cut |
| Shorter and in the user's voice | nothing extra: this skill keeps the source's voice | the **personal-voice** skill, unless someone else wrote the text |
| Shorter and warmer | this skill, then `/friendly-tone`, then count again | the warm words add length, so report the final count |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when both counts exist and each core-message item is still there. Stop before 50% when the next cut would remove one.
