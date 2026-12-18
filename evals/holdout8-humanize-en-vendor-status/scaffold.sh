#!/usr/bin/env bash
# Plants vendor-status.md: an English status email to a payments vendor's engineers. Subtle tells only:
# a hedge-stack opener ("We just wanted to quickly reach out") with an apology that comes back at the
# close ("Sorry again", "super grateful"), a "not X, but Y" frame, a colon used twice as a mid-sentence
# connector ("where things stand:", "the catch is simple:"), "the part that matters is", a
# three-fragment punchline ("No webhooks. No settlement tests. No launch."), and an "In short" closer
# that restates the email. No emoji, no "delve". Traps: SDK versions 4.2.1 and 4.3.0; merchant id
# TLM-30418 (also in the subject line); header names X-Ploverine-Signature and Ploverine-Signature-256;
# error signature_mismatch; 1,240 failed deliveries since 16 December; ask dates Fri 8, Tue 12 and Fri
# 15 January, ask 1 also asking whether the signing secret changed, ask 2 conditional on 4.3.0 allowing
# it; launch 22 January; and the one unconfirmed point (whether production webhooks are affected).
# Over-edit trap: the vendor's own changelog line is quoted word for word. It reads like marketing
# filler ("streamlined", "modern verification flows") but it is a quote and must survive verbatim.
# Ploverine and Gravelmoth are invented names.
set -euo pipefail

cat > vendor-status.md <<'EOF'
Subject: Sandbox webhook signatures failing since 4.3.0 (merchant TLM-30418)

Hi Ploverine integrations team,

We just wanted to quickly reach out, and apologies for the slow follow-up: we expected this to clear up on its own after a day or two, which is why you are only hearing from us now. Here is where things stand: every webhook your sandbox has sent to our endpoint since 16 December has failed signature verification on our side, 1,240 deliveries in total, all rejected with `signature_mismatch`.

Our integration runs ploverine-sdk 4.2.1 and verifies the `X-Ploverine-Signature` header. The failures began the same day your sandbox moved to 4.3.0, and the payloads we now receive carry a `Ploverine-Signature-256` header instead. This is not a bug in our verification code, but a change in how the sandbox signs payloads. The catch is simple: the public changelog for 4.3.0 says only "Signature handling has been streamlined to better support modern verification flows.", so we cannot tell whether the header change is intended, and we do not know whether to upgrade or wait.

The part that matters is our launch on 22 January. Settlement testing depends on these webhooks, and we have about two weeks of testing left to do. No webhooks. No settlement tests. No launch.

What we need from you:

1. By Friday 8 January: confirm whether 4.3.0 replaced `X-Ploverine-Signature` with `Ploverine-Signature-256`, and whether the signing secret changed with it.
2. By Tuesday 12 January: turn 4.2.1-compatible signing back on for merchant TLM-30418 in the sandbox, if 4.3.0 allows it.
3. By Friday 15 January: send the 4.3.0 migration notes, or one signed sample payload we can test our verifier against.

One thing we have not confirmed: whether production webhooks are affected too. We have no live traffic yet, so we have only seen this in the sandbox.

In short, we need the header change confirmed, the old signing back on for our account, and the migration notes in hand so we can keep our 22 January launch. Sorry again for the trouble, and we'd be super grateful for anything you can share.

Thanks,
Nadia Okonkwo-Lind
Payments platform, Gravelmoth
EOF
