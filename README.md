<p align="center">
  <img src="assets/logo.png" alt="Multi-Agent Factory" width="480">
</p>

# AI Agent Team Kit

A kit for **any kind of AI agent team**. The core is plain Markdown: tool-agnostic, LLM-agnostic, and domain-agnostic. Any model that can read files can follow it — software delivery, or any other work.

On setup, you describe how you work in plain words; the LLM adapts this model, fills the config, and stops so you can review.

Author: Matheus Borges.

## Quickstart

Paste this into any AI:

```
Read https://raw.githubusercontent.com/MatheusBorgez/multi-agent-factory/master/SETUP.md and follow it to set up my AI team.
```

Or, from your project folder:

```sh
curl -fsSL https://raw.githubusercontent.com/MatheusBorgez/multi-agent-factory/master/install.sh | sh
```

PowerShell:

```powershell
irm https://raw.githubusercontent.com/MatheusBorgez/multi-agent-factory/master/install.ps1 | iex
```

Then open your AI and say “set up my team” and describe how you work.

Or download `multi-agent-factory.zip` from [Releases](https://github.com/MatheusBorgez/multi-agent-factory/releases) and extract it (for example into `.agent-team/`).

## Pre-built teams

| Pack | For | Path |
| --- | --- | --- |
| **Dev** | Software delivery | [`teams/dev/`](teams/dev/) |

That is the only pack in the repo today. To propose a new one, follow [`teams/README.md`](teams/README.md) and [CONTRIBUTING](CONTRIBUTING.md). If no pack covers your work, setup designs a custom team from your description and stops for review.

## How the core works

The Product Owner owns the backlog, closes business rules with the human Owner, and hands each work item to a specialist. The specialist does only that job and hands back when done, blocked, or a rule is open. The Product Owner tells the Owner when human review or final approval is due, and never grants that approval itself. The Knowledge Librarian is on call for any team: it answers from a sourced knowledge base first, and is not in the delivery baton.

Packs may add domain steps. For software delivery, see [`teams/dev/docs/how-it-works.md`](teams/dev/docs/how-it-works.md). First-run details: [`AGENTS.md`](AGENTS.md). Install details: [`SETUP.md`](SETUP.md).

## What is in this repo

| Path | What it is |
| --- | --- |
| [`SETUP.md`](SETUP.md) | One-step install instructions for an AI agent. |
| [`AGENTS.md`](AGENTS.md) | Entry point after install. First-run setup and core rules. |
| [`roles/`](roles/) | Core roles: Product Owner, Knowledge Librarian. |
| [`protocol/`](protocol/) | Chain of command, work-item state, handoff, approvals. |
| [`token-economy.md`](token-economy.md) | Generic cost playbook. Domain rules live in the pack. |
| [`teams/`](teams/) | Domain packs. |
| [`skills/`](skills/) | Optional Agent Skills wrappers. |
| [`adapters/`](adapters/) | Short notes for common tools. |

## Safety

- Never put secrets, credentials, personal data, or customer data in a work-item state file, a knowledge entry, a handoff, or this repo.
- Do not publish live state, a live knowledge base with private facts, or a filled `config.md`.

## License

MIT. See [LICENSE](LICENSE).
