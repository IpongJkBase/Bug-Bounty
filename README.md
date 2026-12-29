<div align="center">

# 🎯 ipongjkbase — Bug Bounty Skill

### One skill. The whole hunt.

**Find programs → pass the gate → recon → prove it → report it.**

No wasted reports. No code-only claims. No fake "done".

![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)
![Version](https://img.shields.io/badge/version-1.0.0-blue?style=for-the-badge)
![Submission](https://img.shields.io/badge/submission-FREE%20only-brightgreen?style=for-the-badge)

</div>

---

## ⚡ Quick start (1 minute)

```bash
git clone https://github.com/IpongJkBase/Bug-Bounty.git
cp -r Bug-Bounty/skills/ipongjkbase-bug-bounty <your-skills-dir>/
```

Restart your agent. Done. Then just say:

> **"Hunt this program: `<link>`. Run the gate first."**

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
| 🐛 `vuln-classes` | ATO, OAuth/JWT, XSS, SSRF, SSTI, SQLi, IDOR, RCE, deserialization, upload, race, GraphQL, smart contracts, LLM/AI, WordPress, SDKs |
| 🔗 `bug-chaining` | A Low/Medium could chain to High/Critical |
| 🧪 `evidence-gate` | Code evidence `file:line` **AND** local PoC — both, never code only |
| 📊 `confidence-scoring` | Confidence %, realistic payout, rejection risk |
| 📝 `report-writing` | Human, short, copyable, PoC included |
| 📨 `submission-waves` | Queue, dedupe, pre-send check, follow-up |
| ✅ `honest-recap` | *Candidate found / Unproven / No bug* |

**Core rules baked in:** free submission only · credit-only skipped · Medium–High focus · intensive recheck before submit ·
no live/mainnet exploitation.

---

## 🧑‍💻 Languages & stacks covered

![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Go](https://img.shields.io/badge/Go-00ADD8?style=for-the-badge&logo=go&logoColor=white)
![Rust](https://img.shields.io/badge/Rust-000000?style=for-the-badge&logo=rust&logoColor=white)
![Solidity](https://img.shields.io/badge/Solidity-363636?style=for-the-badge&logo=solidity&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)
![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![C](https://img.shields.io/badge/C-00599C?style=for-the-badge&logo=c&logoColor=white)
![Ruby](https://img.shields.io/badge/Ruby-CC342D?style=for-the-badge&logo=ruby&logoColor=white)

Web apps · APIs · GraphQL · WebSocket · WordPress plugins · mobile SDKs ·
smart contracts · LLM/AI agents · CI/CD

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
