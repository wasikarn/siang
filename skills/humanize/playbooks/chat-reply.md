# Chat message or thread reply

For a chat or LINE message, a comment, or a reply in a thread (PR review, issue, incident channel). These steps run inside `SKILL.md` steps 1-6 and decide how much of them to apply.

1. **Reply check.** When the thread is in view or the text answers someone, read what the other person already wrote, then check §59 first: the answer or decision opens the reply, followed by the one fact the reader lacks; the diagnosis and proof move to the ticket or PR the reply links. With no thread in view and no sign of a reply, skip §59.
   Done when: the text is named a reply or a standalone message, and for a reply that step 3 marks a rewrite, the sentence that tells the reader what to do or what was decided (merge or not, yes or no, a date) is quoted.
2. **Register** (`register.md`): A for chat or LINE, B for a PR or issue comment; a reply to a customer takes the customer-chat paragraph there. For Thai, apply §39.1 (A) and, to a customer, §57.
3. **Count tells before editing.** Run `scan.py` on the text and read it against cue-sheet rows #20, #22, #28, #59 and #60. For informal writing (chat, LINE, a rant), apply the informal-writing guard (`patterns-universal.md`, Detection Guidance): two unrelated tells make the text a rewrite target; with fewer, return it unchanged.
   Done when: the tells are counted and the text is marked rewrite or unchanged.
4. **Light edit.** Fix only the counted tells; in a reply, the sentence quoted in step 1 is placed first in the draft. The writer's lowercase, short forms, `555`, stretched vowels, emoji, bluntness and anger stay at full strength (§39.1 human signals); particles, emoji and softeners appear only where the writer used them.
5. **Fact check.** Every name, number, link and ticket ref from the source is in the edit; nothing new is added (§32.1).

**Reply:** go back to `SKILL.md` § Reply. An unchanged text is returned as it was, with one line naming the lone tell left in place, if any.
