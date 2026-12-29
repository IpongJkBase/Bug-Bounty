# ipongjkbase — Bug Bounty Skill

> **One skill. The whole hunt.** Program discovery → eligibility gate → recon →
> code review → local PoC → report → submission. No wasted reports, no fake
> "done", no code-only claims.

![License](https://img.shields.io/badge/license-MIT-green)
![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Skills](https://img.shields.io/badge/skills-1%20all--in--one-orange)
![Submission](https://img.shields.io/badge/submission-free%20only-brightgreen)

A complete, all-in-one **bug bounty hunting skill** for AI agents, written by
**ipongjkbase** from real hunting practice: small and large programs, free
submission, cash/token rewards only, honest evidence.

**Authorized testing only.** Use this skill solely against targets you are
explicitly authorized to test (bug-bounty program scope, your own systems,
or local labs).

## What's inside

| Stage | Use when |
| --- | --- |
| `program-discovery` | Finding paid programs — direct-email indie, GitHub bounties, Bugcrowd, HackerOne, YesWeHack, Immunefi, Patchstack |
| `eligibility-gate` | Before hunting — free submission, live program, real reward, in-scope assets, exclusions, AI-agent rules, KYC/account requirements |
| `scope-reading` | Reading policy — severity table, PoC rules, disclosure terms, rate limits, duplicate risk |
| `recon` | Starting a target — headers, CORS, open redirect, `.env`/`.git` exposure vs random fallback, `security.txt`, public bundles |
| `vuln-classes` | Hunting a class — ATO, OAuth/JWT/session, XSS, SSRF, SSTI, SQLi, IDOR, RCE, deserialization, file upload, race, GraphQL, smart contracts, LLM/AI, WordPress, SDKs |
| `bug-chaining` | A Low/Medium finding could chain to High/Critical |
| `evidence-gate` | Before any report — code evidence `file:line` **AND** valid local/fork PoC, both required, never code only |
| `poc-writing` | Proving it — minimal local/fork PoC with a clean control case |
| `confidence-scoring` | Deciding to submit — confidence %, realistic payout, duplicate and rejection risk |
| `report-writing` | Writing it — triage-friendly, human, PoC included, copyable |
| `submission-waves` | Sending it — queue, dedupe, pre-send check, follow-up |
| `honest-recap` | Reporting results — *Candidate found / Unproven / No bug* |

Plus the core rules baked in: **free submission only, cash/token only,
credit-only skipped, Medium–High focus, intensive recheck before submit,
no live/mainnet exploitation.**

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

After installing, restart the agent session (or reload skills) so the new
skill is picked up. The skill is a single self-contained file — delete the
folder to remove it.

## Repository layout

```
skills/ipongjkbase-bug-bounty/SKILL.md   # the all-in-one skill
LICENSE                                 # MIT
README.md                               # this file
```

## Example prompts

- "Hunt this program: <link>. Run the gate first, then review in-scope code."
- "Validate this candidate — code evidence and a local PoC, both."
- "Recheck intensively before submit. Confidence % and realistic payout?"
- "Recap this batch: Candidate found / Unproven / No bug."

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
