# thai-pua-repair Runbook

`<skill>` is the folder that holds `SKILL.md`, written out in full.

## R1. Check and fix the text

1. `pdftotext -enc UTF-8 <pdf> <out.txt>`
2. `python3 <skill>/scripts/pua_fix.py --check <out.txt>`
3. `python3 <skill>/scripts/pua_fix.py <out.txt> > <fixed.txt>`
4. `python3 <skill>/scripts/pua_fix.py --check <fixed.txt>`

- **Expect:** `pua_fix: <n> mapped` on stderr. Item 2 exits 1 when the fault is there; item 4 exits 0.
- **Check:** read three words around each kind of glyph, as step 3 of `../SKILL.md` says.
- **If it fails:**
  - Item 2 exits 0 on a PDF that looks broken: check `wc -c < <out.txt>` first. An image-only PDF gives no text, and no text also passes.
  - `unmapped: U+F71B x1`, exit 2: those stay; the mapped ones are still fixed in item 3, which also exits 2.
  - `Incorrect password` from `pdftotext`: ask for an unlocked copy.
  - `pua_fix: cannot read the input: ...`, exit 3: a wrong path, or the file is not UTF-8. Nothing was checked.
  - `can't open file '/scripts/...'`: `${CLAUDE_SKILL_DIR}` was empty, because the skill was read by path or the shell does not set it. Write `<skill>` out in full.
- **Tested:** 2026-12-26, a text with 3 mapped glyphs, one with an unmapped glyph, a clean one, an image-only PDF and a locked PDF.

## R2. Repair the PDF

1. `python3 -c 'import pikepdf'`: no output means it is installed.
2. `python3 <skill>/scripts/pua_pdf.py <in.pdf> <new.pdf>`
3. Text: `pdftotext -enc UTF-8 <new.pdf> <new.txt>`, then `cmp <fixed.txt> <new.txt>`.
4. Look: `pdftoppm -r 40 <in.pdf> a`, `pdftoppm -r 40 <new.pdf> b`, then `cmp` each pair of pages.

- **Expect:** `pua_pdf: <n> font map(s) rewritten, <n> character(s) remapped`, exit 0; both `cmp` calls print nothing.
- **Check:** the first number is above 0. A PDF with nothing to repair also exits 0, with `0 font map(s) rewritten`.
- **If it fails:**
  - `needs pikepdf`, exit 3: installing is the user's choice; ask, or deliver the fixed text alone.
  - `Cannot overwrite input file`: give the output another name. The input is untouched.
  - `invalid password`: a locked PDF; ask for an unlocked copy.
  - Exit 64 with the usage text: it takes exactly 2 file names.
  - `Fontconfig error: No writable cache directories` from `pdftoppm`: a sandbox warning; the pages are still written.
- **Tested:** 2026-12-26, all 4 calls on a one-page PDF built with a private-use text map: same text, same picture. Each failure above was seen in a run. 2027-01-02, the skill with Sonnet on an image-only PDF: right, 2 of 2. **Not run:** a real UPC-font PDF.
