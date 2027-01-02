# whats-in-this Runbook

`<tmp>` is a new folder from `mktemp -d`; delete it at the end. `orca` means `"${ORCA_CLI_COMMAND:-orca}"`. `<out>` is the folder the user named, or the current one.

## R1. Get the ingredient list

1. File: `markitdown <file> > <tmp>/list.md`. Photo: open it with your image reader. Name only: web search, then the brand's page.
2. Write one ingredient per line to `<tmp>/ingredients.txt`, spelled as on the source.

- **Expect:** the line count matches the source: `wc -l < <tmp>/ingredients.txt`.
- **Check:** read the label a second time against the file. Keep the label's order.
- **If it fails:** no text from a PDF: it is an image, see R1 of `../../summarize-as-text/references/runbook.md`.
- **Tested:** 2026-12-26, `markitdown`. **Not run:** a label photo or a web lookup.

## R2. Render and check the image

1. Check the page holds every ingredient. No output means none is missing:
   `while IFS= read -r i; do grep -qF -- "$i" <out>/page.html || echo "missing: $i"; done < <tmp>/ingredients.txt`
2. Render with the headless Chrome command of `../SKILL.md` § 4.
3. Open the PNG and look at all of it.

- **Expect:** a PNG at the size you set, with no card cut at the bottom.
- **Check:** `sips -g pixelWidth -g pixelHeight <png>` on macOS.
- **If it fails:**
  - `Failed to create a unique user data directory for headless`, or `Failed to create a ProcessSingleton`: a command sandbox blocks Chrome. `--user-data-dir` does not help. Render in Orca instead, in this order:
    `orca browser tab create --url file://<out>/page.html`,
    `orca browser viewport --width 1080 --height <page height>`,
    `orca browser full-screenshot` (it prints the PNG's path; copy the PNG to `<out>`),
    `orca browser viewport --reset`,
    `orca browser tab list`, `orca browser tab close --index <n>`.
  - No Orca either: deliver the HTML page and say the PNG was not made.
  - The Orca PNG is twice the size: it captures at the screen's pixel ratio. It is 15 px narrower when the viewport is shorter than the page, because of the scrollbar.
  - `missing:` names an item with `&` that is on the page: the HTML holds `&amp;`. Check that one by eye.
  - The bottom is cut off: raise the height and render again.
- **Tested:** 2026-12-26, item 1, and the whole Orca path on a local page (2160 px wide). Chrome failed in the sandbox with both messages. 2027-01-02, the skill once in Codex with `imagegen`, from a pasted list: a 1024 × 1536 PNG, 7 of 7 ingredient names right. **Not run:** Chrome outside a sandbox.
