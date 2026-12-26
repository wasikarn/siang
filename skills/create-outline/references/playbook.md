# create-outline Playbook

Decides when an essay outline is right, and which way to outline. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| The skeleton of an essay: thesis, sections, points | this skill |
| A doc a reader uses to finish a task: README, how-to, reference, runbook, ADR, release note | the **technical-writing** skill |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| Fiction: premise, character, scene, structure, style | `/creative-writing` |
| One written lesson for an adult who keeps the real terms | `/break-it-down` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Input | Path |
|---|---|
| A finished text | reverse outline: what the author wrote, with its gaps named in the note |
| A topic or a brief | a forward outline of the essay to write; say so in the note |
| A pile of notes | find the claim most notes support; list the notes left out in the note |
| No arguable claim (a manual, a log) | say so; offer the **technical-writing** skill or `/summarize-as-text` |
| A story | `/creative-writing`: its chores job makes story outlines |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Test the thesis before writing | `/deep-questions` on the outline | |
| Draft the essay from the outline | write it in the chat, then the **humanize** skill on the draft | **humanize** on the outline: it has no prose |
| The essay must sound like the user | the **personal-voice** skill on the draft, then **humanize** | |
| The source is a file | `markitdown` (R1); a Thai PDF with broken marks goes through the **thai-pua-repair** skill first | |

## 4. Stop

Done when each point is a claim that supports the thesis and R2 is under the limit. Do not start the essay: offer it.
