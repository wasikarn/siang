# shorten-text Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
   Before you start, `cp <file> <tmp>/before`; at the end `cmp <file> <tmp>/before` prints nothing, unless the user asked to change the file.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** the text starts and ends where the file does.
- **If it fails:**
  - `NaN` and `Unnamed: 1` in a sheet are placeholders for empty cells. The count in R2 already leaves them out.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and an xlsx, `orca browser tab list` with and without a tab, and `orca browser get` on a local page. 2027-01-02, the skill asked in Thai, with Haiku and in Codex: Thai labels. The source file stayed the same in 1 of 1 Haiku run and 3 of 3 Codex runs.

## R2. Measure the cut

1. Count `source.md` and the shortened text with the command of `../SKILL.md` § 1, in the same form (`wc -w`, or `wc -m` for Thai).
2. List the facts that went:
   `diff <(grep -oE 'https?://[^ )]*[^ ).,]|[A-Z]+-[0-9]+|[0-9]+([.,:/-][0-9]+)*%?' <tmp>/source.md | sort -u) <(grep -oE 'https?://[^ )]*[^ ).,]|[A-Z]+-[0-9]+|[0-9]+([.,:/-][0-9]+)*%?' <tmp>/new.md | sort -u)`

- **Expect:** two counts; `<` lines are links, ids and numbers the cut removed.
- **Check:** no `>` line: that is a fact the source does not have. Each `<` line was cut on purpose. The `diff` does not see meaning: read each question and request in both texts, and check that it still asks for the same thing.
- **If it fails:**
  - The reply is in Thai and the source in English: count the two texts that are compared, both with `wc -m`, not a draft in the other language.
  - `wc -m` is about 3 times too high for Thai: the C locale counts bytes. Put `LC_ALL=en_US.UTF-8` in front of `wc`.
  - `syntax error near unexpected token`: the shell is plain `sh`; run the line in `bash` or `zsh`.
- **Tested:** 2026-12-26, both count forms, and the `diff` on a pair with one changed date and one dropped id: it showed both. 2027-01-02, two emails that end in a question: it stayed a question in 4 of 4 Haiku runs and 2 of 2 Codex runs; before the "Same ask" line Haiku turned it into an order in 3 of 4.
