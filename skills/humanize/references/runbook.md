# humanize Runbook

`<skill>` is the folder that holds `SKILL.md`, written out in full. `<old>` is a copy of the text before the edit, `<new>` the text after it.

## R1. Scan for tells

1. A file: `python3 <skill>/scripts/scan.py <file>`. A pasted text: pipe it in with a quoted heredoc. In Codex zsh cannot write a heredoc's temp file. Save the text to a temp file with your edit tool and pass its path; where nothing is writable, `printf '%s\n' '<text>' | python3 <skill>/scripts/scan.py -` with each `'` in the text written as `'\''`, or the shell runs part of the text.

- **Expect:** one `L<line>: §<n> <label>: <match>` per hit, then `<n> candidate(s); em dashes: <n>`. Exit 0 with or without hits.
- **Check:** look at what it cannot see: `cue-sheet.md`, and for Thai the two `patterns-thai` files.
- **If it fails:**
  - Zero hits on a file you know is bad: code blocks, blockquotes and frontmatter are skipped. Text pasted inside a fence is not scanned, so take the fence off first.
  - `scan: cannot read <file>: ...`, exit 2: a wrong path, or the file is not UTF-8.
  - `can't open file '/scripts/...'`: `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
- **Tested:** 2026-12-26, English and Thai lines with planted tells, a clean line, a file whose quote and fence each held a dash (neither counted), a missing and a non-UTF-8 file.

## R2. Check that the facts survived

1. Compare links, ids, dates and numbers:
   `diff <(grep -oE 'https?://[^ )]*[^ ).,]|[A-Z]+-[0-9]+|[0-9]+([.,:/-][0-9]+)*%?' <old> | sort -u) <(grep -oE 'https?://[^ )]*[^ ).,]|[A-Z]+-[0-9]+|[0-9]+([.,:/-][0-9]+)*%?' <new> | sort -u)`
2. A tracked file: `git diff --word-diff <file>`.

- **Expect:** item 1 prints nothing, exit 0.
- **Check:** names, "not", "only", "about" and "up to" are invisible to item 1: read them side by side.
- **If it fails:**
  - A `<` line is a fact lost, a `>` line a fact added. Put it back or take it out, unless a named tell called for the cut.
  - `syntax error near unexpected token`: the shell is plain `sh`; use `bash` or `zsh`.
- **Tested:** 2026-12-26, item 1 on a pair with a changed date and a dropped id: both were listed, exit 1. **Not run:** the skill itself.
