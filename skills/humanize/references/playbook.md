# humanize Playbook

Decides when to polish, how much, and where in a chain this skill stands. Not the same as `../playbooks/`, which holds the steps of one job. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| Dev or tech text that reads machine-written; its meaning stays | this skill |
| Text that must sound like one person, from that person's samples | the **personal-voice** skill |
| A doc a reader uses to finish a task: README, how-to, reference, runbook, ADR, release note | the **technical-writing** skill |
| The user's own draft reads cold or blunt | `/friendly-tone` |
| The same text at about half its length, with its order and voice kept | `/shorten-text` |
| Website copy | the **copy-taste** skill, where installed |
| A file an agent reads: a skill, AGENTS.md or CLAUDE.md | `mattpocock-skills:writing-for-agents`, where installed |
| Fiction | `/creative-writing`: it reads the Thai rules itself |
| Translation | translate first; then this skill on the result |

## 2. Choose the approach

| Sign | Path |
|---|---|
| A chat line, a thread reply | the chat-reply job; the lightest edit |
| A named file | the whole-file job (R1, R2) |
| Thai that was translated or written by a model, longer than a paragraph | the thai-structure job |
| "The rewrite is wrong", or two versions to compare | the rewrite-check job (R2) |
| One sentence, a commit subject, UI text | steps 1 to 6 as written; the reply can be one line |
| `scan.py` finds nothing and the cue sheet neither | return it unchanged: a clean text is a result |
| Every sentence is hollow | ask for the facts; polish cannot add them |

## 3. Combine with other tools

This skill runs last: source, then content, then length, then tone or voice, then this. Text that is changed afterwards needs R1 again.

| After | It gives way on |
|---|---|
| the **technical-writing** skill | steps, tables, code and reference entries: prose paragraphs only |
| the **personal-voice** skill | each habit in the profile; pass the profile as the writing sample, then run that skill's draft check again |
| `/friendly-tone` | thanks and reasons tied to a fact; it cuts the stock phrases |
| `/executive-summary`, `/shorten-text` | length: count again after the polish |

| Skip it on | Why |
|---|---|
| website copy | the **copy-taste** skill, where installed, has its own rules |
| the **thai-summary** skill's output | fixed template; that skill runs `scan.py` itself |
| `/action-items`, `/create-outline`, `/eli5`, `/whats-in-this`, `/explain-simply` | tables, points, labels, or plain sentences by design |
| a pstack `unslop` pass on the same text | one lead per job: this skill, since `unslop` has no Thai rules |

## 4. Stop

Done when R1 shows only hits you judged and kept, and R2 shows no lost fact. The steps hold two passes, draft and final; do not add a third. Do not aim for zero hits, since a technical sense is fine.
