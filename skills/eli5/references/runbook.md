# eli5 Runbook

`<page>` is the HTML file, as an absolute path. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`.

## R1. Make, check and show the page

1. Pick the place: `printenv ORCA_CHAT_SCRATCH_DIR`. A path: write the page there with a new name, by the rules of `orca-native-chat:orca-chat-visuals`. No output: write it to the current directory.
2. Look for outside fetches: `grep -nE '(src|href)="https?:|url\(["'"'"']?https?:|@import' <page>`.
3. Look at it: `orca browser tab create --url file://<page>`, `orca browser full-screenshot`, open the PNG it names, then `orca browser tab close --index <n>` with `<n>` from `orca browser tab list`.
4. Show it: the visual line of `orca-native-chat:orca-chat-visuals` in an Orca chat, else the full path.

- **Expect:** item 2 prints nothing and exits 1. Item 3 prints `Screenshot saved to <png>`.
- **Check:** in the PNG, no label is cut or covers another, and Thai marks sit above and below their letters.
- **If it fails:**
  - No topic after `/eli5`: ask for one in a single line.
  - Chrome from the command line fails with `Failed to create a ProcessSingleton`: a command sandbox blocks it; use item 3.
  - No Orca: say the page was not looked at.
- **Tested:** 2026-12-26, items 1 to 3 on a small local page with Thai text. **Not run:** item 4 and the skill itself.
