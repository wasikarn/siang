# deep-questions Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** you can quote one claim the text treats as given.
- **If it fails:**
  - Only a topic was given: there is no text to quote. Name a well-known claim about it and aim at that.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and an xlsx, `orca browser tab list` with and without a tab, and `orca browser get` on a local page. 2027-01-02, the skill once each with Haiku and in Codex, asked in Thai: Thai labels.

## R2. Check the set

1. Save the questions to `<tmp>/q.md`.
2. Count them: `grep -cE '^[0-9]\. ' <tmp>/q.md`.
3. For the claim, example or term each question names: `grep -nF '<term>' <tmp>/source.md`.

- **Expect:** 5, then a hit for each term.
- **Check:** put another article's title in place of the term. A question that still works is too general.
- **If it fails:** no hit in item 3: the question quotes something the source does not say; reword it from the source.
- **Tested:** 2026-12-26, items 2 and 3 on short samples.
