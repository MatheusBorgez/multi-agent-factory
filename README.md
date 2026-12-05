# AI Agent Team Kit

A kit for **any kind of AI agent team**. The core is plain Markdown: tool-agnostic, LLM-agnostic, and domain-agnostic. Any model that can read files can follow it — software delivery, or any other work. No vendor, CLI, or issue tracker is required.

The core gives you the foundations (roles that every team can use, chain of command, a work-item state file, a knowledge base, and a token-economy playbook). Domain packs live under `teams/`. On setup, you describe how you work in plain words; the LLM adapts this model to that description, fills the config, and stops so you can review.

Author: Matheus Borges. The kit is a generalized template; it is not tied to any company or product.

## Why it exists

Multi-agent setups waste tokens when every agent rereads long histories, writes essay-length handoffs, and uses expensive models by default. This kit encodes a cheap, strict process:

- Short handoffs; details live in a shared work-item state file.
- Minimal reading on every turn.
- A clear baton (who acts now).
- A knowledge base so repeated questions are answered from a dated, sourced entry, not by researching again.
- Owner approval only where it matters (irreversible work, production, extra spend). Team packs spell out what that means in their domain.

## Quickstart

1. **Copy this kit** into your project, or give it to your LLM (point it at [`AGENTS.md`](AGENTS.md); see [How to load this into any LLM](#how-to-load-this-into-any-llm)).
2. **Say “set up my team”** and describe how you work in plain words — the goal, the main stages, the tools, and who approves what. You do not fill in templates or replace placeholders.
3. **Review the team** the LLM generated (roles and a filled `config.md`). Ask it to change anything that’s off. Then start work.

The LLM maps your description onto the core rules and, if you ship software, onto the [Dev pack](teams/dev/). It only asks a short follow-up when something essential is missing. Details: the [first-run section](AGENTS.md#first-run-setup) of `AGENTS.md`.

## Pre-built teams

| Pack | For | Path |
| --- | --- | --- |
| **Dev** | Software delivery (presets in the pack README) | [`teams/dev/`](teams/dev/) |

That is the only pack in the repo today. To propose a new one (for example finance or HR), open an issue or a PR with a pack that follows the layout in [`teams/README.md`](teams/README.md). See also [CONTRIBUTING](CONTRIBUTING.md).

If no pack covers your work, setup still works: the LLM designs a custom team from your description, using the same core rules, and stops for you to review.

## How to load this into any LLM

The kit has **no runtime**. You attach or point the model at files.

**To set up:** give the model [`AGENTS.md`](AGENTS.md) (and access to this repo). Then describe how you work, as in the quickstart.

**On a working turn**, a running agent needs:

1. `AGENTS.md`
2. The `config.md` that setup already filled
3. Exactly one role file: `roles/<role>.md` (core) or `teams/<pack>/roles/<role>.md`
4. The work item’s state file, read as described in `protocol/work-item-state-file.md` (Current state + new entries only)

The Knowledge Librarian also needs `<knowledge-dir>` (the index first, then any entry it will use or update).

**When the agent will pick up, hand off, or finish a work item**, it also reads `protocol/chain-of-command.md` and `protocol/handoff.md`. Before irreversible, production, or high-spend work, it reads `protocol/approvals.md` and, if a pack is in use, that pack’s `protocol.md`.

Tool-specific hints (optional) live in [`adapters/`](adapters/). Use them only at setup time. If your tool already auto-reads a file named `AGENTS.md`, put this repo (or a pointer to it) where that tool looks.

In a plain chat with no file tools, paste `AGENTS.md` at the start, describe how you work, and keep the state file updated in a shared document.

## How the core works

The Product Owner owns the backlog, closes business rules with the human Owner, and hands each work item to a specialist. The specialist does only that job and hands back when done, blocked, or a rule is open. The Product Owner tells the Owner when human review or final approval is due, and never grants that approval itself. The Knowledge Librarian is on call for any team: it is not in the delivery baton, but any agent or the Owner can send it a fact to index.

Packs may add domain steps. For software delivery, see [`teams/dev/docs/how-it-works.md`](teams/dev/docs/how-it-works.md).

## What is in this repo

| Path | What it is |
| --- | --- |
| [`AGENTS.md`](AGENTS.md) | First file an LLM should read. First-run setup, core rules, then where to find the pack role. |
| [`roles/`](roles/) | Core roles: Product Owner, Knowledge Librarian. |
| [`protocol/`](protocol/) | Generic chain of command, work-item state file, handoff format, approval gates. |
| [`templates/`](templates/) | Field lists and file shapes the LLM fills during setup (work-item state, knowledge entry and index, team-config). |
| [`token-economy.md`](token-economy.md) | Generic cost playbook. Each rule has a one-line why. Domain rules live in the pack. |
| [`teams/`](teams/) | Domain packs. See [Pre-built teams](#pre-built-teams) and [`teams/README.md`](teams/README.md). |
| [`skills/`](skills/) | Optional [Agent Skills](https://agentskills.io) wrappers for orchestration, work-item state, and team-architect (the same first-run setup). |
| [`adapters/`](adapters/) | Short, conservative notes for common tools. Not required. |

## Safety

- Never put secrets, credentials, personal data, or customer data in a work-item state file, a knowledge entry, a handoff, or this repo.
- Do not publish `<state-dir>`, a live `<knowledge-dir>` with private project facts, or a filled `config.md`.
- The work-item state file is internal to the agents. Do not paste its path, a link to it, or its contents into a tracker, a git host, or any external chat.

## License

MIT. See [LICENSE](LICENSE).
