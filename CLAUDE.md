# CLAUDE.md

- Validate before committing: `claude plugin validate .`, `bash tests/test-graders.sh`,
  `bash tests/test-section-refs.sh` (every §N and cue #N resolves), `bash tests/test-scan.sh`, `bash tests/test-voice.sh`, `bash tests/test-doc-check.sh`, `bash tests/test-summary-check.sh`, `bash tests/test-docx-comments.sh`, `bash tests/test-leakage.sh` (held-out eval cases share no 40 characters with a skill file), `bash tests/test-pua.sh` and `bash tests/test-pua-pdf.sh` (skips without pikepdf and pdftotext).
- Bump `version` in `.claude-plugin/plugin.json` on any skill change: `claude plugin update` copies
  nothing while the version is unchanged.
  `git-hooks/pre-commit` refuses a `skills/` commit without a bump; enable it once per clone with
  `git config core.hooksPath git-hooks` (relative path). Its test: `bash tests/test-version-hook.sh`.
  No CI runs since the workflows were removed in #11: run the eleven `tests/*.sh` scripts yourself before you push; a clone
  without the hook is caught by nothing. Amending a skills/ fix into a commit that already bumped still
  needs a fresh bump, since the hook compares with HEAD.
- Skill files may contain Thai: Thai writing is the subject matter.
- New rules adapted from another project: paraphrase the rule, write a fresh example, never copy
  a source's examples or quoted third-party passages, and add the source to
  `skills/humanize/references.md` ("Sources adapted") and `THIRD_PARTY_NOTICES.md`.
- Section numbers: §1-§30 and §59-§68 universal (`patterns-universal.md`), §31-§42 and §53-§58 in
  `patterns-thai.md`, §43-§52 and §69-§72 in `patterns-thai-structure.md`. The next free number is §73; take
  it in whichever file the rule belongs to, and never renumber.

## Agent skills

### Issue tracker

GitHub Issues (`wasikarn/siang`, via `gh`). See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary, no overrides. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.
