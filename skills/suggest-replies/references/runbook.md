# suggest-replies Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`. `<skill>` is the folder that holds `SKILL.md`, written out in full.

## R1. Get the message

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** you can name the sender, the ask and the reply they expect.
- **If it fails:**
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and an xlsx, `orca browser tab list` with and without a tab, and `orca browser get` on a local page. 2027-01-02, the skill once each with Haiku and in Codex, asked in Thai: Thai labels.

## R2. Check the options

1. Save the options to `<tmp>/options.md`.
2. List the placeholders: `grep -noE '\[[^]]+\]' <tmp>/options.md`.
3. `python3 <skill>/../humanize/scripts/scan.py <tmp>/options.md`

- **Expect:** one line per placeholder, and each is named in the note. The scan flags stock phrases; its §14 hits on the `Option 1 —` labels (English reply) belong to the template.
- **Check:** each date, number and promise in an option is in the message or in a placeholder.
- **If it fails:**
  - A promise with no placeholder ("I will send it today"): the user did not say that; make it a placeholder.
  - `can't open file '/scripts/...'`: `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
- **Tested:** 2026-12-26, item 2 on a reply with 2 placeholders; `scan.py` on short samples.
