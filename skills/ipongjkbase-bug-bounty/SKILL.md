---
name: ipongjkbase-bug-bounty
description: Complete all-in-one bug bounty hunting skill by ipongjkbase — program discovery, eligibility and cost gate, scope and policy reading, recon checks, every major vulnerability class checklist, code-evidence plus local PoC validation gate, report writing, submission waves, platform notes, and HexBrain disclosed-report research. Use when hunting bugs for reward, validating a candidate finding, writing a PoC, or preparing a bug bounty report.
version: 1.2.0
author: ipongjkbase
license: MIT
---

# IpongJkBase Bug Bounty — Complete Hunting Skill

One skill for the whole hunt: find a program, pass the gate, review the code,
prove the bug, write the report, send it in waves, and track the reply.
Written from real hunting practice: small programs, free submission, honest
evidence, no wasted reports.

Core rule of this skill, never break it:

> **A finding is only reportable with BOTH proofs: exact code evidence
> (`file:line`) AND a valid local/fork PoC with captured output.
> Code only is not enough. A PoC without a code location is not enough.**

## 0. Guardrails (read first, every time)

- Only test targets that are **in scope** of a public bug bounty / responsible
  disclosure program, or systems you own / are explicitly authorized to test.
- **No live exploitation.** No attacking production, no draining funds, no
  accessing other users' data, no denial of service, no persistence.
- **No fake accounts, no fake KYC data, no stolen credentials.** If a program
  needs an account, use your own real account, in your own name.
- **Never download secrets.** If you stumble on an exposed `.env`, key, token,
  heapdump, or database: stop, do not read/copy/use the contents, redact
  anything you already saw, and report only the exposure fact (URL, status,
  size) — never the secret values.
- Respect every exclusion in the program policy, even when it kills a finding.
  An excluded report is wasted work and can get you banned.
- Rate-limit yourself. A few careful requests beat a scanner flood.
- If a program bans AI-assisted or automated reports, or only accepts them at
  High/Critical, obey that bar exactly. Two false positives can mean a
  permanent ban on some programs.
- Keep a paper trail: dates, URLs, commit hashes, file:line, PoC output.
  Triage teams pay for reproducibility, not for confidence.

## 1. Program discovery

Where to look, in rough order of yield for a solo hunter:

1. **Direct-email indie programs** — small SaaS, crypto startups, WordPress
   plugin vendors, dev tools with a `/security` page or `security@` address.
   Few participants, fast replies, rewards from a few dollars to thousands.
2. **GitHub-hosted bounty repos** — projects that keep a `bounties` repo or a
   `SECURITY.md` with reward tiers and a submission email.
3. **Platforms** — BugRap, HackenProof, Patchstack (WordPress), Immunefi
   (web3), Bugcrowd, HackerOne. Read each platform's rules before hunting;
   some require PoC, KYC, or platform-only submission.
4. **Aggregators** — bug-bounty listing sites that index programs by reward,
   scope type, and submission route. Always verify on the official page;
   aggregator data goes stale.

Search patterns that work: `bug bounty security@ reward`, `"responsible
disclosure" "reward" <niche>`, `site:github.com bounties security`,
`<product> security.txt`, `<vendor> "bug bounty program"`.

Prefer: small scope, few participants, open-source code you can read locally,
recent commits (active project), clear reward table, direct email.
Avoid: huge hardened targets everyone audits (major exchanges, browsers,
top-50 DeFi) unless you have a specific angle — your odds there are near zero.

## 2. Eligibility and cost gate (before any hunting)

Check every box. One failure = skip the target, do not sink hours into it.

- [ ] **Live program**: official page reachable today, not expired, paused,
      deprecated, or "coming soon".
- [ ] **Free submission**: no submission fee, no deposit, no required token
      purchase, no paid plan needed to report. Your only cost is time.
- [ ] **Reward is real**: money, tokens with a market, or credits you can use.
      Testnet coins worth ~$0 are not a reward. "Recognition only" is a
      choice, not an accident — know it before you start.
- [ ] **Submission route works**: email domain has active MX records, or the
      platform form loads. A dead `security@` mailbox wastes a finding.
- [ ] **Scope fits your method**: the in-scope assets include code you can
      review locally, or a test environment. Hosted-only scope that needs
      live testing is a different game — only play it if the policy clearly
      allows testing and you accept the rules.
- [ ] **Exclusions read**: known-issue lists, out-of-scope classes (often:
      clickjacking on non-sensitive pages, missing headers, self-XSS,
      rate-limiting, theoretical issues), local-only/self-data exclusions.
- [ ] **AI/automation rules read**: some programs ban AI-assisted reports,
      some accept them only at High/Critical with a working PoC. Know the bar.
- [ ] **Account requirements known**: SMS verification, credit card, KYC at
      payout vs KYC before submission. Decide up front if you can comply.
- [ ] **Payout method fits you**: bank, PayPal, crypto (which chain?), credits.
      A reward you cannot receive is not a reward.
- [ ] **Duplicate check**: search the project's changelog, GitHub issues,
      advisories, and known-issues page for your bug class before deep work.

Write the gate result at the top of your notes for the target. If the gate
fails, record why and move on — the next target is worth more than a dead one.

## 3. Scope and policy reading

Read the whole policy, not the summary. Extract and note:

- Exact in-scope assets (domains, repos, contracts, versions) and what is
  explicitly out.
- Severity definitions and reward per tier — their table, not generic CVSS.
- PoC requirements: required or optional, local/fork only or testnet allowed,
  video/screenshot expectations.
- Disclosure rules: embargo period, public disclosure allowed or not,
  safe-harbor wording.
- Response-time promises and what to do if they go silent (follow-up window).
- One finding per report vs bundles; duplicate policy (first reporter wins).

Pin the code version you review: repo URL + commit hash + release tag.
A finding in an old version that is already fixed is a duplicate, not a bug.

## 4. Recon checks (lightweight, policy-safe)

These are observation checks on public surfaces. Keep them minimal, respect
rate limits, and never pull secret contents.

1. **Security headers** — check `X-Frame-Options` and CSP `frame-ancestors`
   on key pages, twice (headers can differ per route/CDN edge). Missing
   framing protection alone is weak; it only matters with a sensitive
   clickjackable action and no other defense.
2. **CORS** — does the API reflect arbitrary `Origin` values? Does it also
   send `Access-Control-Allow-Credentials: true`? Reflection + credentials
   on authenticated endpoints is the dangerous combination; `*` without
   credentials on public data usually is not.
3. **Open redirect** — login/logout/return-url parameters that bounce to an
   attacker domain. Impact rises when chained with OAuth or token leakage.
4. **Exposed files** — request `/.env`, `/.git/HEAD`, and one random
   nonsense path. Compare status **and size**: if `.env` returns the same
   body size as the random fallback, it is just the SPA/404 page. If it
   differs, stop — do not download or read contents; report exposure only.
5. **`security.txt`** — `/.well-known/security.txt` for the official contact
   and policy link. Its absence plus no contact page usually means no program.
6. **MX check** — confirm the security email domain actually receives mail
   before writing a report to it.
7. **Public bundles** — read shipped JS for hardcoded keys, `service_role`
   tokens, internal endpoints, and debug flags. A publishable/anon key is
   usually fine; a service/secret key in client code is a finding. Redact
   values in your notes.
8. **Platform forms** — if submission is a form (HackenProof, Patchstack,
   etc.), open it once to learn required fields before you hunt, so your
   evidence matches the form.

Recon finds doors; code review finds bugs. Do not report recon observations
as vulnerabilities without the evidence gate in section 6.


## 5. Vulnerability class checklist

Work the classes that fit the target's stack. For each class: where to look,
what the bug looks like, and what proof you need. Skip classes the policy
excludes.

### 5.1 Account takeover and authentication

- **ATO** — any path that ends with attacker controlling a victim account:
  password reset token leaks/predictability, email change without re-auth,
  session fixation, OAuth account linking without proof of ownership.
- **Auth bypass** — endpoints missing the auth middleware their siblings have;
  compare route tables, look for the one handler that forgot the check.
- **Brute force** — login/OTP endpoints without rate limiting or lockout,
  especially 4–6 digit OTPs with long validity. Prove with code (no limiter
  in the handler chain), not by hammering production.
- **Captcha bypass** — verification that fails open on error/timeout, token
  reuse across forms, client-side-only checks, missing hostname/action binding.
- **Forgot password** — reset tokens that never expire, are reusable, leak in
  Referer/logs, or are generated with weak randomness; host-header poisoning
  of the reset link.
- **MFA bypass** — MFA checked on login but not on sensitive actions, backup
  codes with low entropy, "remember device" cookies that never rotate.
- **OAuth** — missing `state`, redirect_uri wildcard/subdomain takeover,
  code reuse, PKCE absent on public clients, token leakage via open redirect.
- **SAML** — signature wrapping, unsigned assertions accepted, NameID
  confusion between tenants.
- **Session** — tokens in localStorage with an XSS sink nearby, no rotation
  after login/password change, sessions that survive logout server-side.
- **JWT** — `alg=none`, weak HMAC secrets, `kid` path traversal/SQLi,
  algorithm confusion RS256→HS256, missing exp/aud/iss validation.

### 5.2 Web application classics

- **XSS** — stored beats reflected beats DOM. Trace source → sink:
  `innerHTML`, `dangerouslySetInnerHTML`, `v-html`, template `|safe`.
  Prove the payload survives sanitization in a local render, not on prod.
- **CSRF** — state-changing requests with cookie auth and no token/SameSite
  defense. Check the framework default is actually enabled on that route.
- **Clickjacking** — only with a sensitive one-click action (transfer,
  delete, authorize) and no framing headers. Otherwise hardening, skip.
- **CORS** — see recon; the bug is credentialed reflection on private data.
- **Open redirect** — see recon; chain value with OAuth/token flows.
- **Host header** — password-reset links, cache keys, or absolute URLs built
  from the `Host`/`X-Forwarded-Host` header without an allowlist.
- **Cache poisoning** — unkeyed headers/cookies reflected into cached
  responses; prove the poisoned response is stored and served to others
  in a local setup.
- **HTML injection** — user content rendered as HTML in emails, PDFs,
  invoices, admin panels. Often stored XSS with a different victim.

### 5.3 Injection and server-side

- **SQLi / NoSQLi** — string-built queries, ORM escape hatches
  (`raw`, `$where`, `queryRawUnsafe`), sort/order parameters (often missed).
- **SSTI** — user input inside template strings; check sandbox escapes for
  the engine in use.
- **XXE** — XML parsers with external entities enabled: uploads, imports,
  SAML, SVG, office documents.
- **LFI / path traversal** — file paths built from user input without
  normalization + prefix check; `../` in download, template, locale params.
- **RCE** — `eval`, shell commands with interpolated input, unsafe
  deserialization leading to code exec, template/engine escapes.
- **SSRF** — server fetching user-supplied URLs: webhooks, import-from-URL,
  PDF generators, image proxies. Check allowlist quality (DNS rebinding,
  redirects, 0.0.0.0/decimal IP forms) and cloud metadata reachability —
  in code, not by probing their cloud.
- **Deserialization** — `unserialize`, pickle, Java/PHP object injection,
  YAML `load` without safe loader, on attacker-controlled bytes.
- **HTTP smuggling** — front/back-end disagreement on Content-Length vs
  Transfer-Encoding; only where the architecture makes it plausible.
- **File upload** — extension/MIME checks, storage location web-accessible,
  SVG script content, zip/tar extraction (see 5.6), image parser bugs.
- **Source leak** — `.git` exposure, backup files, source maps with secrets,
  directory listing. Report exposure; never exfiltrate the contents.
- **Subdomain takeover** — dangling DNS records pointing at unclaimed
  services. Verify dangling status from DNS + provider fingerprints;
  do not claim the subdomain yourself unless the policy invites it.

### 5.4 API and business logic

- **API misconfig** — verbose errors, debug endpoints in prod, GraphQL
  introspection with sensitive schema, mass assignment of privileged fields.
- **Shadow / deprecated API** — old versions (`/v1`) missing the auth or
  validation added in `/v2`; mobile API endpoints the web UI never calls.
- **GraphQL** — field-level authorization gaps, batching to bypass rate
  limits, nested query DoS, mutations missing ownership checks.
- **gRPC / WebSocket** — missing per-method auth, origin checks absent on
  socket upgrade, message handlers trusting client-sent user IDs.
- **IDOR** — object IDs in URLs/bodies without ownership checks. The classic:
  change `owner_id`/`user_id` in the request and the server believes you.
  Prove in code: handler loads by ID, never compares to the session user.
- **Business logic** — negative quantities, currency/amount mismatch,
  payment verification that does not compare order ID/amount/currency with
  the stored order (replay one payment across many orders), coupon stacking,
  free-plan fields chosen by the client at signup, race on balance checks.
- **Race condition** — check-then-act without locks/transactions: double
  spend, double claim, limit bypass by parallel requests. Prove with a
  local harness against the code logic, not by racing production.
- **Rate limiting** — only report where the policy accepts it and impact is
  concrete (OTP, coupon, payout). Generic "no rate limit" is usually noise.

### 5.5 Crypto, web3, and smart contracts

- **Access control** — privileged functions missing `onlyOwner`/role checks,
  initializer callable twice, proxy admin confusion, unprotected upgrade.
- **Accounting math** — wrong formula (missing division by total shares/power
  is a classic drain), rounding direction favoring the attacker, decimal
  mismatches between tokens, fee-on-transfer/rebasing token assumptions.
- **Oracle issues** — spot price from a manipulable pool, stale price with
  no heartbeat check, single-source oracle for liquidations.
- **Reentrancy** — state updated after external call; cross-function and
  read-only reentrancy through view functions other protocols trust.
- **Signature replay** — missing nonce/chainId/domain separator, `ecrecover`
  returning address(0) accepted, malleable signatures.
- **MEV / ordering** — only where the protocol promises protection it does
  not deliver; generic sandwiching is usually out of scope.
- **Web3 frontend/SDK** — signing requests that misrepresent what is signed,
  RPC URL injection, seed/key handling in client code, supply-chain of
  wallet libraries.
- **LLM/AI features** — prompt injection that reaches tools/actions, data
  exfiltration through the model, insecure output handling into HTML/SQL/
  shell, API keys for model providers shipped to the client.

### 5.6 Archives, SDKs, and supply chain

- **Tar/zip path traversal (Zip Slip)** — `extractall`/`unzip` without a
  filter or entry-name validation; entries like `../main.py` or absolute
  paths or symlinks write outside the destination. Impact is real when the
  archive comes from a third party (dataset vendors, plugin/theme uploads,
  user-shared bundles) and extraction runs with the victim's privileges.
  Fix: `filter="data"` (Python tarfile) or equivalent entry validation.
- **SDK verification bugs** — signature/webhook verification that fails open,
  timing-unsafe comparisons, secret keys logged or sent to analytics,
  downgrade to `http://` via config the attacker can influence.
- **Supply chain** — CI workflows running untrusted PR code with secrets
  (`pull_request_target` + checkout of PR head), unpinned actions, dependency
  confusion on internal package names, install scripts fetching remote code.
- **WordPress plugins/themes** — AJAX handlers (`wp_ajax_` / `nopriv_`)
  missing capability + nonce checks, REST routes with weak
  `permission_callback`, settings import that trusts keys/hosts, stored XSS
  via shortcode attributes. Compare sibling handlers: the one that forgot
  the check the others have is your bug.
- **Mobile SDKs** — WebView bridges exposed to arbitrary origins, deep links
  that trigger sensitive actions, keys hardcoded in the binary, insecure
  storage of tokens.


## 6. Evidence gate — prove it or hold it

Before writing a report, a candidate must pass all five:

1. **Code evidence** — exact `file:line` (or contract + function) showing the
   missing/wrong check, on the current version, in scope.
2. **Valid PoC** — local or fork proof that runs and demonstrates the impact:
   a unit test, a fork test, a standalone mirror of the vulnerable logic.
   Capture the output. "It should work" is not a PoC.
3. **Attacker path** — who attacks, what they need (no account / free account
   / low-privilege role), what they gain. If the path needs the victim's own
   data, the vendor's server compromised, or HTML injection already achieved,
   say so — that usually kills eligibility.
4. **Not excluded, not known** — re-check exclusions, known issues,
   changelog, recent fixes, and prior CVEs for the same root cause.
5. **Falsification attempt** — actively try to kill your own finding:
   Is there a check in middleware you missed? Does the framework sanitize
   by default? Does a sibling handler prove the intended pattern? Is the
   "bug" documented intentional design with an opt-out? If it survives your
   own attack, it will survive triage.

Then score it honestly:

- **Confidence %** — probability triage accepts it as a valid, in-scope bug.
- **Realistic payout** — the tier it will actually land in, not the headline
  Critical number. A Medium bug in a "$100k program" pays Medium money.
- **Verdict** — one of:
  - **Candidate found** — gate passed, send it.
  - **Unproven** — interesting, missing proof; hold.
  - **No bug** — clean or excluded; record and move on.

Never send an Unproven candidate as if it were proven. Speculative reports burn
reputation and, on some programs, your eligibility.

## 7. Writing the PoC

- **Local/fork only.** Mirror the vulnerable logic in your own minimal code,
  or run the project's own test harness / a chain fork. Never exploit the
  live service to "prove" it.
- **Minimal and readable.** The smallest script that shows the impact:
  setup, trigger, assertion of the bad outcome (file written outside the
  folder, balance drained in fork, other user's record returned by the
  handler logic).
- **Include a control.** Show the fixed/expected behavior next to the bug:
  with the check enabled it fails, without it succeeds. Controls convince.
- **Capture output verbatim** into a text file: command, versions, result.
- **No secrets in the PoC.** Dummy keys, local addresses, test accounts only.
- Name files clearly: `poc_<bug>.py`, `poc-output.txt`, keep them with the
  report notes for that target.

## 8. Report writing

Structure that triage teams reward:

```text
Title: [Severity] <bug class> in <component> allows <impact>

Summary: 2-3 sentences. What is wrong, who can exploit it, what they gain.

Scope asset: <repo/domain/contract + version/commit>
Location: <file:line> (+ sibling handler that does it correctly, if any)

Root cause: the missing/wrong check, quoted code, why existing defenses
do not stop it.

Steps / PoC: numbered, reproducible locally. Attach PoC code + output.
State clearly: "Local code review and local PoC only; no live testing
was performed against your production systems." (only if true)

Impact: concrete worst case, affected users/data/funds, required privileges.

Suggested fix: the one-line or few-line change that closes it.

Reporter: <your-handle>
Payout: <your-wallet-or-method, matching the program's chain/method>
```

Style rules:

- Short, direct, factual. No hype words ("critical!!!", "devastating").
- One finding per report unless the program asks for bundles.
- Replace every placeholder; re-read the full body before sending; confirm
  the body is non-empty and attachments are the right files.
- Redact any secret you encountered; describe exposure, never paste values.
- Disclose AI assistance if the program asks or its rules require it.

## 9. Submission waves and tracking

Hunt in batches, send in waves:

1. **Queue** — candidates that passed the gate, ordered by confidence × payout.
2. **Dedupe** — check your own sent log first; never send the same root
   cause twice, never re-hunt a target you already reported without a
   new angle/version.
3. **Pre-send check** — recipient address, subject, full body read, no
   placeholders, PoC attached, payout details match the program's chain.
4. **Send and log** — date, target, title, recipient, confidence, expected
   tier. The log is your memory across months.
5. **Follow up** — polite nudge after the program's stated response window
   (commonly 7–14 days), once or twice. No threats, no public disclosure
   threats; follow the policy's disclosure terms.
6. **On reply** — answer questions with more evidence, not argument. If
   rejected as duplicate/known, ask politely for the reference so you can
   calibrate. If accepted, complete KYC/payout steps promptly.
7. **Recap format** for every batch, honest counts:

```text
Candidate found
1. <Target> — confidence X%, reward <range>. Sent via <route>.

Unproven
2. <Target> — confidence X%, held: <missing proof>.

No bug
3. <Target> — clean X%, payout $0, not sent.
```

## 10. Platform notes

- **Direct email** — fastest for indie programs. Subject: `[Security]
  <bug class> in <product> (<severity>)`. Plain text, PoC inline or attached.
- **BugRap** — web3 bounties, PoC usually required and must be runnable;
  verify the deployed contract matches the reviewed code before submitting.
- **HackenProof** — form-based; prepare evidence fields (title, severity,
  steps, PoC, impact) before opening the form; some programs are
  invite/private — check visibility.
- **Patchstack** — WordPress plugin/theme vulnerabilities; version-accurate
  reports with affected versions and patch suggestion matter; check whether
  the developer actually runs a paid bounty or only accepts disclosures.
- **Immunefi** — web3, strict PoC and impact classification; read the
  program's impact table, your bug must match a listed impact to pay.
- **Bugcrowd / HackerOne** — large programs, heavy competition, strict
  duplicate rules; private invites beat public programs for odds.
- **GitHub private vulnerability reporting** — for repos with it enabled;
  some programs migrate between routes (watch for announced deadlines after
  which email/GitHub reports stop being processed).

Platform rules override this skill where they conflict. Always re-read the
specific program before submitting.

## 11. Workflow summary (one target, start to finish)

1. Discover program → 2. Gate (free, live, reward, route, exclusions) →
3. Read scope/policy, pin version → 4. Recon checks →
5. Code review by vuln class → 6. Candidate? Falsify it →
7. Build local/fork PoC + control → 8. Score confidence + realistic payout →
9. Write report → 10. Queue, dedupe, pre-send check → 11. Send, log →
12. Follow up, answer triage, collect payout → 13. Recap honestly.

If at any step the answer is "excluded / known / unprovable locally",
stop, record the verdict, and hunt the next target. Volume of honest
attempts beats depth on dead ends.

## 12. HexBrain — disclosed-report research

Before hunting a class or writing a report, check how real disclosed
HackerOne reports found the same bug. HexBrain maps 15,000+ disclosed
reports by vulnerability class, weakness and program, with full write-ups.

- Hosted: https://hexbrainai.com (API key from `/account`)
- Local: `~/workspace/hexbrainai`, `npm run dev -- --port 3210`,
  REST `http://localhost:3210/api/v1/<tool>`, MCP `http://localhost:3210/api/mcp`
- Tools: `list_classes`, `search_reports`, `get_report`, `plan_tests`,
  `get_attack_surface`, `find_cves`, `get_cve`, `find_bypasses`,
  `find_payloads`, `get_testing_playbook`, `get_program_history`

Use it for: duplicate checks (was this already reported on this program?),
testing playbooks per class, bypass techniques, payload variants, and
program history (what paid, what is rarely reported). Research only —
never copy another researcher's report or submit a disclosed bug as new.

## 13. Writeup techniques to check (2026-12-29 batch)

From disclosed writeups — add these to every hunt checklist:

- **Unauthenticated MCP servers** — agent tool endpoints reachable without auth.
- **SSRF in cloud apps** — prove reach to internal/metadata services safely, local proof first.
- **RAG poisoning + SSRF chaining** — poisoned retrieval content driving agent requests.
- **Broken auth with simple fuzzing** — Burp Intruder-style auth endpoint abuse.
- **Event-driven DOM XSS** — jQuery `$()`, `hashchange`, iframe triggers.
- **Auth state transitions** — session and OTP lifecycle flaws (reuse, skip, race).
- **Secrets shipped in mobile apps** — a key in a million phones is public.
- **Salesforce GraphQL guest access** — anonymous file access via guest-user permission gaps.
- **Document-driven cloud abuse** — one document creating/deleting cloud data.

Source batch: @bountywriteups 2026-12-29 (9 writeups, Medium/SystemWeakness).
Research only; prove locally, never copy a disclosed bug as new.

---

*Author: ipongjkbase. Built from real hunts: small programs, free submission,
code evidence + PoC both, honest recaps. Use it only on systems you are
authorized to test.*

## 14. Additions in v1.2.0 (eight companion skills)

Eight focused skills joined the local library (3,822 custom skills
total): `scope-analysis`, `program-selection`, `duplicate-triage`,
`dupcheck`, `origin-ip-discovery`, `ssl-pinning-bypass`,
`deep-link-and-ipc-abuse`, `chain-hunter`. In brief:

- **Scope analysis:** build an in-scope / out-of-scope / excluded-class
  table from the program page before recon; check every asset against
  it first.
- **Program selection:** score payout history, response time, scope
  size, and competition before committing hours; walk away early from
  picked-clean programs.
- **Duplicate check:** before drafting a report, search public
  disclosures, platform hacktivity, and your local findings; verdict:
  likely unique, possible duplicate, or high duplicate risk.
- **Origin IP:** passive signals only (favicon hash, DNS history,
  certificate SANs); test an origin only if scope covers it.
- **Mobile:** inspect pinning in a lab build you control; treat deep
  links, URL schemes, intents, and exported components as an entry
  surface and check unauthenticated actions and parameter validation.
- **Chaining:** pair weak bugs so one supplies what the other lacks,
  prove the full chain end to end, report the final impact honestly.
