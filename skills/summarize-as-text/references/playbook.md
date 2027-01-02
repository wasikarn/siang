# summarize-as-text Playbook

Decides when a short overview with takeaways fits, and what to do with a source that does not come through whole. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | this skill |
| A requested Thai recap (สรุป) of a meeting, document or work session, with decisions, next steps and open points | the **thai-summary** skill |
| Content rewritten for a decision maker: the conclusion comes first and the order may change | `/executive-summary` |
| The same text at about half its length, with its order and voice kept | `/shorten-text` |
| Only the tasks (owner, deadline, status) and the decisions | `/action-items` |
| What a product is made of, as an image | `/whats-in-this` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Source | Path |
|---|---|
| Article, page or report | overview plus takeaways |
| Long document | read all of it before picking; the takeaways come from the whole, not from the first pages |
| Several sources | one overview for the set, and name the source inside each takeaway |
| A Word file under review | the overview and takeaways from the document, then its comments in their own part (R1) |
| Code or a log | what it does or what happened, then the facts a reader acts on |
| Behind a login or cut off | summarise what you hold and say so in the note (R1) |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| The page needs a login the user has open in Orca | the Orca browser (R1) | the web fetch tool, which sees the login screen |
| The summary goes into a chat or a post | the **humanize** skill on the overview, after R2 | skip it for the user's own reading |
| To understand a hard idea in the source | `/break-it-down` or `/explain-simply` on that idea | a longer summary |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when R2 holds and each takeaway stands without the source. Fewer than 5 takeaways is fine: a thin source does not get filler.
