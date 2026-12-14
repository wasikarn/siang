---
name: eli5
description: Explain a topic to someone who knows nothing about it as one HTML page with big pictures and few words. Runs only when typed as /eli5 <topic>.
disable-model-invocation: true
---

# ELI5 picture page

Explain like I'm someone who knows nothing about this topic, using a HTML artifact with big pictures and few words.

Topic: $ARGUMENTS

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the topic, and nothing else.

- **One poster:** one big picture (inline SVG) that explains one real example: show what goes in, what changes, and what comes out. Use readable content or literal labels; decorative marks alone do not explain the story. Add 3-5 numbered callouts in reading order. Keep the page under about 60 visible words, title included. Labels must say what the picture’s marks represent; if the story needs a paragraph, redraw it.
- **Look:** when the `canvas-design` skill is installed, load it first and use its craft (a few colours, thin type, repeated marks, nothing overlapping or clipped), but keep the subject literal and readable, not abstract. Render and inspect the screenshot. Check that a beginner can identify the example, follow the change, and understand every number and visual mark; fix anything ambiguous or unsupported.
- **Same language:** write in the topic's language. A Thai topic gives a Thai page, with technical terms kept in English as they are.
- **Delivery:** in an Orca chat (`ORCA_CHAT_SCRATCH_DIR` is set), show the page with the `orca-native-chat:orca-chat-visuals` skill. Elsewhere, write one self-contained `.html` file (inline SVG and CSS, no external fetches) in the current directory and give its full path.

Adapted from the `eli5` skill by Thariq Shihipar (anthropics/claude-plugins-community, MIT); see `THIRD_PARTY_NOTICES.md`.
