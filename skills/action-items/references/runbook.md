# action-items Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`. `<skill>` is the folder that holds `SKILL.md`, written out in full.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** the first and last commitments you can see in the file are in the text.
- **If it fails:**
  - Word comments are missing from the output: `markitdown` drops them; run `python3 <skill>/scripts/docx_comments.py <file.docx>`. `no comments` and exit 0 means the file has none; exit 2 means it is not a Word file or cannot be read. The text a comment is attached to is missing when that text was deleted as a tracked change.
  - `can't open file '/scripts/...'`: `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
  - The text reads as if tracked changes were accepted: deletions are gone, insertions are in. Say so when a task or date depends on one.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx with a comment and tracked changes, on an xlsx and on a pptx with notes; `docx_comments.py` on 2027-01-02, on 23 files saved by Word or LibreOffice (14 with replies, 9 with a resolved thread); the skill on a Word file with replies and a resolved thread, and once in Codex, asked in Thai: Thai labels; both `orca browser` calls.

## R2. Turn relative dates into dates

1. On macOS, for "by Friday" in notes of 2026-12-22: `date -j -f %F -v+fri 2026-12-22 '+%F %a'`.
2. For "in a week": the same with `-v+1w`.

- **Expect:** `2026-12-25 Fri` and `2026-12-29 Tue`.
- **Check:** the weekday printed is the one in the text.
- **If it fails:**
  - The anchor is already that weekday: the command returns the same day. The text may mean the next one, so write the date and say how you read it in the note.
  - `invalid option -- 'j'`: this is GNU `date`. Use `date -d "2026-12-22 +$(( (5 - $(date -d 2026-12-22 +%u) + 7) % 7 )) days" '+%F %a'`, where 5 is Friday (1 is Monday). `-d '2026-12-22 next friday'` prints the anchor day itself, which is wrong.
- **Tested:** 2026-12-26, item 1 on a Tuesday, a Friday and a Saturday, item 2, and the GNU form.
