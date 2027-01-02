# thai-summary Runbook

`<skill>` is the folder that holds `SKILL.md`, written out in full.

## R1. Check the summary

1. A file that holds only the summary: `python3 <skill>/scripts/summary_check.py <file>`.
2. A reply: the same script with `-` and the quoted heredoc of `../SKILL.md` step 3.
3. `python3 <skill>/../humanize/scripts/scan.py <file>`.

- **Expect:** item 1 prints `"findings": []`, exit 0. Item 3 prints `L<n>: §14 em dash` twice for each action line, and often a §29 heading hit; both belong to the template.
- **Check:** a clean checker does not prove the content. Read each owner, date and number back against the source.
- **If it fails:** exit 1 lists each finding; exit 2 means the file is missing or not UTF-8.

  | Finding | Do |
  |---|---|
  | `action-shape` | three parts split by ` — `; write `ไม่ระบุ` for a missing owner or date, and take a spaced dash out of the parts |
  | `key-points-count` | 2 to 4 top-level bullets; merge or split |
  | `none-with-content` | delete `ไม่มี` or the entry beside it |
  | `transliteration` | write the English term the finding names (`ไฟล์` becomes `file`) |
  | `missing-heading`, `extra-heading`, `heading-order` | copy the five headings from `../SKILL.md` step 2 |
  | `preamble`, `code-fence` | you piped the reply around the summary too: send the summary alone |
  | `too-long` | cut key points before decisions, actions or open questions |

  - `can't create temp file for here document`, or `Command denied by sandbox` on a heredoc: zsh in the Codex sandbox cannot write its temp file. Save the text to a temp file with your edit tool and pass its path; where nothing is writable, `printf '%s\n' '<text>' | python3 <skill>/scripts/summary_check.py -` with each `'` in the text written as `'\''`, or the shell runs part of the text. The same for `scan.py`.
  - `can't open file '/scripts/...'` or `'/../action-items/...'` (exit 2 too, so read the message): `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
- **Tested:** 2026-12-26, a clean summary (exit 0), one with 3 planted faults (exit 1, all 3 named), a heredoc and a missing file (exit 2). The rows not planted come from the script. 2027-01-02, the skill on a Word file with replies and a resolved thread: right in 1 of 1 Sonnet run, 2 of 2 Haiku runs and 1 of 1 finished Codex run.
