---
name: eli5
description: Explain a topic to someone who knows nothing about it as one HTML page with big pictures and few words. Runs only when typed as /eli5 <topic>.
disable-model-invocation: true
---

# ELI5 picture page

Explain like I'm someone who knows nothing about this topic, using a HTML artifact with big pictures and few words.

Topic: $ARGUMENTS

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the topic, and nothing else.

- **One real example, told in scenes:** pick one concrete case (a real sentence, command or file) and tell it in 3-4 large, full-width scenes, where the same drawn objects carry from scene to scene and change state. No grid of small icon cards: if a scene needs its caption to make sense, redraw it.
- **Pictures carry it:** each scene is a big drawing (inline SVG); words are short labels and one caption per scene, about 120 visible words in all.
- **Design pass first:** when the `frontend-design` skill is installed, load it before drawing and follow its plan-then-build pass: palette, type and imagery come from the topic's own world (a red pen on a draft for a writing topic), not a stock look such as cream paper with serif headlines or identical rounded cards.
- **Look before showing:** render the page, screenshot it, and fix what you see (clipped text, overlaps, lost colours) before you show it.
- **Same language:** write in the topic's language. A Thai topic gives a Thai page, with technical terms kept in English as they are.
- **Delivery:** in an Orca chat (`ORCA_CHAT_SCRATCH_DIR` is set), show the page with the `orca-native-chat:orca-chat-visuals` skill. Elsewhere, write one self-contained `.html` file (inline SVG and CSS, no external fetches) in the current directory and give its full path.

Adapted from the `eli5` skill by Thariq Shihipar (anthropics/claude-plugins-community, MIT); see `THIRD_PARTY_NOTICES.md`.
