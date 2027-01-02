# technical-writing Playbook

Decides which doc to write, what to read first, and which tools take the parts this skill leaves. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| A doc a reader uses to finish a task: README, how-to, reference, runbook, ADR, release note | this skill |
| Dev or tech text that reads machine-written; its meaning stays | the **humanize** skill |
| A file an agent reads: a skill, AGENTS.md or CLAUDE.md | `mattpocock-skills:writing-for-agents`, where installed |
| Website copy | the **copy-taste** skill, where installed |
| One written lesson for an adult who keeps the real terms | `/break-it-down` |
| The skeleton of an essay: thesis, sections, points | `/create-outline` |
| A Confluence spec or a Jira ticket | `atlassian-kit:confluence-content` or `atlassian-kit:jira-content`, where installed |
| A PR body | `mattpocock-skills:pr`, where installed |

## 2. Choose the approach

| The reader says | Quadrant | Shape |
|---|---|---|
| "Show me how it works, I am new" | tutorial | one path that always works, no options |
| "I need to do X now" | how-to, runbook | numbered steps, a check after each risky one, what to do when it fails |
| "What does this flag do?" | reference | one shape per entry, taken from `--help` or the code |
| "Why is it like this?" | explanation, ADR | prose; the options that lost and why |

| Job | Path |
|---|---|
| A stale doc | run its commands first (R1); fix what is false before the style |
| A page built from a chat or a lesson | R1 on its facts, then R4: no source was read when it was said |
| A README | what it is, install, first use, then links; the rest goes to its own page |
| A review, no edit asked | R2, then the findings; change nothing |
| A release note | the commits since the last tag; what the user must do comes first |

## 3. Combine with other tools

This skill goes first: facts and structure here, polish after.

| Need | Lead | Gives way or skip |
|---|---|---|
| How a library behaves now | its current docs, or `--help` | memory |
| Sentence rules | the 3 pstack sections named in `../SKILL.md` step 3, where installed | the rest of pstack's `technical-writing`: one lead per doc, and it is this skill |
| Prose paragraphs, at the end | the **humanize** skill | steps, tables, code and reference entries stay |
| Mechanical slips in a long doc | `doc_check.py` (R2) | |
| A review against a policy or template | the procedure in `docs/document-review/README.md` of the siang repo | this skill's cold walk |
| Diagrams | the **svg-infographic** skill, where installed; Mermaid when the page renders it | |

## 4. Stop

Done when each printed command was run or is marked `TODO: verify`, and the reader test (R3) passes or its misses are listed. Facts that did not come from a run or a source you read also go through R4. One quadrant per doc: a second need becomes a link, not a section that grows.
