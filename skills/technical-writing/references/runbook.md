# technical-writing Runbook

`<siang>` is the root of the siang plugin or clone, printed by `cd -P "<skill>/../.." && pwd`, with `<skill>` the folder that holds `SKILL.md`.

## R1. Collect the facts

1. Each command the doc prints: run `<command> --help`, then the command itself in a scratch folder.
2. Each path: `ls <path>`. Each config key or flag: `git grep -n '<name>'` in the repo.
3. A stale doc: list what it claims first, then test each line.
4. A README that counts or lists parts of the repo: compare each number and row with `ls`, and each language version with the others.

- **Expect:** the output you will print as the expected result.
- **Check:** the version you ran is the one the doc names.
- **If it fails:** a command that sends, deletes, deploys or needs a key you lack is not run: mark it `TODO: verify`, and say why.
- **Tested:** 2026-12-26, this is how the siang Runbooks were written. 2027-01-02, the skill with Sonnet on a page built from a chat: it opened R4 in 9 of 9 runs, and the fact-check agent ran in 3 of 3 with the present text.

## R2. Check the draft

1. `python3 <siang>/docs/document-review/doc_check.py <doc>`; add `--sections "Purpose,Steps"` when a template fixes the headings.

- **Expect:** JSON with `counts` and `findings`. Exit 0 with or without findings.
- **Check:** open each finding's `line` before you change it; they are candidates.
- **If it fails:**
  - `xref` on a `§` of another document, or `acronym` on a common one (API, README): not a defect.
  - `list-number`, `duration-no-unit`, a missing link target: nearly always real.
  - `can't open file`: the skill was linked in without the repo. Use the physical path from `cd -P`, or walk the links by hand.
- **Tested:** 2026-12-26, a doc with 4 planted faults: a skipped number, "step 9", a dead link and "Wait 30". All 4 were found.

## R3. Run the reader test

1. Write 3 to 5 questions from the step-1 job, with the answers you expect.
2. Start one fresh subagent on a cheap model. Its prompt holds the doc's text and the questions, and says: answer from this text only; say "cannot tell" when it is not there; use no tools.
3. Compare its answers with yours.

- **Expect:** each answer matches and can be pointed at in the doc.
- **If it fails:**
  - "Cannot tell" or a wrong answer: fix the doc at that place, then ask that question again with a new subagent.
  - No subagent available: walk the doc yourself, and list the reader test as not run.
- **Tested:** not run on 2026-12-26: this session was told to start no subagents. **Not run:** all of R3.

## R4. Check the facts with a fresh agent

1. Start one fresh subagent that did not write the doc, read-only. Give it the doc's path, the real command output the doc uses, and the primary sources to open (the RFC or the vendor's own guide, by section).
2. Ask for each wrong, misleading or missing point with the quoted text, the smallest replacement, and the source with a short quote. Say that zero findings is a valid result.
3. Name the riskiest part: numbered steps on a live system. Ask if a reader who follows them word for word ends in a safe state, with the order, each wait and when it starts, and the step that turns a protection back on.
4. Check each finding against its source, fix the doc, then run items 1 to 3 again with a new subagent on the changed lines.

- **Expect:** fewer and narrower findings each round.
- **Check:** the doc says which parts have no source.
- **If it fails:**
  - New findings sit in the lines you just fixed: normal after the first round, and the reason for item 4.
  - Findings stop shrinking, or only ask for more coverage: stop, and list what is open.
  - No subagent available: open the sources yourself, and say that no second reader checked it.
- **Tested:** 2027-01-02, a one-page DNS reference in Thai: 12, then 5, then 2 findings. All 5 of round 2 were in lines changed after round 1; the worst was a provider move with its steps in the wrong order.
