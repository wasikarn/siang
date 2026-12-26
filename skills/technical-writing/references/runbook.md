# technical-writing Runbook

`<siang>` is the root of the siang plugin or clone, printed by `cd -P "<skill>/../.." && pwd`, with `<skill>` the folder that holds `SKILL.md`.

## R1. Collect the facts

1. Each command the doc prints: run `<command> --help`, then the command itself in a scratch folder.
2. Each path: `ls <path>`. Each config key or flag: `git grep -n '<name>'` in the repo.
3. A stale doc: list what it claims first, then test each line.

- **Expect:** the output you will print as the expected result.
- **Check:** the version you ran is the one the doc names.
- **If it fails:** a command that sends, deletes, deploys or needs a key you lack is not run: mark it `TODO: verify`, and say why.
- **Tested:** 2026-12-26, this is how the siang Runbooks were written. **Not run:** the skill itself.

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
