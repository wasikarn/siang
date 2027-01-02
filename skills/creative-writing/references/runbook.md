# creative-writing Runbook

`<skill>` is the folder that holds `SKILL.md`, written out in full.

## R1. Load the job and check the draft

1. Read one file: `<skill>/playbooks/premise.md`, `character.md`, `scene.md`, `structural-problem.md`, `style-exploration.md`, `chores.md` or `warm-up.md`.
2. Thai fiction: read `<skill>/../humanize/patterns-thai.md` and `<skill>/../humanize/patterns-thai-structure.md` before drafting.
3. Save the draft and run `python3 <skill>/../humanize/scripts/scan.py <file>`.
4. For each name in the bible: `grep -noF '<name>' <file>`.

- **Expect:** item 3 lists candidates and exits 0. In fiction, judge §31 (spelling), §44 (order) and §58 (hidden characters) in the narration; the rest is taste.
- **Check:** item 4 finds each name spelled one way in every variation.
- **If it fails:**
  - A hit inside dialogue: a character may speak that way. Keep it.
  - The Thai files are missing: the skill was installed without its sibling. Say the Thai rules were not applied.
  - `can't open file '/scripts/...'`: `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
- **Tested:** 2026-12-26, item 3 on Thai lines with planted §31 and §44 faults, both found; the files of items 1 and 2 exist. 2027-01-02, the skill asked in Thai: Haiku gave Thai labels, 1 of 1; Codex wrote in Thai but left out the labels Assumed, Most alive and Ideas file, 1 of 1.
