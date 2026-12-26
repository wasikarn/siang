# thai-summary Playbook

Decides when the fixed five-section Thai shape fits, and what it replaces. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| A requested Thai recap (สรุป) of a meeting, document or work session, with decisions, next steps and open points | this skill |
| Only the tasks (owner, deadline, status) and the decisions | `/action-items` |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| Content rewritten for a decision maker: the conclusion comes first and the order may change | `/executive-summary` |
| The same text at about half its length, with its order and voice kept | `/shorten-text` |
| One sentence, a set length or another format | answer in exactly that; no checker |

This is the only summary skill an agent may start by itself. An English summary with no skill typed gets a plain answer, not this shape.

## 2. Choose the approach

| Source | Path |
|---|---|
| Meeting notes or a transcript | decisions name who decided; actions name who, what and when |
| A document | decisions and actions are often `ไม่มี`: leave them so, and use the key points |
| The work session itself | the conclusion is the state now; unverified work goes under `ที่ยังค้าง` |
| A file the user named | write only there (R1 with the file); otherwise the reply (R1 with a heredoc) |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Tell check | step 3 already runs `scan.py` | a full **humanize** run: it would recast the fixed headings and separators |
| A task table with status | `/action-items`, as a second output | copying the table into this summary |
| Source text | `markitdown`; fallbacks in R1 of `../../summarize-as-text/references/runbook.md` | |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when R1 exits 0 and the other scan hits are read. Do not add a sixth section (the checker rejects it) or a closing line (it does not see that one).
