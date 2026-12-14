---
name: eli5
description: Explain a topic to someone who knows nothing about it as one HTML page with big pictures and few words. Runs only when typed as /eli5 <topic>.
disable-model-invocation: true
---

# eli5

Explain like I'm someone who knows nothing about this topic, using a HTML artifact with big pictures and few words.

Topic: $ARGUMENTS

- **Same language:** write in the topic's language. A Thai topic gives a Thai page, with technical terms kept in English as they are.
- **Delivery:** in an Orca chat (`ORCA_CHAT_SCRATCH_DIR` is set), show the page with the `orca-native-chat:orca-chat-visuals` skill. Elsewhere, write one self-contained `.html` file (inline SVG and CSS, no external fetches) in the current directory and give its full path.

Adapted from the `eli5` skill by Thariq Shihipar (anthropics/claude-plugins-community, MIT); see `THIRD_PARTY_NOTICES.md`.
