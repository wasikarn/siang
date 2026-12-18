# Whole file

For a request that names a file to humanize (a README, a doc page, a changelog, a post). These steps wrap `SKILL.md` steps 1-6.

1. **Read the current file from disk, all of it,** even one you wrote or edited earlier in this session. Read a long file in chunks until every section is read, then list its sections (headings, or blocks between them) and save a copy of the original for step 6.
   Done when: the section list is complete, each section is marked read, and the copy exists.
2. **Protect.** Mark what is not prose: fenced and inline code, shell commands, file paths, frontmatter, data, quotes and link targets; they stay byte-identical (the Prose only guardrail). A changelog, release note or migration guide is about change, so §30 lets it name the previous version.
3. **Register per file** (`register.md`); a section that changes genre (a chat transcript inside a doc) takes its own.
4. **Scan the file.** Run `python3 "${CLAUDE_SKILL_DIR}/scripts/scan.py" <file>`; a hit inside a protected span is not a tell.
5. **Run `SKILL.md` steps 2-6 section by section,** keeping section order and headings (cue #17 and §54 still apply to heading wording).
6. **Write back and diff.** Write the final into the file, then diff it against the original (`git diff`, or `diff` against the step-1 copy). Re-run `scan.py` on the written file for the cue #14 count.
   Done when: every changed line in the diff is prose and answers a tell named in `SKILL.md` step 3 (a change no tell called for goes back to the source wording), and each fact, number, name and qualifier in the original is still there or was cut on purpose.

**Reply:** the tells named and the step-5 bullets (from `SKILL.md` § Reply), the diff instead of the draft and final, and one line: `<N> of <M> sections reviewed`, naming any section not covered.
