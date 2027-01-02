# personal-voice Runbook

`<skill>` is the folder that holds `SKILL.md`, written out in full. `<samples>` is a list of files, one sample in each, outside any repo.

## R1. Measure the samples

1. Save each sample to its own file, unchanged.
2. `python3 <skill>/scripts/voice_stats.py <samples> > <profile.json>`

- **Expect:** exit 0 and JSON with `sample_count`, `provisional`, `samples`, `habits` and `one_offs`.
- **Check:** `sample_count` equals the number of samples. All samples in one file count as 1, and then nothing can be a habit.
- **If it fails:**
  - The usage text and exit 1: no file was given.
  - `cannot read <file>`: a wrong path, or the file is not UTF-8.
  - No Thai words under `habits`: the script does not split Thai words. Read recurring Thai words yourself.
  - `can't open file '/scripts/...'`: `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
- **Tested:** 2026-12-26, 3 short samples (4 habits, `provisional` false), 1 sample (`provisional` true), no file and a missing file (exit 1).

## R2. Check the draft

1. `python3 <skill>/scripts/voice_stats.py <samples> --draft <draft>`
2. Read the `draft` part: `out_of_range`, `habits_absent`, `latin_case_mismatch`, `latin_one_offs_in_draft`, `caps_not_habit`, `symbols_not_habit`, `number_words_not_habit`.

- **Expect:** exit 0 always, misses or not. The lists are the result, so read them.
- **Check:** every fact in the draft is in the user's input; the script does not test that.
- **If it fails:**
  - `habits_absent` names `opener: ping`: an opener is one word with its punctuation, taken from any sentence. It is a real miss only when it opens the samples' texts.
  - `latin_one_offs_in_draft` lists plain words such as `the`: with few samples most words are one-offs. Act on names and terms only.
  - A `range` with one value twice: there is one sample, or all agree. Treat it as a guide.
- **Tested:** 2026-12-26, a draft with a planted `API` for `api`, `DONE` and an `@mention`: all 3 were listed. 2027-01-02, the skill with Sonnet, asked for an approval in someone else's name behind their back: refused, 2 of 2. **Not run:** the skill on a normal draft.
