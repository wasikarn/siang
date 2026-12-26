# executive-summary Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** one number in the text matches the file.
- **If it fails:**
  - `NaN` and `Unnamed: 1` in a sheet are placeholders for empty cells. The count in R2 already leaves them out.
  - A workbook with several sheets, hidden ones included, comes out as one `## <sheet>` part each: say which sheet you used.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and on xlsx files with blank cells and with a hidden sheet; both `orca browser` calls. **Not run:** the skill itself.

## R2. Count both texts

1. Save the rewrite to `<tmp>/new.md`.
2. Run the count command of `../SKILL.md` § 4 on `source.md` and on `new.md`. Use the `wc -m` form when the text is Thai.
3. Work out Z as `(X - Y) / X * 100`.

- **Expect:** one number per file. A 4-row sample sheet counts 12 words with the command and 34 with a plain `wc -w`.
- **Check:** every number in `new.md` is also in the source: `grep -oE '[0-9][0-9.,]*' <tmp>/new.md | sort -u`, then look each one up.
- **If it fails:**
  - A Thai text counts as 2 or 3 words: that is `wc -w` on Thai; use the `wc -m` form.
  - `wc -m` is about 3 times too high: the shell runs in the C locale and counts bytes. Put `LC_ALL=en_US.UTF-8` in front of `wc`.
- **Tested:** 2026-12-26, both count forms on a sheet and a Thai line, in a UTF-8 and a C locale.
