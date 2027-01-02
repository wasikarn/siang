# executive-summary Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`. A `.docx`: also `python3 <skill>/../action-items/scripts/docx_comments.py <file.docx>` for its comments.
   Before you start, `cp <file> <tmp>/before`; at the end `cmp <file> <tmp>/before` prints nothing, unless the user asked to change the file.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** one number in the text matches the file.
- **If it fails:**
  - `NaN` and `Unnamed: 1` in a sheet are placeholders for empty cells. The count in R2 already leaves them out.
  - A workbook with several sheets, hidden ones included, comes out as one `## <sheet>` part each: say which sheet you used.
  - The comment script prints `no comments`, exit 0: the file has none; leave the comments part out.
  - The comment script exits 2: not a Word file, or it cannot be read; say in the comments part that they were not read.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and on xlsx files with blank cells and with a hidden sheet; both `orca browser` calls. 2027-01-02, the skill with Haiku on a Word file with 6 comment threads (English and Thai), on the same file without comments, and on one whose comments cannot be read; in Codex on the file with comments, 2 of 2 right. The source file stayed the same in 1 of 1 Haiku run and 3 of 3 Codex runs. **Not run:** the skill on a spreadsheet.

## R2. Count both texts

1. Save the rewrite to `<tmp>/new.md`, without the comments part.
2. Run the count command of `../SKILL.md` § 4 on `source.md` and on `new.md`. Use the `wc -m` form when the text is Thai.
3. Work out Z as `(X - Y) / X * 100`.

- **Expect:** one number per file. A 4-row sample sheet counts 12 words with the command and 34 with a plain `wc -w`.
- **Check:** every number in `new.md` is also in the source: `grep -oE '[0-9][0-9.,]*' <tmp>/new.md | sort -u`, then look each one up. Each question or request still asks for the same thing.
- **If it fails:**
  - A Thai text counts as 2 or 3 words: that is `wc -w` on Thai; use the `wc -m` form.
  - `wc -m` is about 3 times too high: the shell runs in the C locale and counts bytes. Put `LC_ALL=en_US.UTF-8` in front of `wc`.
- **Tested:** 2026-12-26, both count forms on a sheet and a Thai line, in a UTF-8 and a C locale. 2027-01-02, emails that end in a question: it stayed a question in 2 of 2 Haiku runs and 2 of 2 Codex runs.
