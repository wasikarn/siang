---
name: whats-in-this
description: Use when making an infographic image that breaks a product down into its ingredients or materials, grouped by what each one does.
disable-model-invocation: true
---

# What's in this?

Make an infographic image that breaks a product down into its ingredients or materials. The leading word is **function**: categories, colours and card text all say what each ingredient does, never whether it is good or bad.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

## 1. Get the ingredient list

- **Photo of a label, pasted list, file or product page:** read the ingredients from it; convert a pdf, docx, pptx or xlsx with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value.
- **Product name only:** find the official ingredient or material list on the brand's page or a retailer listing, and keep the link for the reply.
- **Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for a label photo or the list, and nothing else.
- **No list found:** ask the user for a label photo or the list, and stop there.

Done when you hold the product's name and every ingredient as written on the source, each one named.

## 2. Group by function

- Sort every ingredient into a category named for what it does. Beauty: active ingredients, base or carrier, preservatives, fragrance. Fabric: main fiber, blend components, treatments. Food: base, sweeteners, flavourings, preservatives. Pick names that fit the product.
- Give each ingredient one short, neutral line on its role ("keeps the cream from separating").

Done when every ingredient sits in exactly one named category, each category holds at least one ingredient, and no two cards say the same thing.

## 3. Lay out the image

Spec, every point required:

- **Background:** warm light cream; clean, modern, balanced layout.
- **Header:** bold "Product Breakdown" on the first line, the product's name on the second, a hand-drawn illustration of the product beside them.
- **Cards:** one card per ingredient or material, grouped under its category heading.
- **Colour:** one colour per category, from a soft palette (sage green, warm cream, soft blue, light coral). Colour marks function only; the image carries no ratings, scores or traffic-light safety signals.
- **Illustrations:** hand-drawn, non-photorealistic.
- **Text:** legible at phone screen size, every word spelled exactly as in the source list.

## 4. Make the image

Use the path your tools allow:

- **An image-generation tool is available (Codex `imagegen`):** write one prompt holding the full spec from step 3 plus the exact category names, ingredient names and role lines from step 2, then generate. Read every word on the result against the list; regenerate when a word is misspelled or an ingredient is missing.
- **No image generation (Claude Code):** build the infographic as one self-contained HTML page with inline SVG for the hand-drawn illustration, then render it to PNG with headless Chrome: `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --screenshot=<out.png> --window-size=1080,<height> <file.html>`. When a command sandbox blocks Chrome, use the Orca browser calls in `references/runbook.md`. Open the PNG and check it against step 3.

Save the image (and the HTML, on the Claude path) where the user named, or in the current directory.

Done when the image shows every ingredient from step 2 with correct spelling and meets every point of step 3.

## 5. Reply

- The image, or its full path.
- **Source:** where the ingredient list came from (a link, "label photo" or "pasted list").
- **Note:** one line for anything incomplete (an unreadable label, an ingredient whose role you could not find).
- **Label language:** write the labels in the language the user asks for, else the one they write the request in. In Thai: "ที่มา", "หมายเหตุ".
- **Follow-up question:** when useful, end with one question (two sentences at most) that offers the next step, such as a version in another language or a side-by-side with a similar product, worded so a reply like "yes please" starts it.
