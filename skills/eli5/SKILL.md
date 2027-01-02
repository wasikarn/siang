---
name: eli5
description: Use when the user types /eli5 <topic> to explain it to someone who knows nothing about it as one HTML page with big pictures and few words.
disable-model-invocation: true
---

# eli5

Explain like I'm someone who knows nothing about this topic, using a HTML artifact with big pictures and few words.

Topic: $ARGUMENTS

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

- **Same language:** write in the topic's language. A Thai topic gives a Thai page, with technical terms kept in English as they are.
- **Delivery:** in an Orca chat (`ORCA_CHAT_SCRATCH_DIR` is set), show the page with the `orca-native-chat:orca-chat-visuals` skill. Elsewhere, write one self-contained `.html` file (inline SVG and CSS, no external fetches) in the current directory and give its full path.
- **Look before you hand it over:** open the page or take a screenshot of it and fix what is cut off, overlapping or empty. When you cannot, say in the reply that the page was not looked at.

Adapted from the `eli5` skill by Thariq Shihipar (anthropics/claude-plugins-community, MIT); see `THIRD_PARTY_NOTICES.md`.
