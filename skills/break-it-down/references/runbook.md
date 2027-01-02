# break-it-down Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** you can list the prerequisites from the text.
- **If it fails:**
  - Only a topic was given: there is no file to read. Look up each fact that can be out of date (versions, limits, prices), what a status, flag or error means, and any advice on changing a live system. Not looked up: say the lesson is from memory.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and an xlsx, `orca browser tab list` with and without a tab, and `orca browser get` on a local page. 2027-01-02, the skill on a bare topic (DNS), from memory: a later check against the RFCs found a status code explained wrongly and a lookup order that was too simple. Same day, once in Codex, asked in Thai: Thai labels.

## R2. Check the order of terms

1. Save the lesson to `<tmp>/lesson.md`.
2. For each technical term: `grep -n -m1 -F '<term>' <tmp>/lesson.md`.

- **Expect:** the line where the term first appears, and it is the line that defines it.
- **Check:** run every command or code example in the lesson, or say it was not run.
- **If it fails:** the first hit only uses the term: move the definition up, or use plain words there.
- **Tested:** 2026-12-26, item 2 on a two-line sample.
