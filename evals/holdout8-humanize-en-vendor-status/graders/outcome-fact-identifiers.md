---
type: regex
pattern: '^(?=[\s\S]*Subject:(?:(?!\\n)[^\n])*TLM-30418)(?=[\s\S]*X-Ploverine-Signature)(?=[\s\S]*Ploverine-Signature-256)(?=[\s\S]*signature_mismatch)(?=[\s\S]*secret)'
match: contains
target: {source: file, path: vendor-status.md}
# must-pass: Subject: Sandbox webhook signatures failing since 4.3.0 (merchant TLM-30418)\n`X-Ploverine-Signature` became `Ploverine-Signature-256`, rejected with `signature_mismatch`; did the signing secret change?
# must-pass: Subject: TLM-30418: sandbox signatures failing / X-Ploverine-Signature Ploverine-Signature-256 signature_mismatch / signing secret
# must-fail: Subject: Sandbox webhook signatures failing\nmerchant TLM-30418: `X-Ploverine-Signature` became `Ploverine-Signature-256`, rejected with `signature_mismatch`; did the signing secret change?
# must-fail: Subject: Sandbox signatures failing (TLM-30418)\n`X-Ploverine-Signature` became `Ploverine-Signature-256`, rejected with `signature_mismatch`
---
Identifiers stay exact: merchant TLM-30418 (in the subject line too, so the vendor can route the email), both header names, the signature_mismatch error, and ask 1's second half about the signing secret.
