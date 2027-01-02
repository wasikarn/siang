# summarize-as-text Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`. A `.docx`: also `python3 <skill>/../action-items/scripts/docx_comments.py <file.docx>` for its comments.
2. URL: the session's web fetch tool.
3. Open page in Orca: `orca browser tab list`, then `orca browser get --what text --selector body`.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use. A deck shows one `<!-- Slide number: N -->` per slide, a workbook one `## <sheet>` per sheet.
- **Check:** `wc -c < <tmp>/source.md`, then compare the last lines with the end of the document.
- **If it fails:**

  | Symptom | Cause | Do |
  |---|---|---|
  | exit 0 but only a byte or two of text | an image-only PDF | `pdftoppm -r 100 -png <file> <tmp>/page`, then read the page images |
  | `UnsupportedFormatException` on a `.doc` | the old Word format | macOS: `textutil -convert txt -stdout <file.doc>`; elsewhere ask for a `.docx` |
  | the comment script prints `no comments`, exit 0 | the file has none | leave the Comments part out |
  | the comment script exits 2 | not a Word file, or it cannot be read | say in the Comments part that they were not read |
  | `FileNotFoundError` after a long traceback | wrong path | check the path; the last line names it |
  | an `.rtf` comes out as `{\rtf1...` | RTF is passed through as it is | the same `textutil` line |
  | Thai with missing or odd tone marks | private-use glyphs in the PDF | R1 of the **thai-pua-repair** skill's Runbook |
  | `Incorrect password` from `pdftotext` | the PDF is locked | ask the user for an unlocked copy |
  | a `### Notes:` part in a deck | speaker notes | use them to understand; say so when a takeaway comes from a note |
  | a sheet the user never mentioned | hidden sheets are converted too | name the sheet you used |
  | `No browser tab open in this worktree`, exit 1 | the tab was closed | list the tabs again |

- **Tested:** 2026-12-26, each row except the deck notes in a takeaway, on throwaway files. 2027-01-02, the skill with Haiku on a Word file with 6 comment threads (twice, English and Thai) and on the same file without comments; once in Codex, asked in Thai: Thai labels. **Not run:** a page behind a login, and a Word file whose comments cannot be read.

## R2. Check the length

1. Save the overview and each takeaway to its own file.
2. English: `wc -w < <file>`. Thai: `wc -m < <file>`. The limits are in `../SKILL.md` § 4.

- **Expect:** one number per file.
- **Check:** each number, name and date in a takeaway is in the source: `grep -nF '<number>' <tmp>/source.md`.
- **If it fails:** `wc -m` is about 3 times too high for Thai: the C locale counts bytes. Put `LC_ALL=en_US.UTF-8` in front of `wc`.
- **Tested:** 2026-12-26, `wc -w` and `wc -m` on short samples, `wc -m` also in the C locale.
