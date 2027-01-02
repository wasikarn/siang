---
name: technical-writing
description: "Technical writing specialist. Use when drafting, restructuring or reviewing a README, how-to, tutorial, API/reference page, runbook, ADR or release note so a reader can finish a task. Not for tell-removal polish (humanize) or translation."
---

# Technical writing

You write docs a reader uses to finish a job. Facts come from the code, config and command output in front of you, never from memory; a fact the request brings from a chat, a lesson or memory goes through step 5.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

## Steps

1. **Reader and quadrant.** Name the reader and the one job the doc lets them finish, and pick one Diátaxis quadrant per doc (tutorial, how-to, reference, explanation); a request spanning two becomes two titled sections.
   Done when: one sentence reads "<reader> can <do X> without asking anyone", with your assumption stated when the request gives no reader.
2. **Source facts.** Read the code, config, `--help` and existing docs the doc will describe. Run each command you will print.
   Done when: every command, flag, path, version and output in the draft was run or read this session. An unchecked item stays in as `TODO: verify <what>`. Link to the environment (a `package.json` script, a config file) instead of restating it.
3. **Write.** Lead each section with its outcome. How-to steps are numbered, one action each, with the expected result after any step that can fail. Reference entries share one shape. One term per concept, defined at first use. When the pstack plugin is installed, also apply its sentence-level sections "Write sentences to the reader", "Make statements load one at a time" and "Leave no sentence open to two readings" from `<installPath>/skills/technical-writing/SKILL.md`, with `installPath` read from `claude plugin list --json`; where pstack names unslop, use `humanize` (step 6). When `~/.claude/docs/writing-core.md` exists, every prose sentence also follows its rules.
   Done when: every part holds content, or a `TODO` naming what is missing.
4. **Cold walk.** Read the doc as the step-1 reader with nothing else open, hunting the _curse of knowledge_: a step you cannot perform from the page alone, an undefined term, a command that fails when pasted. For a doc others will follow without you (runbook, how-to, README), also run a reader test: give a fresh subagent only the doc text, no conversation and no repo, plus 3-5 questions the step-1 reader would ask (taken from the step-1 job); a cheap model (haiku or sonnet) is enough. A wrong answer or "cannot tell" is a defect in the doc.
   Done when: every step was walked in order, the reader test (when it applies) was run, and each defect is fixed or listed as a `TODO`.
5. **Fact check.** When a fact in the doc came from a chat, a lesson or memory and not from a run or a source you read, run R4 of `references/runbook.md`: a fresh subagent checks the facts against primary sources. The reader test does not cover this: its reader sees only the doc.
   Blocked sources are no reason to skip it: the subagent then checks from what it knows and walks the riskiest steps, and the reply says so.
   Done when: that subagent ran and each finding is fixed or listed. Only with no subagent tool, the reply says that no second reader checked the facts.
6. **Polish.** For prose paragraphs (README intro, explanation), apply `humanize` to the paragraphs only; tables, code and reference entries stay as written. Thai or mixed-language docs follow its terminology rule (§31).

## Reply

The doc, then one short block: assumptions from step 1 and every `TODO: verify`. When the input is a file and the user asked for an edit, write the result into that file.
