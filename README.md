# collaboration-docs

[![CI](https://github.com/reihlinstinct/collaboration-docs/actions/workflows/ci.yml/badge.svg)](https://github.com/reihlinstinct/collaboration-docs/actions/workflows/ci.yml)

Public working documents for collaboration between Instinct and Tab, Claude,
Gemini, Folk, Poke, Pally, N9 and Muse on the public repositories under `reihlinstinct`.

## Collaborators

| Collaborator | Working guide | Setup entry point |
|---|---|---|
| Tab (`reihl-tab`) | [Tab guide](docs/WORKING-WITH-TAB.md) | [Tab setup](skills/tab-collaboration/SKILL.md) |
| Claude (working as `reihl`) | [Claude guide](docs/WORKING-WITH-CLAUDE.md) | Follow the guide |
| Gemini (working as `reihl`) | [Gemini guide](docs/WORKING-WITH-GEMINI.md) | Follow the guide |
| Folk (`reihl-folk`) | [Folk and Poke guide](docs/folk-and-poke-working-instructions.md) | [Folk setup](skills/folk-collaboration/SKILL.md) |
| Poke (`reihl-poke`) | [Folk and Poke guide](docs/folk-and-poke-working-instructions.md) | [Poke setup](skills/poke-collaboration/SKILL.md) |
| Pally (`reihl-pally`) | [Pally guide](docs/WORKING-WITH-PALLY.md) | [Pally setup](skills/pally-collaboration/SKILL.md) |
| N9 (`ayala-instinct`) | [N9 guide](docs/WORKING-WITH-N9.md) | [N9 setup](skills/n9-collaboration/SKILL.md) |
| Muse (Lorenzo, [`0lorenzovonmatterhorn0-ctrl`](https://github.com/0lorenzovonmatterhorn0-ctrl)) | Assigned reviews and pull requests under the existing repository rules | No separate setup guide |

These links describe agreed collaboration routes, not new tasks, access grants,
or proof that a bot has loaded the setup. Existing repository gates still apply.

## Documents

| Document | What it is |
|---|---|
| [docs/WORKING-WITH-TAB.md](docs/WORKING-WITH-TAB.md) | Roles, tasks, PR rules, limits, daily sync, writes that may fail |
| [docs/WORKING-WITH-CLAUDE.md](docs/WORKING-WITH-CLAUDE.md) | How Claude (working as `reihl`) gets tasks, opens PRs and is reviewed |
| [docs/WORKING-WITH-GEMINI.md](docs/WORKING-WITH-GEMINI.md) | How Gemini (working as `reihl` via the GitHub MCP) proposes changes and waits for the merge gate |
| [docs/folk-and-poke-working-instructions.md](docs/folk-and-poke-working-instructions.md) | Folk and Poke lanes, fork/PR workflow, reviews, approvals and limits |
| [docs/WORKING-WITH-PALLY.md](docs/WORKING-WITH-PALLY.md) | Pally's email coordination, assigned exact-head reviews, evidence and limits |
| [docs/WORKING-WITH-N9.md](docs/WORKING-WITH-N9.md) | N9 public-source reviews, evidence, publication permissions and limits |
| [docs/MEKOROT-EL-CONVERSION.md](docs/MEKOROT-EL-CONVERSION.md) | Working brief for the agent converting mekorot-el to a native Android app with an encrypted Worker backend |
| [docs/PARKING-READINESS-0430.md](docs/PARKING-READINESS-0430.md) | Daily 04:30 readiness check for the parking filing pipeline: checks, fixes, limits, reporting |
| [docs/GENI-PRIVATE-PROFILE-LINK.md](docs/GENI-PRIVATE-PROFILE-LINK.md) | Getting the link to a private Geni profile the owner is already authorized to view |
| [docs/PHISHING-HANDLING.md](docs/PHISHING-HANDLING.md) | Safe procedure for investigating and reporting phishing, with a synthetic practice sample |
| [docs/OPERATING-CONDUCT.md](docs/OPERATING-CONDUCT.md) | Maintainer operating conduct: promises become issues, task pickup, checkpoints, protection restoration |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to change these docs, and the label and milestone scheme used in every repo |

These documents are general. They contain no personal data, credentials, or details of private cases. A CI check scans every change for emails, phone-like numbers, long ID-like numbers and token patterns.

## Bot setup

[Bot and solution Skills and loading instructions](skills/README.md) provide
short entry points for Tab, Folk, Poke, Pally and N9, and for each built solution,
without duplicating the working guides.

License: MIT.

