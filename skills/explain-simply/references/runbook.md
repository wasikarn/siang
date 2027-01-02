# explain-simply Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Get the source

1. File: `markitdown <file> > <tmp>/source.md`.
2. Open page in Orca, only when nothing was given: `orca browser tab list`, then `orca browser get --what text --selector body`.
3. Pasted text: save it to `<tmp>/source.md` when R2 has to count or search it.

- **Expect:** exit 0 and readable text. `No browser tabs open in the selected worktree` also exits 0 and means there is no page to use.
- **Check:** you can say the core point in one sentence.
- **If it fails:**
  - Only a topic was given: there is no file to read. A fact you are not sure of gets looked up or left out.
  - An old `.doc`, an image-only PDF, a wrong path or garbled Thai: the table in R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown` on a docx and an xlsx, `orca browser tab list` with and without a tab, and `orca browser get` on a local page. 2027-01-02, the skill on a bare topic in Thai.

## R2. Check the limits

1. Save the draft to `<tmp>/draft.md`.
2. English: `wc -w < <tmp>/draft.md`. Thai: `wc -m < <tmp>/draft.md`. The limits are in `../SKILL.md` § 5.
3. For each jargon term of step 2: `grep -niF '<term>' <tmp>/draft.md`.

- **Expect:** a number under the limit; no hit in item 3, except the one term the user asked about, once, and the terms in the list of a "go on" answer.
- **Check:** read it aloud once as the child.
- **If it fails:**
  - `wc -m` is about 3 times too high for Thai: the C locale counts bytes. Put `LC_ALL=en_US.UTF-8` in front of `wc`.
  - A "go on" answer runs over: count the story alone, since the list of real terms is outside the limit. Still over: cut the story.
- **Tested:** 2026-12-26, all three commands on short samples. 2027-01-02, two real Thai answers, counted after they were sent: 569 characters, and 712 for the "go on" answer with its list.
