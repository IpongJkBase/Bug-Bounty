<div align="center">

# 🎯 ipongjkbase — Bug Bounty Skill

### One skill. The whole hunt.

**Find programs → pass the gate → recon → prove it → report it.**

No wasted reports. No code-only claims. No fake "done".

![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)
![Version](https://img.shields.io/badge/version-1.2.0-blue?style=for-the-badge)
![Submission](https://img.shields.io/badge/submission-FREE%20only-brightgreen?style=for-the-badge)

</div>

---

## ⚡ Quick start (1 minute)

### 1. Clone

```bash
git clone https://github.com/IpongJkBase/Bug-Bounty.git
```

### 2. Copy the skill into your agent

**Hermes Agent**

```bash
cp -r Bug-Bounty/skills/ipongjkbase-bug-bounty ~/.hermes/skills/
```

**Claude Code**

```bash
cp -r Bug-Bounty/skills/ipongjkbase-bug-bounty ~/.claude/skills/
```

**Any other agent** — copy it into that agent's skills folder:

```bash
cp -r Bug-Bounty/skills/ipongjkbase-bug-bounty <your-skills-dir>/
```

**No clone?** Download just the one skill file:

```bash
mkdir -p <your-skills-dir>/ipongjkbase-bug-bounty
curl -o <your-skills-dir>/ipongjkbase-bug-bounty/SKILL.md \
  https://raw.githubusercontent.com/IpongJkBase/Bug-Bounty/main/skills/ipongjkbase-bug-bounty/SKILL.md
```

### 3. Restart your agent

Restart the session (or reload skills) so the new skill is picked up. Done.
Then just say:

> **"Hunt this program: `<link>`. Run the gate first."**

**Remove it:** delete the `ipongjkbase-bug-bounty` folder from your skills dir.

---

## 🗺️ How it works

```
🔎 Find program
      ↓
🚦 Eligibility gate      free? live? in-scope?
      ↓
🧭 Recon + code review   every major vuln class
      ↓
🧪 Local PoC             prove it, with a control case
      ↓
📊 Confidence %          realistic payout, duplicate risk
      ↓
📝 Report                human, triage-friendly, PoC included
      ↓
📨 Submit + follow up    honest recap, no spam
```

---

## 📦 What's inside

| Stage | Use when |
| --- | --- |
| 🔎 `program-discovery` | Finding programs — indie direct-email, GitHub bounties, Bugcrowd, HackerOne, YesWeHack, Immunefi, Patchstack |
| 🚦 `eligibility-gate` | Before hunting — free submission, live program, in-scope assets, exclusions, AI-agent rules |
| 📜 `scope-reading` | Policy — severity table, PoC rules, disclosure, rate limits, duplicate risk |
| 🧭 `recon` | Starting a target — headers, CORS, `.env`/`.git` vs random fallback, `security.txt`, public bundles |
| 🧠 `hexbrain` | Disclosed-report research — 15,000+ HackerOne write-ups, playbooks, bypasses, duplicate checks via [HexBrain](https://hexbrainai.com) |
| 🐛 `vuln-classes` | ATO, OAuth/JWT, XSS, SSRF, SSTI, SQLi, IDOR, RCE, deserialization, upload, race, GraphQL, smart contracts, LLM/AI, WordPress, SDKs |
| 🔗 `bug-chaining` | A Low/Medium could chain to High/Critical |
| 🧪 `evidence-gate` | Code evidence `file:line` **AND** local PoC — both, never code only |
| 📊 `confidence-scoring` | Confidence %, realistic payout, rejection risk |
| 📝 `report-writing` | Human, short, copyable, PoC included |
| 📨 `submission-waves` | Queue, dedupe, pre-send check, follow-up |
| 🧩 `companion-skills` | v1.2.0 additions — scope-analysis, program-selection, duplicate-triage, dupcheck, origin-ip-discovery, ssl-pinning-bypass, deep-link-and-ipc-abuse, chain-hunter (library now 3,822 custom skills) |
| ✅ `honest-recap` | *Candidate found / Unproven / No bug* |

**Core rules baked in:** free submission only · credit-only skipped · Medium–High focus · intensive recheck before submit ·
no live/mainnet exploitation.

---

## 💬 Example prompts

- "Hunt this program: `<link>`. Run the gate first, then review in-scope code."
- "Check this candidate — code evidence and a local PoC, both."
- "Recheck intensively before submit. Confidence % and realistic payout?"
- "Recap this batch: Candidate found / Unproven / No bug."

---

## 📁 Repository layout

```
skills/ipongjkbase-bug-bounty/SKILL.md   # the all-in-one skill
LICENSE                                 # MIT
README.md                               # this file
```

Single self-contained file. Delete the folder to remove it.

---

## ⭐ Core rule

> A finding is only reportable with **both** proofs: exact code evidence
> (`file:line`) **and** a local/fork PoC with captured output.
> **Code only is not enough.**

---

## ⚠️ Disclaimer

**Authorized testing only.** Use this skill solely on systems you are
explicitly authorized to test: in-scope bug bounty programs, responsible
disclosure targets, your own systems, or local labs. No live exploitation,
no fake accounts, no downloading secrets. Respect every program's policy.
The author is not responsible for misuse.

## 📄 License

MIT — see [LICENSE](LICENSE). Copyright (c) 2026 ipongjkbase.

<div align="center">

**Built from real hunting practice by [ipongjkbase](https://github.com/IpongJkBase)** 🎯

</div>
