# AI Agent Team Kit

A **tool-agnostic, LLM-agnostic** playbook for running a small software team of AI agents. The core is plain Markdown: any model that can read files can follow it. No vendor, CLI, or issue tracker is required.

This is **phase 1**: a fixed starter team (roles, chain of command, ticket state file, and a token-economy playbook). **Phase 2** (draft) is a team-architect skill that interviews your field and generates a custom team.

Author: Matheus Borges. The kit is a generalized template; it is not tied to any company or product.

## Why it exists

Multi-agent setups waste tokens when every agent rereads long histories, writes essay-length handoffs, and uses expensive models by default. This kit encodes a cheap, strict process:

- Short handoffs; details live in a shared ticket state file.
- Minimal reading on every turn.
- A clear baton (who acts now).
- Owner approval only where it matters (merge / production / extra spend).

## 10-minute quickstart

1. **Copy this repo** into a folder your agents can read. Do not publish your filled `config.md` or live ticket state.
2. **Copy** [`templates/team-config.md`](templates/team-config.md) to `config.md` in the same folder (or next to your ticket state). Fill the placeholders: `<owner>`, `<main-branch>`, `<staging>`, `<issue-tracker>`, `<state-dir>`, `<timezone>`, `<flag-file>`.
3. **Pick a starter size:**

   | Pack | Agents | When to use it |
   | --- | --- | --- |
   | **Solo (3)** | Coordinator, Dev (combined), Tester | One owner, small product |
   | **Standard (6)** | Coordinator, Bugfix Dev, Feature Dev, Reviewer, Tester, DevOps | Typical product team |
   | **Full (9)** | Standard + Migration Dev, Docs Oracle, Resource Optimizer | Data imports, large-codebase Q&A, performance work |

4. **Load the kit into each agent** (see [How to load this into any LLM](#how-to-load-this-into-any-llm)). Each agent gets `AGENTS.md` + **one** role file + `config.md`. Do not paste the whole repo into the prompt.
5. **Read [`token-economy.md`](token-economy.md) once** per new agent, then stop rereading it.
6. **Open a ticket** in `<issue-tracker>` (or a text list). Create `<state-dir>/<TICKET-ID>.md` from [`templates/card-state.md`](templates/card-state.md).
7. **Run a dry handoff:** the Coordinator writes the closed business rules in the state file, updates **Current state**, and sends a 1–2 line message to the Dev. The Dev should be able to act without any other context.

You are ready when a ticket can move Coordinator → Dev → (Reviewer) → DevOps and/or Tester → Coordinator → Owner without anyone pasting a long recap.

## How to load this into any LLM

The kit has **no runtime**. You attach or point the model at files.

**Minimum context for a working agent:**

1. `AGENTS.md` (entry point — tells the model what else to read)
2. `config.md` (your placeholders)
3. Exactly one file in `roles/` (its job)
4. The ticket's state file, read as described in `protocol/card-state-file.md` (Current state + new entries only)

**When the agent will pick up, hand off, finish a ticket, or open a branch/PR**, it also reads `protocol/chain-of-command.md`, `protocol/handoff.md`, and, before merge or production, `protocol/approvals.md`.

Tool-specific hints (optional) live in [`adapters/`](adapters/). Use them only at setup time. If your tool already auto-reads a file named `AGENTS.md`, put this repo (or a pointer to it) where that tool looks.

In a plain chat with no file tools, paste the four minimum files at the start of that agent's conversation and keep the state file updated by hand or by the agent in a shared document.

## Flow

```mermaid
flowchart TD
  Owner[Owner] -->|priorities, business rules, prod approval| PO[Coordinator]
  PO -->|rules closed| Dev[Bugfix / Feature / Migration Dev]
  Dev -->|complex change| Rev[Reviewer]
  Dev -->|simple change| Gate{Needs staging?}
  Rev -->|approved or suggestions only| Gate
  Rev -->|blocking after round 2| PO
  Gate -->|yes| DO[DevOps]
  Gate -->|no| QA[Tester]
  DO -->|available on staging| QA
  QA -->|fail + evidence| Dev
  QA -->|pass| PO
  PO -->|ready for human test| Owner
  Oracle[Docs Oracle] -.->|Q and A only, not in the baton| Anyone[Any agent or owner]
  Opt[Resource Optimizer] -.->|optional, diagnose first| PO
```

Docs Oracle and Resource Optimizer are on call. They do not take the delivery baton unless the Coordinator assigns a ticket.

## What is in this repo

| Path | What it is |
| --- | --- |
| [`AGENTS.md`](AGENTS.md) | First file an LLM should read. Role index and minimal-reading rules. |
| [`roles/`](roles/) | One file per role: mission, triggers, inputs, outputs, handoff line, never-do, cost rules. |
| [`protocol/`](protocol/) | Chain of command, ticket state file, handoff format, approval gates. |
| [`templates/`](templates/) | Blank `config.md`, ticket state file, and a domain-playbook outline. |
| [`token-economy.md`](token-economy.md) | Cost playbook. Each rule has a one-line why. |
| [`skills/`](skills/) | Optional [Agent Skills](https://agentskills.io) wrappers for orchestration, state files, and the phase-2 architect. |
| [`adapters/`](adapters/) | Short, conservative notes for common tools. Not required. |

## Phase 2 (draft)

The skill [`skills/team-architect/SKILL.md`](skills/team-architect/SKILL.md) interviews the field, team size, and tools, then proposes agents and can generate role files. Use it when the starter packs do not fit. It is a draft: review every generated file before trusting it.

## Safety

- Never put secrets, credentials, personal data, or customer data in a ticket state file, a handoff, a PR body, or this repo.
- Do not publish `<state-dir>` or a filled `config.md`.
- The ticket state file is internal to the agents. Do not paste its path, a link to it, or its contents into the issue tracker, the git host, or any external chat.

## License

MIT. See [LICENSE](LICENSE).

---

## pt-BR

Este repositório é um kit **genérico e independente de ferramenta**: o núcleo é Markdown puro, para qualquer LLM conseguir ler e executar o fluxo. A fase 1 traz um time fixo (papéis, cadeia de comando, arquivo de estado do card e um guia para gastar menos tokens). A fase 2 (rascunho) é a skill `team-architect`, que entrevista o ramo e monta um time sob medida.

O mais importante no dia a dia: o [guia de economia de tokens](token-economy.md), o [início rápido](#10-minute-quickstart) e o arquivo de estado do card — o repasse entre agentes tem 1 ou 2 linhas; o detalhe fica no arquivo, não na mensagem.
