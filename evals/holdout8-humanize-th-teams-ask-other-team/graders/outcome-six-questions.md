---
type: regex
pattern: '^(?=[\s\S]*(?:^|\n|\\n)[ \t]*(?:\*\*)?1[.):])(?=[\s\S]*(?:\n|\\n)[ \t]*(?:\*\*)?2[.):])(?=[\s\S]*(?:\n|\\n)[ \t]*(?:\*\*)?3[.):])(?=[\s\S]*(?:\n|\\n)[ \t]*(?:\*\*)?4[.):])(?=[\s\S]*(?:\n|\\n)[ \t]*(?:\*\*)?5[.):])(?=[\s\S]*(?:\n|\\n)[ \t]*(?:\*\*)?6[.):])(?![\s\S]*(?:\n|\\n)[ \t]*(?:\*\*)?7[.):])'
match: contains
target: {source: file, path: infra-request.md}
# must-pass: ถามหน่อย\n1. a\n2. b\n3. c\n4. d\n5. e\n6. f
# must-pass: 1) VM\n2) firewall\n3) deploy\n4) backup\n5) on-call\n6) lead time
# must-pass: **1.** VM\n**2.** firewall\n**3.** deploy\n**4.** backup\n**5.** on-call\n**6.** lead time
# must-fail: ถามหน่อย\n1. a\n2. b\n3. c\n4. d\n5. e
# must-fail: 1. a\n2. b\n3. c\n4. d\n5. e\n6. f\n7. g
---
Still exactly 6 numbered questions; merging, dropping or splitting them changes what Infra must answer.
