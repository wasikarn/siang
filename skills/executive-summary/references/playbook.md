# executive-summary Playbook

Decides when a bottom-line-up-front rewrite fits and what goes before and after it. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| Content rewritten for a decision maker: the conclusion comes first and the order may change | this skill |
| The same text at about half its length, with its order and voice kept | `/shorten-text` |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| A requested Thai recap (สรุป) of a meeting, document or work session, with decisions, next steps and open points | the **thai-summary** skill |
| Only the tasks (owner, deadline, status) and the decisions | `/action-items` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Sign | Path |
|---|---|
| A report or memo with one conclusion | short paragraphs, conclusion first |
| Options or parallel points | bullets, with the recommended option first |
| A spreadsheet | write what the numbers mean; keep blank fields as `../SKILL.md` says (R1) |
| A Word file under review | the rewrite from the document, then what its open comments leave unsettled in their own part (R1) |
| The source is a file | the result goes in the reply and the file stays as it is; the user asks to change or save it: write it there |
| No conclusion in the source | open on what is known and what is undecided; do not invent a recommendation, and say so in the note |
| Hedges that carry real doubt ("2 of 3 tests passed") | keep the fact, cut only the empty hedge |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Rewrite and shorten | this skill | `/shorten-text`: a second cut loses facts |
| The result goes to another reader under the user's name | the **humanize** skill, last, then count again (R2) | skip it for the user's own reading |
| It must sound like the user | the **personal-voice** skill before **humanize** | `/friendly-tone`: warmth and a direct tone pull apart |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when the first sentence carries the point and R2 gives both counts. When the source is a few sentences, the rewrite may not be shorter: use the "not shorter" line of `../SKILL.md` § 4 and stop.
