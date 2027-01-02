# create-outline Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** each passage of the text belongs to one section you can name.
- **If it fails:**
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and an xlsx, `orca browser tab list` with and without a tab, and `orca browser get` on a local page. 2027-01-02, the skill once each with Haiku and in Codex, asked in Thai: Thai labels.

## R2. Check the length

1. Save the outline to `<tmp>/outline.md`.
2. English: `wc -w < <tmp>/outline.md`. Thai: `wc -m < <tmp>/outline.md`. The limits are in `../SKILL.md` § 5.

- **Expect:** a number under the limit.
- **Check:** each lettered line has a verb. A line without one is a topic, not a point.
- **If it fails:** `wc -m` is about 3 times too high for Thai: the C locale counts bytes. Put `LC_ALL=en_US.UTF-8` in front of `wc`.
- **Tested:** 2026-12-26, both counts on short samples.
