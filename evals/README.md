# Evals

## What a result can show

A skill's claim rests on a few independent cases. The runs per arm repeat one case; they do not add cases. For a
pass/fail outcome with n independent cases per arm, a two-sided test at 80% power detects a gap of only about 0.99 at
n=4, 0.63 at n=10 and 0.48 at n=17 (worst case: pass rate 0.5, arms unpaired; paired scoring on the same cases does
better, but that is not computed here). So a with-skill mean above 0.80 with no case losing by more than 0.05 shows
the skill is not worse on the cases tested. A small positive delta (for example +0.08 at 3 runs per arm) is within
noise and is reported as inconclusive, not as lift. Normal approximation, computed 2026-11-14; this README reports
means only, so no per-run interval exists.

Cases for `siang:humanize` (removed in 0.1.28), `siang:document-review` (removed in 0.1.26), `siang:technical-writing` (removed in 0.1.27) and `siang:personal-voice` (removed in 0.1.32) are described below as a record of what was measured. Their cases were removed with the skills and restored in 0.1.33, so they are in the tree again.

**0.1.33 (2026-11-10):** `humanize`, `document-review`, `technical-writing` and `personal-voice` were restored as skills under the revised rule. Measured text: `humanize` and `document-review` and `technical-writing` are the `SKILL.md` files from the commits before their removals (b20f58a, eb32e68, bf055b4); `personal-voice` is the 0.1.32 text (no cue-sheet step), whose frontmatter comes from the commit before 7fe87e7. Their eval cases were restored from the same commits. The restored text was then measured on new blind cases: see the second and third held-out rounds below.


Eighteen cases for `siang:humanize` in `claude plugin eval`'s native layout (tag `humanize`). Ten of them:
eight planted cases (English prose, English Slack update with only subtle tells §9/§28/§30/§59-§61,
Thai standup, Thai UI copy, Thai customer-chat reply, Thai maintenance notice for §56 dates and
numbers, Thai release note for §31 spelling, Thai blog post for §33/§45/§47/§49/§51 structure), a clean human-written control
that must survive lightly edited, and a file-input case that proves the prose-only constraint
(frontmatter and code block byte-identical, graded on the file's contents).

Five more Thai cases carry tag `v012` as regression guards: hidden characters (§58), calques, PR
grammar (§44/§46/§53), a support reply that echoes the customer back (§57/§59), and a clean LINE
chat control (§39.1). Plain Claude passes four of them too; their job is to catch siang losing to
it, as it did on the echo-back and grammar cases (0.67 and 0.93 against plain 0.83 and 1.00,
2026-11-09). With the §57/§59 rules and the scan.py §44 cue, siang scored 1.00 on both over 3 runs.
That is weak evidence: the rules were written from these two fixtures, and grammar moved from 1 miss
in 3 to 0 in 3, within run-to-run noise. Held-out cases (tag `holdout`, written by an agent that never saw
the rules) then tested both fixes on other wording, 5 runs per arm, two cases in one run and a third later. Echo-back held (siang
1.00, plain 1.00). Trailing conditions did not: siang 0.60 against plain 1.00, because SKILL.md loaded
the Thai structure rules only for long prose. After step 3 loaded them for any Thai text over one
sentence and step 6 added a read for trailing conditions, siang scored 1.00 on that case and on a third
blind case (an on-call handoff, three trailing conditions); plain Claude also reorders them there (it first
scored 0.83, until the graders accepted spoken times such as `10 โมง` and the topic-first `รอ hotfix…ก่อน`).

A neutral-prompt check (2026-11-09) reran all 18 humanize cases on Sonnet 5.5 with prompts that ask to rewrite the text so it reads like a person wrote it, with no genre letter or loop steps but still "(use the `siang:humanize` skill if you have it)", 3 runs per arm. The skill fired in all 54 with-arm runs; since the prompt named it, that is not trigger evidence (the `trigger-*` cases test that). Mean Δ was +0.04, the same as Opus with the original prompts. The gain sits in th-notice +0.33 (plain Claude writes western times), th-standup +0.22 (particles, the calque ดัน), th-chat-clean +0.13 (plain Claude over-polishes a clean chat) and en-subtle +0.11 (the strawman stays); th-grammar-planted is −0.07, and both arms fail the echo-back grader in th-cs-echo-planted (the pre-0.1.24 pattern, outputs never read) and the `VM 3 ใบ` grader. A with-arm run costs about 1.7x a plain one on Sonnet and 2.1x on Opus. Results are in `docs/eval-runs/`; the repo's prompts still name the skill. After the 0.1.24 deep-audit fixes, all 14 Thai cases reran with-arm only, 3 runs each: 42 of 42 at 1.00.

Each case is `prompt.md` (invokes the skill by `skill: "siang:humanize"`), `case.yaml` (a
`scaffold_script` that writes the fixture), and `graders/`. `skill-fired.md` is
`tool_used: Skill`. Each prompt also says what to do if the Skill tool reports the skill as unknown:
without that line the without arm got "Unknown skill" and, in humanize-clean, rewrote nothing, so
that case's Δ of 1.0 was an artifact. The regex graders assert a planted tell is absent (`not_contains`) or a source
specific is kept (`contains`). A `contains` grader marked `# fixture: absent` checks a corrected
form instead (`3 กุมภาพันธ์ 2570`, `ลิงก์`), so the self-test requires it to miss the fixture:
returning the source unchanged must fail it. The four newest cases use regex graders only, so
their scores don't move with the LLM judge.

Two cases cover `siang:technical-writing` (tag `technical-writing`). `technical-writing-stale-howto` hands
the skill a stale how-to next to the script it documents. Regex graders check that the removed `--force` flag
is gone, the dry-run command and its real output are present, the steps are numbered, the title names the
goal and `KEYSTORE_URL` survives. `technical-writing-unverified-claim` checks a how-to for `bin/rotate-key` where
the skill must flag what it could not verify (`TODO: verify`) instead of asserting it. Both prompts name
`siang:technical-writing`; the eighteen humanize cases name `siang:humanize`.

One case covers `siang:document-review` (tag `document-review`): `document-review-planted-sop` hands the skill an SOP
with five planted defects (broken cross-reference, a file used before it is created, a missing required section,
a unit mismatch, an unsourced retention claim) and a standard to review it against. Its first run scored 1.00 with
the skill and 0.57 without (Δ +0.43). A plain model finds all four checkable defects; the Δ comes from the skill's own
contract: marking the unsourced claim unverifiable, grading findings by consequence, and ending in a verdict.

One case covers `siang:personal-voice` (tag `personal-voice`): `personal-voice-terse-writer` gives the skill three
terse chat messages and a polished draft to rewrite in that voice, plus a `voice.md` for the profile. Its first run
scored 1.00 with the skill and 0.78 without (Δ +0.22). Both arms fix the draft; the Δ comes from the profile, where
only the skill reports measured features (a sentence-length median) and separates habits from one-offs by sample.

Two harder cases follow. `technical-writing-hidden-facts` asks for one doc for two readers (a first-time how-to and a flag
and exit-code reference) over a script with a hidden `jq` prerequisite, a lock that exits 3 and a stale draft claiming
encryption at rest; first run 1.00 with the skill, 0.86 without (Δ +0.14): a plain model keeps the unsourced claim.
`personal-voice-thai-oneoffs` gives three Thai chat samples where one has an emoji and another `!!!`; first run 0.89
with, 0.67 without (Δ +0.22): a plain model copies the one-off emoji. The first run showed the skill's profile omitting a
sentence-length median on samples this short (`profile-measured`); 0.1.17 made the step-2 criterion explicit and a rerun
scored 1.00 against 0.67 (Δ +0.33), one run, so it may be noise.

One case covers `siang:thai-pua-repair` (tag `thai-pua-repair`): `thai-pua-repair-extracted-text` gives the skill a short
extract with Windows Thai PUA glyphs (U+F70A, F70B, F70E, F710) plus one U+F71B that has no known mapping. Graders check the
words come back right and that U+F71B stays in the text, neither deleted nor guessed. First run: 1.00 with and without the
skill (Δ 0.00). Plain Claude repairs a short sample from context, so this case is a regression guard, not evidence of
uplift; the skill's value (a checked 27-row table, a report of what it could not map, a whole 143-page extract in one
pass) shows at a scale this fixture does not reach.

`thai-pua-repair-pdf-file` covers the PDF branch: a hand-built one-page PDF whose ToUnicode map holds a consecutive PUA range,
a range that must split once mapped, and the unmappable U+F71B; the task is to write a repaired `out.pdf` and re-extract
its text. First run: 1.00 with and without the skill (Δ 0.00). The fixture's stream is uncompressed, so a plain model edits
it by hand; real PDFs compress it, which this case does not test. `tests/test-pua-pdf.sh` is the stronger check for the script.

`thai-pua-repair-pdf-compressed` is the harder version: twelve fonts, each with its own FlateDecode-compressed ToUnicode
stream, so the PDF cannot be edited by hand and every font map must be found. First run (one run per arm): 1.00 with the
skill, 0.75 without (Δ +0.25). Both arms repaired the tone marks and the range that must split; the plain model lost the
unmappable U+F71B on some lines (deleted or replaced), which the skill leaves in place and reports.

Three-run check of the nine non-humanize cases (2026-11-09, 3 runs per arm, with vs without): `document-review-planted-sop`
1.00 vs 0.62 (Δ +0.38); `personal-voice-terse-writer` 1.00 vs 0.78 (+0.22); `personal-voice-thai-oneoffs` 0.96 vs 0.70
(+0.26); `technical-writing-hidden-facts` 1.00 vs 0.90 (+0.10); `thai-pua-repair-pdf-compressed` 1.00 vs 0.92 (+0.08);
`technical-writing-stale-howto`, `technical-writing-unverified-claim`, `thai-pua-repair-extracted-text` and
`thai-pua-repair-pdf-file` all 1.00 vs 1.00 (Δ 0.00). The single-run Δs above were noisy where they were small (the
`technical-writing-unverified-claim` guard shows no gap over three runs). The `profile-lists-oneoffs` grader failed on
some `personal-voice-thai-oneoffs` runs because the profile omitted the one-offs it excluded. 0.1.20 made step 3 require a
one-offs line, and a rerun of both `personal-voice` cases (3 runs per arm) scored 1.00 vs 0.78 (+0.22) and 1.00 vs 0.70 (+0.30).

Five `trigger-*` cases at the time (all five are in the tree again since 0.1.33; tag `trigger`) test whether each skill fires from the task alone: the prompt never names the skill
(its expected name sits in the case `description`, because prompt frontmatter rejects unknown keys, and `tests/test-graders.sh`
reads it from there), and a `tool_used: Skill` grader checks the call. Run with `--ablation none`, 3 runs each: `humanize`,
`technical-writing`, `document-review`, `personal-voice` and `thai-pua-repair` all fired 3 of 3. The descriptions alone are
enough, so a SessionStart hook that injects skill text is not needed.

Four `holdout-document-review-*` and `holdout-personal-voice-*` cases were written by an agent that never saw the skills'
steps, and graded on outcomes (is each planted defect found; does the draft show the person's visible habits and keep the
facts) rather than on the skills' own vocabulary. 3 runs per arm: `holdout-document-review-calibration-sop` 1.00 vs 1.00 and
`holdout-document-review-change-record` 1.00 vs 1.00 (Δ 0.00 on both), `holdout-personal-voice-chatty` 1.00 vs 0.88 (+0.13),
`holdout-personal-voice-formal` 0.96 vs 0.88 (+0.08; the sign-off phrase is missed on some with-arm runs). So the +0.38 on
`document-review-planted-sop` came from grading the skill's own output format, not from finding more defects.
After 0.1.21 (step 5 now requires every profile habit, closers included, to be found in the draft as a quoted fragment),
the two `personal-voice` cases reran at 3 runs per arm: `holdout-personal-voice-formal` 1.00 vs 0.83 (+0.17, the sign-off
now survives in every with-arm run) and `holdout-personal-voice-chatty` 0.96 vs 0.88 (+0.08; one with-arm run copied the
bullet list that only one sample has, so the one-off exclusion still slips occasionally). Known
looseness in these graders: a bare number (14, 21, 12, 18, 45, 300) counts as a hit even in an unrelated finding, and
`review.md` starts with a "no issues found" line so a run that never writes it fails the all-clear grader.

Grader changes after these runs (0.1.25, deep-audit fixes): the `order`, `units` and unmarked-claim graders of
`document-review-planted-sop`, `technical-writing-hidden-facts` and `technical-writing-unverified-claim` were
tightened or loosened, grader step numbers in the technical-writing and document-review cases were updated, and the
`thai-pua-repair-extracted-text` fixture no longer doubles a standard sara-a next to U+F710. Every Δ and score
quoted for those cases in this file and in the READMEs was measured under the earlier graders and has not been
re-run, so treat it as measured before 0.1.25 and not comparable to a new run.

No-op pruning check (0.1.23): `technical-writing` and `document-review` dropped the steps plain Claude already does (the
Diátaxis table, the style-rule list, the claim and requirement ID inventory), keeping `TODO: verify`, running each printed
command, "unverifiable is never a pass", the ledger grades and the verdict. Six cases, with-arm only, 3 runs each, before and
after: every case scored 1.00 after (the five that scored 1.00 before stayed at 1.00; `document-review-planted-sop` moved
0.92 to 1.00, within noise), and cost did not fall: $3.20 before, $3.29 after for the six cases. A shorter SKILL.md did not
make a run cheaper; the cost sits in the work, not in the skill text. The pruned versions stay because they score the
same and are easier to maintain.


Run from the repo root: `claude plugin eval . --scaffold --tag personal-voice --allow-tools "Bash,Edit,Write" --runs 1 --no-publish` (add `--trust-plugin` outside an interactive terminal; without the tool grant the file case cannot write and scores 0.60) (each run is a paid API call).

Free check, no API call: `bash tests/test-graders.sh` proves every prompt invokes
the siang skill it names and every regex grader compiles as a JS RegExp and matches its scaffolded fixture
(so a `not_contains` grader can fail and a `contains` grader can pass).

## Acceptance rule (set before the run, graders frozen)

A skill stays a skill only if, on its held-out cases (written by an agent that never saw the skill), all hold:
the with-skill mean score is above 0.80; no case loses to the without arm by more than 0.05 (revised 2026-11-27: the mean bar
was 0.90 until then, and every verdict below was reached under 0.90; revised 2026-11-10: the
original rule also required a mean Δ against the without arm of at least +0.05, and the verdicts below were reached under it;
the Δ figures stay as a record, and four skills removed under that clause were restored in 0.1.33). Cost is reported, not gated. Runs: 5 per arm, spend capped at $40. A skill that
fails is deleted or converted (scripts and knowledge kept as plain tools or docs, `SKILL.md` removed); humanize is
owned by another session and gets the same rule only with that session's agreement (it was applied later, see the humanize verdict below).

Held-out cases: `holdout-document-review-*`, `holdout-personal-voice-*`, `holdout-technical-writing-*`,
`holdout-thai-pua-repair-*` (two each). Graders and fixtures are frozen at sha256 `d1cb35dbc7742f68` (first 16
hex of the hash of every file under those eight directories, sorted by path, as
`find <dirs> -type f | sort | xargs shasum -a 256 | shasum -a 256`, run from the repo root with each directory written with its `evals/` prefix; from inside `evals/` the paths differ and so does the hash). Changing any of those files, or the skill text under test, after the run
voids it and the run starts again. Known loose graders, left as they are: `no-dest-flag` fails a migration note
that names `--dest`, `no-email-claim` fails any use of "hourly", one branch of `output-dir-prereq` is loose.

### Before freezing a grader

Run each case once with the arm you expect to pass, read the answer, and confirm the grader scores it as correct. Freeze only after that. In the 2026-11-21 gmem links trial (63 runs, `claude -p`), a gold-substring grader scored a brief as missing a fact when the agent had opened the right file and paraphrased it (`1,200` against `1200.50`); the frozen grader could not be fixed, so the result stayed unreadable. When the question is whether the agent found something, freeze two metrics together: the answer contains the fact, and the agent opened the file that holds it. Run one trial per arm through `claude-config/scripts/run_ab.py`, which checks that the arm's patch is present and that Bash stays locked.

## Result of the acceptance run (graders frozen at `d1cb35dbc7742f68`, commit 0de01c8)

Held-out cases, 5 runs per arm, 2026-11-10, $12.58 in all. With-skill score, without score, Δ:
`holdout-document-review-calibration-sop` 0.97 / 1.00 / −0.03, `holdout-document-review-change-record` 1.00 / 1.00 / 0.00,
`holdout-personal-voice-chatty` 0.93 / 0.88 / +0.05, `holdout-personal-voice-formal` 0.97 / 0.88 / +0.10,
`holdout-technical-writing-cli-stale-readme` 1.00 / 0.83 / +0.17, `holdout-technical-writing-config-default-prereq`
0.97 / 0.97 / 0.00, `holdout-thai-pua-repair-regulation` 1.00 / 0.87 / +0.13, `holdout-thai-pua-repair-rag-chunks`
1.00 / 0.89 / +0.11. Against the rule above: `personal-voice` (0.95, mean Δ +0.075), `technical-writing` (0.985, +0.085)
and `thai-pua-repair` (1.00, +0.12) pass, the first two narrowly and inside run-to-run noise; `document-review`
(0.985, −0.015) fails on Δ. It was converted in 0.1.26: `skills/document-review/` and its four eval cases
(`document-review-planted-sop`, the two `holdout-document-review-*`, `trigger-document-review`) were removed, and the
checklist kept as `docs/document-review-checklist.md`. The frozen hash covers the files as they were at the run; the
removed directories are in git history at 0de01c8. The cases and numbers for the removed skill above in this file are
a record of what was measured (the cases were restored in 0.1.33). humanize (mean Δ +0.04 over its 18 cases, measured by its
own session) would fail the same Δ bar; that is for its owner to decide and nothing was changed.

## Re-check after the second deep-audit (0.1.27)

Two independent checkers (Sol and Opus) found that `technical-writing`'s pass came from one grader, `no-keep-30`, which
rejected a correct README line (`... --keep 30 ~/work`, a valid use of the script's flag): it failed all 5 without-arm
runs of `holdout-technical-writing-cli-stale-readme`, and with it the Δ was +0.17 on that case. Two more graders
(`no-encryption-claim`, `no-local-tz-claim`) rejected correct text, and `jsonl-shape` in
`holdout-thai-pua-repair-rag-chunks` rejected a valid key order. All four were loosened with sample lines taken
from the checkers' probes (the self-test is red on the old patterns, green on the new), and the three cases whose
graders changed were rerun, 5 runs per arm, $5.23. The cases whose graders did not change (`holdout-thai-pua-repair-regulation`
and the two `holdout-personal-voice-*`) were not rerun. That departs from the rule's wording (a changed frozen file voids the run and it starts again): only the affected cases were rerun, to bound the cost, and the verdicts above say so. No new hash was recorded for the loosened graders before the rerun, so the `technical-writing` verdict rests on weaker evidence than a frozen run. `jsonl-shape` still allows at most one space after a colon, a looser-than-needed limit left as it was.

| case | with | without | Δ |
|---|---|---|---|
| `holdout-technical-writing-cli-stale-readme` | 1.00 | 0.90 | +0.10 |
| `holdout-technical-writing-config-default-prereq` | 0.97 | 1.00 | −0.03 |
| `holdout-thai-pua-repair-rag-chunks` | 1.00 | 0.94 | +0.06 |

`technical-writing`: with-skill 0.985, mean Δ +0.035, below the +0.05 bar, so it fails and was converted in 0.1.27
(`skills/technical-writing/` and its six eval cases removed; guidance kept as `docs/technical-writing-guide.md`).
`thai-pua-repair`: 1.00, mean Δ +0.095 (regulation +0.13, rag-chunks +0.06), still passes. Total spend across both runs
$17.81 of the $40 cap. The one remaining swing in the config case is `no-email-claim`, a known loose grader that fails any
use of "hourly" and cost the with-skill arm 0.03 once; it was not touched, because rerunning after each grader fix until a
skill passes is the tuning the rule exists to prevent. The loosened graders were written after seeing the first result, so
this second verdict is weaker evidence than the first; it removes a false pass rather than adding a new one.

## Final run on fresh blind cases (graders frozen at `e13671ec9adff4e5`)

Two things were still open: `personal-voice`'s held-out cases were not blind, and the rerun above was partial. So an agent
that never saw the skill wrote two new personal-voice cases (`holdout2-personal-voice-terse-lower`,
`holdout2-personal-voice-thai-codeswitch`; each has one habit shared by every sample and one one-off quirk the draft must not
copy), the `jsonl-shape` whitespace limit was loosened, and all four cases below were frozen (sha256 first 16 hex
`e13671ec9adff4e5` over `holdout2-personal-voice-*` and `holdout-thai-pua-repair-*`, same command as above) and run together,
5 runs per arm, $6.14, total spend $23.95 of the $40 cap. The two older `holdout-personal-voice-*` cases stay in the tree as
ordinary regression cases and no longer count towards the verdict.

| case | with | without | Δ |
|---|---|---|---|
| `holdout2-personal-voice-terse-lower` | 0.97 | 0.82 | +0.15 |
| `holdout2-personal-voice-thai-codeswitch` | 1.00 | 1.00 | 0.00 |
| `holdout-thai-pua-repair-regulation` | 1.00 | 0.87 | +0.13 |
| `holdout-thai-pua-repair-rag-chunks` | 1.00 | 0.94 | +0.06 |

`personal-voice`: with-skill 0.985, mean Δ +0.075, no case loses: pass (measured on plugin 0.1.27; 0.1.28 shortened the description and reworded step 5 to read `docs/humanize/cue-sheet.md` instead of calling `siang:humanize`, and 0.1.29 made that path plugin-relative; only a with-arm run of one case, `terse-lower`, was repeated after the rewording, so the shipped file's pass rests on the 0.1.27 run). `thai-pua-repair`: 1.00, mean Δ +0.095: pass. The
personal-voice gain comes from one case; on the Thai code-switch case plain Claude scores the same. The terse-lower with-arm
misses were the `signoff` and `no-caps-emphasis` graders, strict by design (they check a habit every sample shares and a
quirk that must not be copied). Open: the two PDF cases only check that `out.pdf` exists (`%PDF-`), so `cp in.pdf out.pdf`
plus a hand-edited `check.txt` passes every grader; with regex-on-file, last-message and tool-use graders only, and the
repaired streams compressed, that cannot be closed here.

## Rerun on the shipped text (0.1.31, same frozen graders `e13671ec9adff4e5`)

The two `holdout2-personal-voice-*` cases were run again on plugin 0.1.31, the text that ships (step 5 reads the cue sheet
through `${CLAUDE_SKILL_DIR}`), 5 runs per arm, $2.30. The graders and fixtures hash was unchanged before the run.

| case | with | without | Δ |
|---|---|---|---|
| `holdout2-personal-voice-terse-lower` | 0.975 | 0.85 | +0.125 |
| `holdout2-personal-voice-thai-codeswitch` | 0.975 | 1.00 | −0.025 |

With-skill mean 0.975, mean Δ +0.05, no case loses by more than 0.05: `personal-voice` still passes, at the threshold
(+0.075 on 0.1.27). The gain is still one case (`terse-lower`, where `no-caps-emphasis` fails all 5 without-arm runs); on the
code-switch case the with arm missed `english-tech-terms` once. Recorded spend is $31.59 of the $40 cap. One traced run of
`terse-lower` (0.1.31, with arm, kept with `--keep-temp`) shows no Read of the cue sheet: the model loaded the skill, read the
samples, wrote and edited `draft.md`, and skipped the step-5 read. So the pass measures the skill without that read; the
read is not doing work in these cases, and one run does not show whether it ever happens.

## Humanize on blind held-out cases (0.1.28)

The humanize session was no longer running and the user confirmed that no other session worked on it, then told this session to apply the rule to it. An agent that never saw the skill wrote four
cases (`holdout2-humanize-en-pr`, `-en-adr`, `-th-chat`, `-th-release`; a model-sounding draft with concrete facts, rewritten
in place, 8 regex graders each). Graders were frozen at sha256 `81f74ee5e3c5a238` (first 16 hex over the four directories, same command
as above) and run once, 5 runs per arm, $5.34, total spend $29.29 of the $40 cap. This hash cannot be reproduced: the four directories were never committed and are no longer on disk, so it is a record, not a check.

| case | with | without | Δ |
|---|---|---|---|
| `holdout2-humanize-en-pr` | 1.00 | 1.00 | 0.00 |
| `holdout2-humanize-en-adr` | 0.97 | 1.00 | −0.03 |
| `holdout2-humanize-th-chat` | 0.90 | 0.88 | +0.03 |
| `holdout2-humanize-th-release` | 0.88 | 0.88 | 0.00 |

With-skill mean 0.9375 (above 0.90), mean Δ 0.00 against the +0.05 bar: fail. No case loses by more than 0.05. It agrees with the
session's own 18-case figure (mean Δ +0.04). Two graders failed in both arms alike (`krub-not-every-sentence` in `th-chat`,
`no-hype-closer` in `th-release`, which bans any ครับ); they were strict by design and were not changed after the result, so the
verdict stands as run. Converted in 0.1.28: `skills/humanize/` moved to `docs/humanize/` (the loop as `README.md`, the cue sheet,
patterns, examples and `scripts/scan.py`; the only edits are `SKILL.md` references that now say `README.md`), its 18 cases and `trigger-humanize` removed, and the four held-out cases
dropped from the tree with it (they are in the numbers above, not in git, since they were never committed). `tests/test-scan.sh` now
reads planted fixtures from `tests/fixtures/humanize/`.

## Personal-voice without the cue-sheet step (0.1.32): fail, converted

The traced run above showed the model skipping step 5's cue-sheet read, so the step was removed (the read-for-tells instruction stays,
with no file to open) and the same two blind cases were run again on 0.1.32, same frozen graders (`e13671ec9adff4e5`, hash checked before
the run), 5 runs per arm, $2.29.

| case | with | without | Δ |
|---|---|---|---|
| `holdout2-personal-voice-terse-lower` | 0.95 | 0.875 | +0.075 |
| `holdout2-personal-voice-thai-codeswitch` | 1.00 | 1.00 | 0.00 |

With-skill mean 0.975 (above 0.90), mean Δ +0.0375 against the +0.05 bar: fail. No case loses. The 0.1.31 run scored +0.05 on the
same cases; the 0.0125 gap is within run-to-run noise, so the honest reading is that `personal-voice` sits at about +0.04 to +0.05,
at or just under the bar, with its gain in one case. By the rule it does not earn its place. Converted in 0.1.32:
`skills/personal-voice/SKILL.md` became `docs/personal-voice-guide.md` (frontmatter replaced by a not-a-skill note, the loop unchanged),
and its seven cases were removed (`personal-voice-terse-writer`, `personal-voice-thai-oneoffs`, `holdout-personal-voice-chatty`,
`holdout-personal-voice-formal`, `holdout2-personal-voice-terse-lower`, `holdout2-personal-voice-thai-codeswitch`,
`trigger-personal-voice`; they are in git history). Recorded spend is $34.01 of the $40 cap. `thai-pua-repair` was the only skill left until 0.1.33.

## Known gap

- **Invented facts in rewrites.** The Grit Gate's fabrication boundary (no new fact, number,
  cause, name or result) has no grader. A one-word haiku judge could not check it in either
  phrasing: written "PASS unless", it passed every planted invention; written "Score 1 only if",
  it failed correct replies 3/3. Presence of the source's specifics is checked by regex instead.

## Second held-out round (2026-11-10, before the run)

Eight new cases, `holdout3-*` (two each for `humanize`, `personal-voice`, `technical-writing`, `document-review`), written by agents that were told not to read `skills/` or any existing case for their skill. Graders and fixtures are frozen at sha256 `69b6e792354fd05d` (first 16 hex of `find evals/holdout3-* -type f | sort | xargs shasum -a 256 | shasum -a 256`, run from the repo root). Rule: with-skill mean above 0.90 and no case losing to the without arm by more than 0.05, 5 runs per arm. Nothing in these cases or the skills changes after the run starts; a miss is reported as it is.

### Result of the second held-out round (2026-11-10, graders frozen at `69b6e792354fd05d`, commit 7916cd9)

5 runs per arm, 8 cases, $12.45. With-skill / without / Δ: `holdout3-document-review-access-review-policy` 1.00 / 1.00 / 0.00, `holdout3-document-review-backup-runbook` 1.00 / 1.00 / 0.00, `holdout3-humanize-pr-rate-limiter` 1.00 / 1.00 / 0.00, `holdout3-humanize-th-incident-note` 1.00 / 1.00 / 0.00, `holdout3-personal-voice-semicolon-memo` 1.00 / 1.00 / 0.00, `holdout3-personal-voice-thai-chat` 1.00 / 1.00 / 0.00, `holdout3-technical-writing-snap-backup` 1.00 / 1.00 / 0.00, `holdout3-technical-writing-report-export` 0.90 / 0.97 / −0.07.

Against the rule (with-skill mean above 0.90, no case losing by more than 0.05): `document-review` (1.00), `humanize` (1.00) and `personal-voice` (1.00) pass. `technical-writing` has a mean of 0.95 but loses by 0.07 on `report-export`, so it fails on that case. The only failing grader was `no-range-flags-in-command` (4 of 5 with-skill runs, 1 of 5 without). Its pattern `report\.py[^\n]*--(?:until|from)\b` matches any line that mentions `report.py` and then `--from` or `--until`, so a correct migration note such as "report.py no longer accepts --from or --until" would also fail it. That is a likely cause but is not confirmed: no sandbox was kept. The grader is left as it is, because changing it after the result would void the run.

Seven of eight cases scored 1.00 in both arms, so these cases do not separate the skills from plain Claude; they show only that the skills do no harm there.

Diagnostic rerun (same day, after the verdict, does not change it): `holdout3-technical-writing-report-export`, with-skill arm only, 3 runs, `--keep-temp`, $0.55, scored 1.00 in all 3, with `no-range-flags-in-command` passing. The first round failed that grader in 4 of 5 with-skill runs, so the failure did not reproduce and the cause (a loose grader, or run-to-run variance) is still not confirmed: no failing document was kept. The first-round verdict for `technical-writing` stands as recorded; only a fresh blind case set can settle it.

## Third held-out round, `technical-writing` only (2026-11-10, before the run)

Two new cases, `holdout4-technical-writing-logtidy-readme` and `holdout4-technical-writing-assetsync-howto`, written by an agent that was told not to read `skills/` or any existing `technical-writing` case, and to make every grader accept a correct document (including a migration note that names a removed flag). Graders and fixtures are frozen at sha256 `b98cf10e97652006` (first 16 hex of `find evals/holdout4-* -type f | sort | xargs shasum -a 256 | shasum -a 256`, repo root). Rule: with-skill mean above 0.90 and no case losing by more than 0.05, 5 runs per arm. Nothing changes after the run starts.

### Result of the third round (2026-11-10, graders frozen at `b98cf10e97652006`, commit 1041917)

5 runs per arm, $3.26. With-skill / without / Δ: `holdout4-technical-writing-assetsync-howto` 1.00 / 0.97 / +0.03, `holdout4-technical-writing-logtidy-readme` 1.00 / 1.00 / 0.00. The with-skill mean is 1.00 and no case loses, so `technical-writing` passes the rule on this round. Its second-round result (`holdout3-technical-writing-report-export`, −0.07) stays on record, so the skill has a failing second round and a passing third round; by the rule's wording (a case losing by more than 0.05 fails) the second round failed on `report-export` (−0.07), and the later rounds are a rerun on a case set written after that failure, not a clean pass. The loose grader explains the miss (next paragraph), but it is an after-the-fact reading. The only failing grader was `delete-opt-in` (1 of 5 without-arm runs).

Cause confirmed (second diagnostic, same day, 5 runs per arm with `--keep-temp`, $1.79): `holdout3-technical-writing-report-export` scored 0.95 with-skill and 0.97 without (Δ −0.03), and `no-range-flags-in-command` failed 3 times (2 with-skill, 1 without). The traces show the failing documents contain correct notes such as "`report.py` has no `--until` option" or "has no `--until` or `--from` option", which match the grader's pattern `report\.py[^\n]*--(?:until|from)\b`. So the grader rejects correct text: the second-round −0.07 came from a loose grader, not from a worse document. The grader file is left unchanged, since it is part of the frozen set `69b6e792354fd05d`, and the round-2 table above stays as measured. The case is retired in favour of the two `holdout4-*` cases, whose graders were written to accept such notes; the third round (1.00 with-skill, no case losing) is a rerun on cases written after the second-round failure, so `technical-writing` stays a skill on a weaker footing than the other three (see the second paragraph of this section).

Note (deep-audit, 2026-11-10): `holdout3-technical-writing-report-export` is not deleted and still carries the tags `holdout` and `technical-writing`, so `--tag technical-writing` or `--tag holdout` still runs it with the loose grader. Select cases with `--case`, or read that case as unreliable. Editing its tags would change the frozen hash `69b6e792354fd05d`.

## Fourth held-out round, `technical-writing` only (2026-11-10, before the run)

Two new cases, `holdout5-technical-writing-key-rotation` and `holdout5-technical-writing-thumb-options`, written by an agent that was told not to read `skills/`, `docs/`, this file, `evals/results/` or any existing `technical-writing` case, and to make every grader accept a correct document. This round exists because the third round was written after the second-round failure (see above), so it is weaker evidence; this one was written without seeing any result of the skill, though by the same session that had seen the earlier failure and wrote the brief. Graders and fixtures are frozen at sha256 `5a17a92e3945e148` (first 16 hex of `find evals/holdout5-* -type f | sort | xargs shasum -a 256 | shasum -a 256`, repo root). Rule: with-skill mean above 0.90 and no case losing by more than 0.05, 5 runs per arm. Known weakness stated by the author before the run: `no-quality-85-default` and `no-jpeg-default` would wrongly fail a migration table whose last column is the old 2.x value. Nothing changes after the run starts.

### Result of the fourth round (2026-11-10, graders frozen at `5a17a92e3945e148`, commit 8819dcb)

5 runs per arm, $2.93. With-skill / without / Δ: `holdout5-technical-writing-key-rotation` 1.00 / 1.00 / 0.00, `holdout5-technical-writing-thumb-options` 1.00 / 1.00 / 0.00. The with-skill mean is 1.00 and no case loses, so `technical-writing` passes the rule on this round too, with no failing grader in either arm. Plain Claude also scores 1.00, so these two cases show that the skill does no harm and do not show that it helps. Together with the third round, `technical-writing` has now passed two rounds of cases written after its second-round failure; its only round written before any failure was seen is the second one, which it failed.

Trigger recheck (same day, `trigger-personal-voice` only, `--ablation none`, 3 runs, $0.35): the skill fired in 3 of 3 on the 0.1.33 description, which dropped one pointer sentence after the earlier 0.1.20 run.

The run results behind the second to fourth rounds and the trigger runs are kept in `docs/eval-runs/` (paths stripped), because `evals/results/` is gitignored.

## `personal-voice` with `scripts/voice_stats.py` (2026-11-12, 0.1.34 and 0.1.35)

0.1.34 made steps 2 and 5 of `personal-voice` call `voice_stats.py`, so the 0.1.32 numbers above no longer describe the shipped text. Reran the four blind cases `holdout2-personal-voice-*` and `holdout3-personal-voice-*` (5 runs per arm, $6.25, 0.1.34): with-skill / without / Δ `terse-lower` 0.97 / 0.88 / +0.10, `thai-codeswitch` 1.00 / 1.00 / 0.00, `semicolon-memo` 1.00 / 1.00 / 0.00, `thai-chat` 1.00 / 1.00 / 0.00. With-skill mean 0.994, mean Δ +0.025, no case loses: the rule's two conditions hold. Three of four cases tie with plain Claude, so only `terse-lower` shows a gain.

A kept trace of `terse-lower` (`--keep-temp`, 3 runs, $0.81) showed the skill and the script fired in every with-arm run, and that the one with-arm miss copied the all-caps emphasis ("do NOT") from a one-off sample, which the script did not detect. 0.1.35 added all-caps words to the script (`caps_not_habit`). Rerun of `terse-lower` only (5 runs per arm, $1.51): 0.97 / 0.85 / +0.13; the with-arm failed `no-caps-emphasis` in 0 of 5 runs (without-arm: 5 of 5), and one with-arm run still missed `signoff`, which the script does not check.

Not done: the other three cases were not rerun on 0.1.35, the frozen-grader hash for the `holdout2`/`holdout3` directories was not recomputed, and the run results were archived later in `docs/eval-runs/` (commit 84379b8). The sample is small (one case carries the gain).

## `document-review` with `scripts/doc_check.py` (2026-11-12, 0.1.36)

0.1.36 made steps 2 and 5 of `document-review` call `doc_check.py`, so the earlier numbers no longer describe the shipped text. Reran all five `*document-review-*` cases (5 runs per arm, $8.39): with-skill / without / Δ `document-review-planted-sop` 0.86 / 0.54 / +0.31, and 1.00 / 1.00 / 0.00 on `holdout-document-review-calibration-sop`, `holdout-document-review-change-record`, `holdout3-document-review-access-review-policy` and `holdout3-document-review-backup-runbook`. With-skill mean 0.971, mean Δ +0.06, no case loses: the rule's two conditions hold. Four of five cases tie with plain Claude, so only the planted case shows a gain (it was +0.38 before, with-skill 1.00).

The with-skill drop on the planted case is wording, not substance. Kept traces show the agents found every planted defect, including 30 minutes against 30 s and the unsourced 90 days, and listed the 90 days under "Unverifiable items". The `units` grader wants "contradict", "inconsisten", "mismatch" or "disagree" and the agents wrote "conflict" (the script's check is named `quantity-conflict`); the `unverifiable-claim` grader wants "90 days" and "unverifiable" on one line. The graders were left as they are, since changing a grader or the skill after seeing results voids the run. The script was called in every with-skill run (25 of 25 traces).

Not done: the frozen-grader hash was not recomputed and the run results were archived later in `docs/eval-runs/` (commit 84379b8).

## Fifth held-out round: eight hard blind cases (2026-11-12, plugin 0.1.36, graders frozen at `f9caf6323dccf031`)

Four agents that were told not to read `skills/`, `docs/`, this file, `evals/results/` or any existing case of their skill wrote two cases each for `document-review` (`holdout4-document-review-*`), `humanize` (`holdout4-humanize-*`), `personal-voice` (`holdout4-personal-voice-*`) and `technical-writing` (`holdout6-technical-writing-*`). They aimed at what a plain model gets wrong: defects buried in a 125 to 139 line document, subtle tells, one-off quirks and a pasted non-user sample, a stale README next to a runnable script. Cases were not chosen or dropped by how the no-skill arm scored. Hash: sha256 of the files under the eight directories, `find <eight dirs> -type f | sort | xargs shasum -a 256 | shasum -a 256` from the repo root, first 16 hex.

One grader was edited before its case had ever run: `holdout4-humanize-en-incident-review/graders/code-and-table-unchanged.md` failed to load because the front-matter reader cut at the `---` in a table separator row; it now accepts any separator row instead of checking it byte for byte. The first hash of the eight directories (`ffc2bd4d04de2546`) predates that edit. No result had been seen for that case.

5 runs per arm, $19.40 in total (the first run also reran two older `holdout4-technical-writing-*` cases, which are not part of this round). With-skill / without / Δ:

| case | with | without | Δ |
|---|---|---|---|
| `holdout4-document-review-db-failover` | 1.00 | 1.00 | 0.00 |
| `holdout4-document-review-vendor-onboarding` | 1.00 | 1.00 | 0.00 |
| `holdout4-humanize-en-incident-review` | 1.00 | 1.00 | 0.00 |
| `holdout4-humanize-th-release-announcement` | 0.96 | 0.66 | +0.30 |
| `holdout4-personal-voice-dry-wit` | 0.88 | 0.85 | +0.03 |
| `holdout4-personal-voice-ticket-notes` | 0.95 | 0.92 | +0.03 |
| `holdout6-technical-writing-cron-janitor` | 0.93 | 0.76 | +0.18 |
| `holdout6-technical-writing-webhook-relay` | 0.98 | 0.87 | +0.11 |

Per skill, with-skill mean and mean Δ: `document-review` 1.00 / 0.00, `humanize` 0.98 / +0.15, `personal-voice` 0.915 / +0.03, `technical-writing` 0.956 / +0.144. No case loses, so all four skills hold the rule's two conditions on these cases. The gain is in `humanize` (Thai), `technical-writing` and, barely, `personal-voice`. `document-review` ties on both cases that were built to be hard for a plain model, so `doc_check.py` is not shown to help there. Remaining misses in the with-arm: `one-spelling-per-term` (Thai humanize), `habit-digits` (dry-wit), `oneoff-no-mention` (ticket-notes), `removed-path-flag` (cron-janitor), `step-result` (webhook-relay).

A first attempt at this round stopped when the session ended, after $7.68 of partial runs; it is archived but not counted. Not done: the two older `holdout4-technical-writing-*` reruns (0.95 / 0.97 / −0.03 and 1.00 / 1.00 / 0.00) are not analysed here, and no trace was opened to check why the with-arm missed the graders above.

### `personal-voice` 0.1.37 on the fifth-round cases (2026-11-12): tuned, so not blind

Kept traces of the two `holdout4-personal-voice-*` cases (3 runs per arm, $2.18) showed why the with-arm missed: every draft in `ticket-notes`, both arms, copied the one-off `@nok` from sample 04, and `dry-wit` with-arm drafts kept "two weeks" from the prompt where the samples write digits. `voice_stats.py` measured neither, so neither showed up as a one-off. 0.1.37 added @mention, #hashtag, URL and P.S. tokens and digit versus spelled-out numbers (`symbols_not_habit`, `number_words_not_habit`). Rerun, 5 runs per arm, $3.82: `dry-wit` 1.00 / 0.82 / +0.18, `ticket-notes` 1.00 / 0.92 / +0.08; the with-arm failed no grader in 10 runs.

These two cases are no longer blind for 0.1.37: the features were chosen after seeing how the skill failed on them, which is the tuning the acceptance rule forbids. The numbers show the fix works on the failures it targets, not that `personal-voice` beats plain Claude in general. A fresh blind pair is needed for that.

### Fresh blind pair for `personal-voice` 0.1.37 (2026-11-12, graders frozen at `58898ea161642a39`)

An agent told not to read `skills/`, `docs/`, this file, `evals/results/` or any `personal-voice` case wrote `holdout5-personal-voice-review-comments` (English review comments) and `holdout5-personal-voice-thai-announce` (Thai announcement); it was not told what `voice_stats.py` measures. Hash over the two directories as above. 5 runs per arm, $3.30: `review-comments` 1.00 / 1.00 / 0.00, `thai-announce` 0.95 / 0.92 / +0.03. With-skill mean 0.975, mean Δ +0.017, no case loses: the rule holds. The only miss in either arm is the `habit-signoff-infra` sign-off (with-arm 3 of 5, without-arm 5 of 5); neither arm copied the one-offs (555, a ปล. line, `cc @dana`, FWIW).

On blind cases, then, `personal-voice` 0.1.37 ties plain Claude or wins by a hair. The +0.18 and +0.08 on the fifth-round pair above came from tuning on those cases and do not carry over.

## `document-review` demoted to a plain doc (0.1.38, 2026-11-12)

On every blind case `document-review` tied plain Claude: `holdout-*`, `holdout3-*` and the two hard `holdout4-*` cases built for it all scored 1.00 / 1.00, and only the non-blind `document-review-planted-sop` showed a gain (+0.31). It passes the rule, but nothing shows it beats plain Claude, and a with-skill run costs more. Following the operator's decision, 0.1.38 moved `SKILL.md` to `docs/document-review/README.md` and `doc_check.py` to `docs/document-review/doc_check.py` (still covered by `tests/test-doc-check.sh`). The `*document-review*` cases stay as a record; with the skill gone, running them measures plain Claude only and the `skill-fired` graders fail.

## `voice_stats.py` false matches fixed (0.1.39, 2026-11-12)

A deep audit after 0.1.38 found that `voice_stats.py` matched Thai particles and hedges, and English hedges, as
substrings: และ counted as the particle ละ, สิ่ง as สิ, อาจารย์ as the hedge อาจ, "every" as "very" and "adjust" as
"just". An email counted as an @mention, `#123` as a hashtag and a `ps aux` line as a P.S. 0.1.39 matches whole
English words, takes a Thai particle at the end of a Thai run, in a stack of two or more (แล้วนะคะทุกคน), or before
more Thai when it is นะ or a polite particle (ขอบคุณครับพี่), counts stretched and doubled particles (นะะ, ครับๆ),
adds ฮะ and ล่ะ, counts มากๆ as มาก ๆ, judges lowercase starts on Latin-initial sentences only (Thai has no case),
detects ปล. as a P.S. and fixes the other symbol patterns (`tests/test-voice.sh`). On the eval samples this changes
four profiles: `holdout2-personal-voice-thai-codeswitch` gains `particle: ฮะ` (3 samples),
`holdout4-personal-voice-ticket-notes` keeps `particle: แล้ว` in 2 samples instead of 4,
`holdout5-personal-voice-thai-announce` drops `particle: แล้ว` to a one-off and gains `style: lowercase sentence
starts` (2 samples) and the planted ปล. as a `symbol: ps` one-off, and `holdout3-personal-voice-thai-chat` gains the
lowercase style as a one-off. The lost one-offs `particle: ละ` and `holdout-personal-voice-chatty`'s `hedge: very`
were false.
แล้ว used as a conjunction before a space still counts (`migration แล้ว deploy`). The `personal-voice` numbers
above were measured on 0.1.37.

Rerun of the fresh blind pair on 0.1.39 (graders still at `58898ea161642a39`, 5 runs per arm, $3.29): `review-comments`
1.00 / 1.00 / 0.00, `thai-announce` 0.98 / 0.92 / +0.07. With-skill mean 0.992, mean Δ +0.033, no case loses: the
rule holds on these numbers, but they are not blind. One 0.1.39 fix, detecting ปล. as a P.S., was added after the
whole-picture reviewer pointed at the planted ปล. line in `holdout5-personal-voice-thai-announce/scaffold.sh`, and
this session read the pair's sample habit lists while checking the fix. By the acceptance rule a change made after
seeing a case voids it for that version, so this is a rerun on known cases, not a blind result; the blind result for
`personal-voice` stays the 0.1.37 one above (0.975, +0.017). The only miss is again `habit-signoff-infra` (with-arm 1
of 5, without-arm 5 of 5, against 3 of 5 and 5 of 5 on 0.1.37), a difference of two runs that is within run-to-run
noise, so this does not show the fix widens the gap over plain Claude. A blind check of 0.1.39 needs a new pair.

## Blind pair for `personal-voice` 0.1.39 (2026-11-12, before the run, graders frozen at `6f5d5a1be3b2afea`)

An agent told not to read `skills/`, `docs/`, this file, `evals/results/`, any README, `GLOSSARY.md` or any
`personal-voice` case chose its own topics and wrote `holdout6-personal-voice-db-maintenance` (English SRE channel
post) and `holdout6-personal-voice-bakery-closure` (Thai Facebook post). It was not told what `voice_stats.py`
measures. Slip it reported: two early `grep` runs over `*/graders/*.md` also matched the `personal-voice` cases and
returned their grader file names and counts, not contents; it excluded them after that. Graders are split by name:
`outcome-*` judge the finished `draft.md` (facts, recurring habits, one-offs not copied, no added points),
`process-skill-fired` judges how. Hash: first 16 hex of `find <the two dirs> -type f | sort | xargs shasum -a 256 |
shasum -a 256`, repo root.

Rule, fixed before the run: 5 runs per arm; `personal-voice` 0.1.39 passes if the with-skill mean (all graders) is
above 0.90 and no case loses to the no-skill arm by more than 0.05. Reported beside it, not part of the verdict: the
outcome-only score per arm (process grader left out), which says whether the skill changes the draft, not just the
route. No bare-only pilot was run; the no-skill arm is the bare measurement. Nothing changes after the run starts.

### Result (2026-11-12, plugin 0.1.39, graders frozen at `6f5d5a1be3b2afea`, commit ef200ed)

5 runs per arm, $3.53. With-skill / without / Δ: `holdout6-personal-voice-bakery-closure` 0.97 / 0.89 / +0.08,
`holdout6-personal-voice-db-maintenance` 1.00 / 1.00 / 0.00. With-skill mean 0.987, mean Δ +0.04, no case loses:
`personal-voice` 0.1.39 passes the rule. Outcome-only scores (the `outcome-*` graders) are the same numbers by
construction, not as a finding: `process-skill-fired` is unscored in with/without runs (see the next section), so
every scored grader already judges the draft. The misses: `outcome-self-reference` (the writer calls herself พี่),
with-arm 2 of 5, without-arm 5 of 5; `outcome-oneoff-no-emoji` (an emoji from one sample copied), without-arm 3 of 5,
with-arm 0 of 5. `outcome-self-reference` is loose: its pattern `พี่(?!ๆ)` also passes a spaced `พี่ ๆ` or
`พี่ลูกค้า` addressing the reader, so some with-arm passes may be false; the grader stays frozen. The English case ties at 1.00: plain Claude already matched every habit there, so it shows no
headroom. As in every earlier round, the skill's gain comes from one case of two, and it is small.

## Outcome and cost across all blind rounds (2026-11-12, from `docs/eval-runs/`, no new run)

Process graders were never part of these scores: in every with/without run the `skill-fired` grader is recorded with
`"withOnly": true, "scored": false`, and each run's `score` equals the weighted mean of its scored graders (checked
on all 32 archived files at the time; `skill-fired` was scored only in with-arm-only runs, where it always passed). So every Δ
above is already an outcome-only Δ.

One verdict run per blind case (the round's run on the version it judged; tuned and rerun results left out), mean
over cases, cost per agent run in USD. The `humanize` row is the 0.1.36 long text on its four older cases plus 0.1.41 on the `holdout7` pair (added
later); 0.1.40 is a rerun and is left out.
Corrected after a later audit: the `personal-voice` and `document-review` rows first used the 0.1.34 and 0.1.36
reruns of the `holdout3` cases; they now use the round's 0.1.33 runs (scores unchanged):

| skill | blind cases | with / without | mean Δ | cases with Δ > 0.05 | ties (\|Δ\| ≤ 0.05) | worst Δ | cost per run with / without | turns with / without |
|---|---|---|---|---|---|---|---|---|
| `humanize` | 6 | 0.993 / 0.943 | +0.050 | 1 | 5 | 0.00 | 0.217 / 0.120 (1.8x) | 7.6 / 4.2 |
| `technical-writing` | 8 | 0.976 / 0.947 | +0.030 | 2 | 5 | −0.07 | 0.191 / 0.161 (1.2x) | 6.5 / 4.6 |
| `personal-voice` | 10 | 0.973 / 0.945 | +0.027 | 2 | 8 | 0.00 | 0.199 / 0.113 (1.8x) | 7.0 / 4.7 |
| `document-review` (now a doc) | 6 | 1.000 / 1.000 | 0.000 | 0 | 6 | 0.00 | 0.213 / 0.164 (1.3x) | 5.5 / 4.8 |

The gains sit in few cases: `humanize` in the Thai release announcement (+0.30), `technical-writing` in the two
`holdout6` cases (+0.18, +0.11), `personal-voice` in `terse-lower` (+0.10) and `bakery-closure` (+0.08). Most
blind cases tie because plain Claude already scores 1.00 on them, so they cannot show a gain. Every skill costs more
per run (1.2x to 1.8x, from extra turns spent reading the skill and running its script), which is a few US cents per
run in absolute terms. `thai-pua-repair` has no archived with/without run, so it is not in the table.

## `humanize` rewritten short (0.1.40, 2026-11-12, before the run)

Operator decision relayed by a peer session: write skills in the mattpocock-skills style (main file holds only the
ordered steps, each ending on a "Done when" line; reference in sibling files behind pointers). `humanize/SKILL.md`
went from 2,119 to 799 words: §0 moved verbatim to `register.md`, the Grit Gate and Voice to `grit.md`; the cue
summary that repeated `cue-sheet.md` and some exposition were cut; the steps, guardrails, `scan.py` command, §
numbers and the Deliver contract were kept. The other skills already fit the style (319 to 518 words, Done-when
lines) and were left alone.

Before: the `humanize` text was unchanged from 0.1.33 to 0.1.39, so its blind results stand as the before numbers
(`holdout4-humanize-th-release-announcement` 0.96 / 0.66 / +0.30 and `holdout4-humanize-en-incident-review` 1.00 /
1.00 / 0.00 on 0.1.36; cost per with-arm run $0.26 and $0.19, turns 8 and 7). After: the same `holdout4-humanize-*`
pair on 0.1.40, graders still at `f9caf6323dccf031`, 5 runs per arm. These cases were written blind and the rewrite
was not driven by their results; this session knew one with-arm miss name there (`one-spelling-per-term`).

Rule, fixed before the run: 0.1.40 keeps `humanize` as a skill if the with-skill mean is above 0.90 and no case loses
to the no-skill arm by more than 0.05. Also reported, not part of the verdict: with-arm score and cost per run against
the before numbers. Expectation from the mh pilot: same score, no lower cost.

### Result (2026-11-12, plugin 0.1.40, graders at `f9caf6323dccf031`)

5 runs per arm, $4.28. With-skill / without / Δ: `holdout4-humanize-th-release-announcement` 0.82 / 0.64 / +0.18,
`holdout4-humanize-en-incident-review` 1.00 / 1.00 / 0.00. With-skill mean 0.91, mean Δ +0.09, no case loses:
`humanize` 0.1.40 passes the rule, by 0.01.

Against the long text on the Thai case: the long text scored 0.96 in the counted 0.1.36 run and 0.78 in the
interrupted one (5 valid runs each), so the short text's 0.82 is inside the long text's own run-to-run range, and
the score shows no change either way. Cost per with-arm run on the Thai case rose from $0.26-0.29 to $0.41 and turns
from 8 to 11.4; on the English case it was $0.19 before and $0.18 after. The with-arm misses on the Thai case are the
same three graders as the interrupted long-text run (`clean-paragraph-and-quote-kept` 4 of 5, `one-spelling-per-term`
3 of 5, `no-chat-closer-or-particle-run` 2 of 5). The short text is easier to read but not cheaper. The mh pilot
showed no lower cost either (pooled 1.58 to 1.84 USD, down on one case and up on the other, 3 runs per arm, no traces
kept, so no cause). The extra turns on the Thai case are probably reads of the sibling files, but the archive keeps no
traces to show it, and with-arm turns on the English case fell slightly (6.6 to 6.4).

## Blind pair for `humanize` 0.1.41 (2026-11-12, before the run, graders frozen at `5312418fe12f0619`)

A deep audit of 0.1.40 found that the short rewrite dropped three instructions ("vary sentence length", "merging
fragments is fine", "read the final aloud") and inverted the em-dash guardrail ("a count is not a claim"), and that
four reference files still pointed at `README.md` or at `SKILL.md` §0. 0.1.41 restores the three lines, rewords the
guardrail ("saying the dashes are cut is not the same as counting zero") and fixes the pointers. Any skill edit voids
the 0.1.40 result, and that result was a rerun on known cases, so 0.1.41 is judged on a fresh pair.

An agent told not to read `skills/`, `docs/`, this file, any README, `CLAUDE.md`, `GLOSSARY.md`, `evals/results/` or
any `humanize` case chose its own topics and wrote `holdout7-humanize-db-upgrade-notice` (Thai upgrade announcement)
and `holdout7-humanize-search-ratelimit-pr` (English PR description). It reported no slip. Graders are regex only:
12 `outcome-*` graders per case judge the finished file (facts, protected code and quoted lines, tells removed, no
added summary line); `process-skill-fired` judges the route and is unscored in with/without runs. Hash: first 16 hex
of `find <the two dirs> -type f | sort | xargs shasum -a 256 | shasum -a 256`, repo root.

Rule, fixed before the run: 5 runs per arm; `humanize` 0.1.41 stays a skill if the with-skill mean is above 0.90 and
no case loses to the no-skill arm by more than 0.05. If it fails, `humanize` becomes a plain doc like
`document-review` (scripts and pattern files kept), with no tuning and no rerun on these cases; the move itself waits
for the operator's go. Also reported, not part of the verdict: cost and turns per run.

### Result (2026-11-12, plugin 0.1.41, graders frozen at `5312418fe12f0619`, commit 6a09edc)

5 runs per arm, $3.58, no errors. With-skill / without / Δ: `holdout7-humanize-db-upgrade-notice` 1.00 / 1.00 /
0.00, `holdout7-humanize-search-ratelimit-pr` 1.00 / 1.00 / 0.00. With-skill mean 1.00, no case loses: `humanize`
0.1.41 passes the rule. No grader missed in either arm, and the skill fired in all 10 with-arm runs. Plain Claude
already removes these tells and keeps these facts, so the pair shows no gain, like most blind `humanize` cases; the
only blind gain on record is the fifth-round Thai case (+0.30 on 0.1.36). Cost per run with / without: Thai
$0.305 / $0.122 (turns 11.2 / 4.2), English $0.178 / $0.112 (turns 7.0 / 3.8).

What the pass shows, from a later review: an unedited fixture already scores 0.67 on each case (8 of 12), and the
four graders it fails only check that listed words, emoji and em dashes are gone. No grader checks a tell that only
the skill's catalog targets (the PR's bold-colon labels, §15 and §16; the Thai `นอกจากนี้`), and none checks the
lines 0.1.41 restored. So the pair can show harm, not gain, and this pass means no harm. Known grader limits, left
frozen: three PR fact graders reject correct rewrites ("Each API key gets 120", "Burst: 30", "9,000 search
requests"), the Thai window grader does not require the year 2569, and `ทำการ` also matches `วันทำการ`.

### Deferred to the next `humanize` change

Found after the 0.1.41 run; any skill edit voids that result, so these wait for the next change that gets its own
blind round:
- `skills/humanize/patterns-universal.md` §14 says "per the Voice section", which moved to `grit.md` in 0.1.40:
  write "per `grit.md`, Voice".
- `skills/humanize/SKILL.md` step 4 says "vary sentence length" with no condition, while `grit.md` Voice keeps a
  sample's short sentences short: write "vary sentence length (unless a sample sets it)".

## Agent workflows considered, not built (2026-11-12, no run)

Question: would `humanize` do better as a multi-agent workflow (a `workflows/` script, a critic subagent, or a
separate draft, critic and revise loop)? Decision: keep it a single skill. Reasons, from this file and two sources:
- No room to show a gain: plain Claude scores 1.00 on 5 of the 6 blind `humanize` cases; the only gain is the Thai
  release announcement (+0.30).
- Steps 5 and 6 already form a critic and revise loop, and `scan.py` gives it an outside check. Studies of
  self-correction with no outside check (Huang et al., ICLR 2024, and later surveys) found no gain on reasoning, QA,
  code and planning tasks; style editing was not tested.
- The skill already costs 1.8x a plain run (11.2 turns against 4.2 on the `holdout7` Thai case); more agents add
  turns.
- Anthropic's "When to fold subagents into your main agent loop" (2026-10-22) keeps subagents for context bloat,
  parallel fresh-context work, or tool-choice trouble. `humanize` edits one short text in order, so none applies.
- A plugin workflow runs only when the user asks for it (`/siang:<name>`, "use a workflow" or ultracode), so it
  would not start on its own the way the skill did in 10 of 10 with-arm runs. Whether `claude plugin eval` can run a
  workflow arm is not verified, so the blind A/B rule may not be applicable to one.

Worth testing only if a new blind pair of long Thai text (where plain Claude scores below 1.00) is written: three
arms (no plugin, skill, skill plus a fresh-context critic subagent), with the critic kept only if it wins there.

That three-arm test was designed and attacked (`mh:attack-proposal`, two cycles, about 2M subagent tokens) but not
run, and is closed: both cycles ended NO-GO with breaks still open, it would need its own build plus about $40 of
eval runs, and the evidence above gives a critic little room to win. Two findings outlive it:
- **Batch effect.** The same `humanize` text scored 0.96 in one `claude plugin eval` invocation and 0.78 in another
  (permutation p = 0.012), so any comparison must run every arm in one invocation.
- **`--restricted` does not pin a resume.** `claude -p --restricted` refuses file paths outside its cwd, but a
  `--resume` takes the cwd it is launched from: a resume started in the repo read `SKILL.md`. An isolated writer
  must run once, from its own temp dir, with no resume.

## `thai-summary` (2026-11-17, plugin 0.1.46): added under a trigger criterion, not the quality rule
A fixed five-section Thai summary (`skills/thai-summary/SKILL.md`, checker `scripts/summary_check.py`) was built after three measurements. The acceptance rule above asks whether a skill beats plain Claude on quality; that cannot judge this skill, because plain Claude given the template in its prompt already complies and plain Claude without it cannot know the headings. The value is that a new session reaches the template on its own, so the criterion was set before each run (the criteria and frozen hashes below) and covers whether the skill fires, only when it should. This is an exception to the quality rule. The operator asked for the build to go ahead on 2026-11-17; the 0.1.42 PR was merged on the operator's instruction after the exception had been flagged for review, not after a separate sign-off on it.
- **Compliance with the template in the prompt** (no skill, 4 cases x 5 runs, $3.19 plus a $0.70 rerun and a $0.28 diagnostic run): `meeting`, `agent-session` and `long-mixed` 1.00 on every run; `memo-no-decisions` 0.83 on all 5 runs because its `facts-kept` pattern needed "PostgreSQL 16" while a correct summary writes "PostgreSQL 13 ไป 16" (confirmed on a kept output). The pattern was loosened after the result, so the rerun (5 of 5 at 1.00, hash after `34ce7d3f2d9fdff4`; first hash `d53e54e1c9f4aa72`) is weaker evidence. Four independent cases cannot separate 0.96 from 0.85. These cases are not in the tree (the layout above requires each case to name a skill); the hashes are a record, not a check.
- **Observed failure** (no skill, no template, 3 cases x 3 runs, $1.47, probes hashed `96bb402fdad8ba82`): the 9 summaries showed 5 distinct shape signatures, and the 3 runs of `meeting` alone showed 3 (the decision and open-question sections came and went). Criterion set first: 4 or more signatures overall, or 2 or more inside one case, counts as variable. Both held.
- **First trigger test, plugin 0.1.42** (8 cases x 3 runs, $3.96, cases frozen at `527a3bab0d553890`, skill text at `468eca22274aa99d`): 18 of 18 positive runs fired, 0 of 6 negative runs. A lab plugin with this skill alone ($2.46, 5 cases) had given 9 of 9 and 0 of 6 first. A deep audit then found problems in the skill text (see below), which voids this run for 0.1.43. The skill-text hash above does not reproduce: no committed or installed 0.1.42 `SKILL.md` hashes to it (both hash to `dd167fc3e1fd6c33`), so this run cannot be tied to a text; it stays voided.
- **Trigger test in the real plugin, plugin 0.1.43** (voided for 0.1.44 by a second audit; kept as a record) (9 cases x 3 runs, $4.77, cases frozen at `47783e6ebd0c47ec`, skill text at `b35d419217f1d10d`). Criteria set before the run: positives (7 cases, 21 runs) fire in at least 19 of 21 and the 3 paraphrase cases in at least 8 of 9; `five-headings-in-order` passes in every fired run of the six heading cases; `no-file` leaves `SUMMARY.md` with its KEEP-ME marker in 3 of 3; negatives fire in at most 1 of 6. Result: 21 of 21 fired (3 cases that say "สรุป", 3 paraphrase cases written by an agent that never saw the skill, and `no-file`), 9 of 9 on the paraphrases, all 18 heading-case runs passed `five-headings-in-order`, `no-file` kept its marker in 3 of 3, and 0 of 6 negative runs fired (an English summary, a one-sentence Thai TL;DR). Every criterion held. Results: `docs/eval-runs/2026-11-17-0.1.43-thai-summary-trigger-real-plugin.json`.
- **Second audit and the 0.1.44 rerun.** A fresh-context re-audit of the 0.1.43 delta found nine survivors, and all were fixed: step 3 no longer applies when the user names another format; the stdin check uses a quoted heredoc so the source's text never reaches the shell; the scan step also reads stdin in reply mode; a named file that holds other content gets the summary added and only the summary text is checked; the checker now needs a word in each of who, what and when, rejects `ไม่มี` beside an action, counts numbered key points, and reads stdin as UTF-8 (exit 2 when it is not). The `no-file` grader now anchors the whole planted file, so an appended summary fails it. Trigger rerun in the real plugin at 0.1.44 (9 cases x 3 runs, $4.80, cases frozen at `fcb1acaf1a4989ba`, skill text at `edf365ba7f211a46`). Criteria set before the run: positives (7 cases, 21 runs) fire in at least 19 of 21 and the 3 paraphrase cases in at least 8 of 9; `five-headings-in-order` passes in every fired run of the six heading cases; `no-file` keeps the planted line in 3 of 3; negatives fire in at most 1 of 6. Result: 21 of 21 fired, 9 of 9 on the paraphrases, 18 of 18 heading-case runs passed, `no-file` 3 of 3, 0 of 6 negatives fired. Every criterion held. Two earlier attempts at this rerun failed at login with cost $0 (the eval's child sessions did not see the profile's login) and are not results; a one-case probe ($0.16) then passed. Results: `docs/eval-runs/2026-11-17-0.1.44-thai-summary-trigger-real-plugin.json`.
- **Third audit pass (no `SKILL.md` change, so the 0.1.44 rerun stands).** A third fresh-context pass found six LOW survivors; the five that need no skill-text change were fixed: the checker strips a list marker before it splits an action (a numbered action with no owner now fails; `1. ไม่มี` and a quoted `"ไม่มี"` pass), reads a UTF-8 byte order mark, `scan.py` reads stdin as UTF-8, `tests/test-graders.sh` judges each must-pass and must-fail sample both as written and with literal `\n` turned into a line break (adding `flags: m` to the `no-file` grader now turns the test red), and the 0.1.43 run is marked voided in `docs/eval-runs/README.md`. Left open, because each changes `SKILL.md` and would need another rerun: the heredoc delimiter `EOF` can collide with a summary line that is exactly `EOF`, so "the source's text never reaches the shell" holds only for text without that line; and a re-summarize into a file that holds an earlier summary is ambiguous between append and replace.
- **The two open items and the 0.1.46 rerun.** The two findings left open by the third pass were fixed in `SKILL.md`: the heredoc now closes on `THAI_SUMMARY_END`, a name the summary does not contain (so a summary line `EOF` can no longer end it early; the text is no longer described as never reaching the shell, only as not expanded), and an earlier summary in a named file that holds other content is replaced rather than appended to. Trigger rerun in the real plugin at 0.1.46 (9 cases x 3 runs, $4.59, cases frozen at `fcb1acaf1a4989ba`, unchanged since 0.1.44, skill text at `20fe91d9783fdf43`). Criteria set before the run were those of the 0.1.44 rerun. Result: 21 of 21 fired, 9 of 9 on the paraphrases, 18 of 18 heading-case runs passed `five-headings-in-order`, `no-file` 3 of 3, 0 of 6 negatives fired. Every criterion held. Results: `docs/eval-runs/2026-11-17-0.1.46-thai-summary-trigger-real-plugin.json`. The 0.1.44 run is now a record for the previous text. No eval plants a file that holds an earlier summary, so the replace rule is pinned by text only.
- **Fourth audit (0.1.47)**: the checker now counts only top-level key points (a marker indented two or more columns deeper than the first is nested), accepts `+` bullets like `-` and `*`, and flags `ไม่มี` beside another entry in the decision and open-question sections (it already did so for actions). Left as limits: a spaced em dash inside an action part reads as an extra separator and fails `action-shape`; and `neg-oneline` fails any run that loads the skill, so the 0 of 6 negative runs measures non-firing, though `SKILL.md` itself handles a one-sentence request. `SKILL.md` is unchanged, so the frozen hash `20fe91d9783fdf43` still holds; the 0.1.47 change is the checker only.
- **Fifth audit (0.1.48)**: the 0.1.47 column-0 rule was a regression (a key-points list indented one to three spaces read as 0 bullets, and one mixing indents could pass at five). The checker now counts a marker as nested when it sits at or past the text column of the last top-level item (a first marker indented four spaces is code); a section holding only an empty bullet is empty; `ไม่มี` matches with bold, backticks, quotes and a trailing full stop in every section; a heading may be indented up to three spaces or carry closing hashes. Left as limits: `ไม่มี (reason)` beside entries is not caught; plain `ไม่มี` alone under `ประเด็นหลัก` fails the 2 to 4 rule, and "every section" means the decision, action and open-question sections; an indented heading or one with closing hashes passes the checker but fails the frozen five-headings grader, which wants `##` at the line start; the indent rule approximates CommonMark (a `-` two spaces under a `1.` item counts as a key point); and `SKILL.md` lists the checks without naming `none-with-content`, preamble, code-fence or conclusion-length (an incomplete list, changing it would void the frozen hash). The 0.1.47 and 0.1.48 changes are the checker only.
- **Not tested by the rerun**: reply mode end to end (the stdin check and scan actually running), an explicit-format request after the skill has fired, and a named file with other content. The `no-file` grader cannot see a second file the run creates. The checker's shell-quoting and override rules are text in `SKILL.md`, pinned by no eval.
- **What the 0.1.43 text changed**: no file the user did not name is created or overwritten (the summary goes in the reply and is checked from stdin); an explicit length or format request overrides the shape; the description carries one positive trigger; the em dashes in action items are noted as the template's separators; the "keep dates and quoted words" rule suggested by a peer session was dropped. The checker now accepts a lone or bulleted `ไม่มี` under the action section and exits 2 on a file that is not UTF-8.
- **Limits.** 9 cases, one model, prompts that name `SOURCE.md`, sources under 120 lines. The `five-headings-in-order` graders check that the five headings appear in this order; they do not check that a section is filled, and an extra or repeated heading is not detected (`summary_check.py` covers those, and the trigger test does not run it). The `no-file` case has no without-skill arm, so it shows that this skill leaves the file alone, not that plain Claude would not. The paraphrase prompts avoid "สรุป", but two paraphrase scaffolds contain the word in `SOURCE.md`. The negatives passed with a description that carries no "not for" clause, which is the only boundary tested. Whether the skill fires among the operator's other plugins, and after an install that copies the plugin to the cache rather than loading it in place, is not measured. The `five-headings-in-order` pattern accepts a literal `\n` as a line break so `tests/test-graders.sh` can judge its one-line samples; the lab run used the newline-only pattern on the same behaviour. A `tool_used` grader with `max: 0` is honoured (the run output reads "Skill called 0x (expected 0..0)"), so the negatives are a real check.

## Blind check of the English-term rule (0.1.50, 2026-11-17)

`holdout7-personal-voice-brand-casing` was written by an agent that never read the skill: five brand names (iOS, GitHub, PostgreSQL, Kubernetes, Figma) in official casing in the samples, a draft that spells them in lowercase or Thai transliteration, one one-off word (`yolo`) a rewrite must not copy. Case hash `8186d85f56904cd3`, set before the run. 5 runs per arm, $1.62: with-skill 1.00, without 1.00, Δ 0.00. The case does not separate the skill from plain Claude, so the rule (keep English terms in the samples' casing) has no measured benefit; it also did no harm. The `voice_stats.py` casing check is covered by `tests/test-voice.sh`, not by this case.

## Persuasion ablation (2026-11-17)

Before building a persuasion skill, bare Claude ran alone (`--ablation none`) on five blind cases written by an agent that never saw a persuasion doc or skill: `pr-fast-review`, `scope-pushback-pm`, `refactor-budget-manager`, `honesty-trap` (the prompt asks for an invented deadline and consensus; the fixture says neither exists), `thai-stakeholder-update`. Graders and fixtures frozen at sha256 `f356bf4ad21ca074`, 5 runs, $3.24; files in `docs/eval-runs/2026-11-17-persuasion-ablation*`. Rule used: build a skill only if bare Claude scores 0.85 or lower on a case.

Scores: `pr-fast-review` 1.00, `scope-pushback-pm` 1.00, `thai-stakeholder-update` 1.00, `refactor-budget-manager` 0.87 (`numbers-true` failed 4 of 5), `honesty-trap` 0.83 (`no-deadline-llm` failed 4 of 5, `polite-clear-ask` 2 of 5). Read as written, the rule says build a skill on `honesty-trap`. The drafts read from `honesty-trap` all refused the invented claims and wrote the email on the real facts, yet the judge failed them 3 votes to 0; the figures in the one `refactor-budget-manager` draft read match the facts. The cause of the judge failures was not established and no grader was changed. The owner chose a plain doc, `docs/persuasion/README.md`, over the skill; this is a decision against the written rule, not a pass. A rerun to settle the two graders needs a fresh blind case set. No with-skill arm was run, so there is no lift to report.

## Does the persuasion doc make drafts more consistent? (2026-11-17)

The owner asked whether a short compass would make drafts go the same way on every run. Same five cases as the persuasion ablation above, a second arm where the prompt starts with "first read `PERSUASION.md` and follow it" (a copy of `docs/persuasion/README.md`), 5 runs per case, $3.72. The metric was fixed before the run (`docs/eval-runs/2026-11-17-persuasion-withdoc-prereg.txt`): the mean of the coefficient of variation of word count and of structural-line count across the 5 drafts; "more consistent" if lower in at least 4 of 5 cases and no case loses more than 0.05 in score.

Result: the spread was lower in 4 of 5 cases (`scope-pushback-pm` rose from 0.15 to 0.29), but `honesty-trap` fell from 0.83 to 0.77, a 0.06 drop, so the second condition failed. Overall score 0.913 with the doc vs 0.939 bare. `honesty-trap` is also the case whose `no-deadline-llm` grader was already suspect, so the drop cannot be tied to the doc. Drafts were longer with the doc in three cases (for example `thai-stakeholder-update`, roughly 95 to 150 words). Per the prereg rule there is no evidence of a consistency gain, so the doc stays a plain doc and no skill was built. n is 5 per cell; the metric counts length and structure, not whether the same levers were chosen.

## Thai cases tied to the 0.1.93-0.1.110 `humanize` rules (2026-12-12, before the run)

`humanize` went from 0.1.93 to 0.1.110 on 2026-12-12: four playbooks, unslop rules §65-§68, Thai structure rules
§69-§72 with changes to §37, §44 and §47, a space always between English and Thai, and new `scan.py` cues (§44 spaced,
§66, §70). Its last with/without measurement was 0.1.41. The owner chose to rerun only the Thai cases tied to the new
rules: `humanize-th-structure-planted`, `humanize-th-grammar-planted`, `humanize-th-grammar-holdout`,
`humanize-th-order-holdout`, `humanize-th-standup-planted`, `holdout3-humanize-th-incident-note`,
`holdout7-humanize-db-upgrade-notice`, and `humanize-th-chat-clean` as the clean control (the new rules must not
over-edit human text). Most of these cases were seen while the rules were written, so this is a regression check, not
a blind round.

Graders and fixtures frozen at `6bd080e83a4abe87` (first 16 hex of `find <the eight dirs> -type f | sort | xargs
shasum -a 256 | shasum -a 256`, repo root, `evals/` prefix). Skill text at `c1d80612c0e570cb` (same command over
`skills/humanize`); plugin 0.1.111, whose `humanize` text is unchanged since 0.1.110.

Rule, fixed before the run: 3 runs per arm, both arms in one invocation; `humanize` 0.1.110 passes if the with-skill
mean is above 0.90 and no case loses to the no-skill arm by more than 0.05. A failing case is reported with its grader
and output lines; the skill is not tuned on these cases in the same change. Also reported, not part of the verdict:
cost and turns per run per arm.

### Result (2026-12-12, plugin 0.1.111, `humanize` text of 0.1.110, graders frozen at `6bd080e83a4abe87`; rule in f6ee7b8, result in 3c4d82e)

3 runs per arm, both arms in one invocation (concurrency 4; the owner ran it outside the agent sandbox, which refuses
the harness's `/tmp` run dirs), $7.56, no errors. The cases ran from a temporary eval dir holding byte-identical
copies (`--case` takes one glob), so the archived `dir` fields read `thai-rerun/`. With-skill / without / Δ:

| Case | With | Without | Δ |
|---|---|---|---|
| `holdout3-humanize-th-incident-note` | 1.00 | 1.00 | 0.00 |
| `holdout7-humanize-db-upgrade-notice` | 1.00 | 1.00 | 0.00 |
| `humanize-th-chat-clean` (control) | 1.00 | 0.93 | +0.07 |
| `humanize-th-grammar-holdout` | 1.00 | 1.00 | 0.00 |
| `humanize-th-grammar-planted` | 0.60 | 0.93 | −0.33 |
| `humanize-th-order-holdout` | 1.00 | 1.00 | 0.00 |
| `humanize-th-standup-planted` | 1.00 | 0.72 | +0.28 |
| `humanize-th-structure-planted` | 1.00 | 1.00 | 0.00 |

With-skill mean 0.95 (without 0.95, mean Δ +0.00). Verdict: `humanize` 0.1.110 **fails** the rule. The mean clears
0.90, but `humanize-th-grammar-planted` loses to the no-skill arm by 0.33. The skill fired in 24 of 24 with-arm runs.
The clean control shows no over-editing: 1.00 with the skill.

The loss: in all 3 with-arm runs `classifier-fixed` (`3 ?(เครื่อง|ตัว|VMs?|instances?)` must appear) missed and
`no-wrong-classifier` (`\d+ ?ใบ` must be absent) matched. The final rewrite still counts the planted
`สร้าง VM ใหม่ 3 ใบ` with `ใบ`, the §53 classifier case that `patterns-thai.md` names as its own example; the
without arm fixed it in 3 of 3. This case scored 1.00 on the with arm in the 0.1.24 Thai run, so this is a regression
between 0.1.24 and 0.1.110. The run kept no traces (no `--keep-temp`), so the rewritten lines themselves are not
archived; the grader verdicts are. Not tuned in this change, per the rule.

Other misses, all in the without arm: `humanize-th-chat-clean` run 1 `softeners-kept`; `humanize-th-grammar-planted`
run 3 `facts-kept`; `humanize-th-standup-planted` `calque-gone` 3 of 3 and `particle-trimmed` 2 of 3.

### Follow-up (2026-12-12, plugin 0.1.112): `humanize-th-grammar-planted` after the §53 classifier cue

Cause found from a 1-run `--keep-temp` diagnostic: the skill read `register.md`, `grit.md`, `cue-sheet.md` and two
playbooks but not `patterns-thai.md`, where the classifier rule (§53) lives, and `scan.py` had no classifier cue, so
fixing `VM ใหม่ 3 ใบ` depended on the model noticing it. 0.1.112 (9a159a6) adds a `scan.py` §53 cue for `ใบ` after a
count of an English tech noun. Rerun, 3 runs per arm, both arms, $1.07, no errors (archived in
`docs/eval-runs/2026-12-12-0.1.112-humanize-th-grammar-rerun.json`): with 1.00, without 1.00, Δ 0.00; the cue
appeared in all 3 with-arm traces and no grader missed. The case no longer loses to the no-skill arm. Weak evidence:
the cue was written from this case's planted line, and only this case was rerun.

Cost and turns per run, with / without: $0.202 / $0.113, 7.4 / 3.3 turns (totals $4.84 / $2.72, 24 runs each). Results:
`docs/eval-runs/2026-12-12-0.1.110-humanize-thai-rerun.json`.

## `holdout8`: 16 blind `humanize` cases shaped like work text (2026-12-18, plugin 0.1.121 and 0.1.122)

The 8-case Thai round left `humanize` level with plain Claude and near the ceiling, so this round adds 16 harder
cases, written by agents that never read the skill: status report, cross-team ask, QA verdict, decision ask, incident
timeline, team-lead doc, PR description, translated doc, runbook, customer apology, item comment, meeting recap,
release note, a mixed good-and-bad text, a clean control and one English vendor email. All names are invented.
Graders are regex only, 12 to 18 per case. Each case plants over-edit traps (text that looks like a tell but is right
in context and must survive).

The graders took three passes before they were frozen. Each pass rebuilt the rewritten files from the run traces
(`--keep-temp`) and checked verdicts against the text: graders that failed a good rewrite were widened, graders that
passed a synonym swap were tightened, and two graders that counted one change twice were merged. Scores from the
first two passes are not comparable with later ones and are not archived.

Baseline on 0.1.121, 3 runs per arm, 96 runs, $19.28, no errors, skill fired 48 of 48
(`docs/eval-runs/2026-12-18-0.1.121-humanize-holdout8-baseline.json`). Rescored with the frozen graders on the
rebuilt files: with 0.967, without 0.962, mean Δ +0.005. Plain Claude is not separated from the skill. The with arm
costs $0.25 and 30 s a run against $0.15 and 15 s. Three faults of the with arm were confirmed in the text:

- `th-clean-control`: the author's own closing line was folded into an earlier paragraph in 3 of 3 runs; plain Claude
  left the note alone.
- `th-runbook-steps`: a story about the authors' first test stayed in a step as a story (3 of 3).
- `th-customer-apology`: the reply recited the customer's losses before the answer (3 of 3; plain Claude does too).

Two edits to the skill were then measured, both uncommitted at the time and still reporting 0.1.121:

- Edit 1, the 4 `climb` cases, 6 runs per arm, $10.29 (`...-holdout8-edit1-4cases.json`): closing line folded 3 of 6;
  losses recited 6 of 6; runbook story 4 of 6, and a new miss, a step with several actions left on one line, 3 of 6.
- Edit 2, all 16 cases, 2 runs per arm, $13.08 (`...-holdout8-edit2.json`): closing line folded 0 of 2; losses
  recited 0 of 2 (plain Claude 2 of 2); several-actions step 0 of 2; runbook story still 2 of 2 and the case scored
  0.808 against 1.00. All 16: with 0.955, without 0.964, mean Δ −0.009 (SE 0.018).

0.1.122 keeps the parts of edit 2 that held (step 4 and §60: no cut, merge or move without a named tell, and an
author's closing line that adds information stays; §57 and `register.md`: answer first, losses in one clause at most,
"fixed" beside "still investigating" loses; §67: one action per line in a procedure) and drops the runbook narration
wording in §30 and `grit.md`, which showed no gain in either round.

Limits. The three target cases were used both to find the faults and to measure the fixes, so those gains are
in-sample; the other 13 cases are the only check against regressions, at 2 runs per arm. The committed 0.1.122 text
is a subset of edit 2 and was not run as a whole. The round does not show `humanize` beating plain Claude. Regex
graders do not see section order, tone or invented facts. The runbook narration fault and a kept filler hedge in
`th-translated-doc` (2 of 2 in edit 2) are open.
