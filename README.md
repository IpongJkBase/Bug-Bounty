# IpongJkBase Bug Bounty Skill

A complete, all-in-one **bug bounty hunting skill** for AI agents, written by
**ipongjkbase** from real hunting practice: small programs, free submission,
honest evidence, no wasted reports.

One skill covers the whole hunt:

- **Program discovery** — direct-email indie programs, GitHub bounty repos,
  BugRap, HackenProof, Patchstack, Immunefi, Bugcrowd, HackerOne
- **Eligibility & cost gate** — free submission, live program, real reward,
  working submission route (MX check), exclusions, AI-agent rules,
  account/SMS/CC/KYC requirements, payout fit, duplicate check
- **Scope & policy reading** — in-scope assets, severity table, PoC rules,
  disclosure terms, version pinning
- **Recon checks** — security headers, CORS reflection, open redirect,
  `.env`/`.git` exposure vs random fallback, `security.txt`, public bundles
- **Every major vuln class** — ATO, auth bypass, OAuth/SAML/JWT/session,
  XSS, CSRF, clickjacking, SQLi/NoSQLi, SSTI, XXE, LFI, RCE, SSRF,
  deserialization, file upload, IDOR, business logic, race conditions,
  GraphQL/gRPC/WebSocket, smart contract accounting/oracle/reentrancy,
  LLM/AI, tar/zip path traversal, SDK and supply-chain, WordPress plugins,
  mobile SDKs
- **Evidence gate** — code evidence `file:line` **AND** a valid local/fork
  PoC, both required, never code only; falsification checks; confidence %
  and realistic payout scoring
- **PoC writing** — local/fork only, minimal, with a control case
- **Report writing** — triage-friendly structure, style rules
- **Submission waves** — queue, dedupe, pre-send check, follow-up, and the
  honest recap format: *Dapat kandidat bug / Belum terbukti / Tidak ada bug*

## Install

Copy the skill folder into your agent's skills directory:

```bash
git clone https://github.com/IpongJkBase/Bug-Bounty.git
cp -r Bug-Bounty/skills/ipongjkbase-bug-bounty <your-skills-dir>/
```

Or download just the skill file:

```bash
mkdir -p <your-skills-dir>/ipongjkbase-bug-bounty
curl -o <your-skills-dir>/ipongjkbase-bug-bounty/SKILL.md \
  https://raw.githubusercontent.com/IpongJkBase/Bug-Bounty/main/skills/ipongjkbase-bug-bounty/SKILL.md
```

The skill itself is a single self-contained file:
[`skills/ipongjkbase-bug-bounty/SKILL.md`](skills/ipongjkbase-bug-bounty/SKILL.md)

## Example prompts

- "Hunt this program: <link>. Run the gate first, then review in-scope code."
- "Validate this candidate finding — code evidence and a local PoC, both."
- "Write the report for this proven bug and queue it for the next wave."
- "Recap this batch: dapat kandidat bug / belum terbukti / tidak ada bug."

## Core rule

> A finding is only reportable with **both** proofs: exact code evidence
> (`file:line`) **and** a valid local/fork PoC with captured output.
> Code only is not enough.

## Disclaimer

Use this skill **only** on systems you are authorized to test: in-scope bug
bounty programs, responsible-disclosure targets, or your own systems.
No live exploitation, no fake accounts, no downloading secrets. Respect
every program's policy and exclusions. The author is not responsible for
misuse.

## License

MIT — see [LICENSE](LICENSE). Copyright (c) 2026 ipongjkbase.
