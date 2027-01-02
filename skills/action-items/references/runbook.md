# action-items Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** the first and last commitments you can see in the file are in the text.
- **If it fails:**
  - Word comments are missing from the output: `markitdown` drops them; the command is in `../SKILL.md`, in the Document paragraph.
  - The text reads as if tracked changes were accepted: deletions are gone, insertions are in. Say so when a task or date depends on one.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx with a comment and tracked changes, on an xlsx and on a pptx with notes; the `unzip` line; both `orca browser` calls. **Not run:** the skill itself.

## R2. Turn relative dates into dates

1. On macOS, for "by Friday" in notes of 2026-12-22: `date -j -f %F -v+fri 2026-12-22 '+%F %a'`.
2. For "in a week": the same with `-v+1w`.

- **Expect:** `2026-12-25 Fri` and `2026-12-29 Tue`.
- **Check:** the weekday printed is the one in the text.
- **If it fails:**
  - The anchor is already that weekday: the command returns the same day. The text may mean the next one, so write the date and say how you read it in the note.
  - `invalid option -- 'j'`: this is GNU `date`. Use `date -d "2026-12-22 +$(( (5 - $(date -d 2026-12-22 +%u) + 7) % 7 )) days" '+%F %a'`, where 5 is Friday (1 is Monday). `-d '2026-12-22 next friday'` prints the anchor day itself, which is wrong.
- **Tested:** 2026-12-26, item 1 on a Tuesday, a Friday and a Saturday, item 2, and the GNU form.
