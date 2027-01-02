# friendly-tone Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`. `<skill>` is the folder that holds `SKILL.md`, written out in full.

## R1. Get the text

1. File: `markitdown <file> > <tmp>/source.md`.
   Before you start, `cp <file> <tmp>/before`; at the end `cmp <file> <tmp>/before` prints nothing, unless the user asked to change the file.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** you can name the hard edges: deadlines, decisions, requirements.
- **If it fails:**
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and an xlsx, `orca browser tab list` with and without a tab, and `orca browser get` on a local page. 2027-01-02, the skill once each with Haiku and in Codex, asked in Thai: Thai labels. Before the "leave the source file" line, Codex wrote its rewrite over the file; with it the file stayed the same, 2 of 2 in Codex and 1 of 1 with Haiku.

## R2. Check facts and stock warmth

1. Save the source as `<old>` and the rewrite as `<new>`, then compare links, ids, dates and numbers:
   `diff <(grep -oE 'https?://[^ )]*[^ ).,]|[A-Z]+-[0-9]+|[0-9]+([.,:/-][0-9]+)*%?' <old> | sort -u) <(grep -oE 'https?://[^ )]*[^ ).,]|[A-Z]+-[0-9]+|[0-9]+([.,:/-][0-9]+)*%?' <new> | sort -u)`
2. `python3 <skill>/../humanize/scripts/scan.py <new>`

- **Expect:** item 1 prints nothing, exit 0. Item 2 ends with `0 candidate(s); em dashes: 0`.
- **Check:** each hard edge from step 1 is still in the rewrite, as firm as before. The commands see numbers, not meaning.
- **If it fails:**
  - A `<` line is a fact you dropped, a `>` line one you added: put the source's fact back.
  - §20 (`Feel free to`, `happy to help`), §40 (`หวังว่า...เป็นประโยชน์`) or §57 (`ไม่ต้องกังวล`): stock warmth. Replace it with something true of this reader, or cut it.
  - `can't open file '/scripts/...'`: `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
- **Tested:** 2026-12-26, item 1 on a pair with a changed date and a dropped id (both shown), item 2 on a line with those phrases (4 hits).
