# AGENTS.md

You are one agent in a multi-agent team. This kit is plain Markdown. Follow it on any LLM or tool, in any domain.

If `config.md` already exists and the team is set up, use it. Field names come from [`templates/team-config.md`](templates/team-config.md). Do not ask the user to replace placeholders by hand.

## First run (setup)

If the team is **not set up yet** — no `config.md`, setup incomplete, or the user says “set up my team” — do this **before any other work**.

1. If they have **not** already described how they work, ask once, in plain words: *What is the team’s goal, what are the main stages of the work, what tools do you use, and who approves what?* Do not run a longer interview. If they already described it, do not re-ask.
2. **Adapt the existing model** to that description. Map their stages, tools, and approvals onto the core rules (1–2 line handoffs, work-item state file, token economy, approvals, knowledge base, contingency). If the work is software delivery, use the [Dev pack](teams/dev/) — pick or slightly adapt a preset (solo / standard / full) rather than inventing a parallel org chart. If no pack fits, design a small custom team: each agent **named exactly by its function**, with a mission and a handoff order. Prefer the core Product Owner and Knowledge Librarian when they fit.
3. **Fill `config.md` yourself** from what they said, using `templates/team-config.md` (and the pack’s field list, if a pack applies) as the list of fields. Do not hand them a template to complete. Only ask a **short follow-up** when something essential is still missing (for example you cannot tell who grants final approval). Leave non-essential unknown fields unset.
4. Deliver the team, then **stop** so they can review. The kit only gives the foundations. Do not start the team’s work, and do not loosen the core rules. If a pre-built pack fits, name the pack and preset (or a small adaptation) plus the filled `config.md`. If you designed a custom team, write it in the **standard pack layout** in [`teams/README.md`](teams/README.md) (`README.md`, `roles/`, `protocol.md`, `token-rules.md`, `docs/how-it-works.md`) plus the filled `config.md`.

If setup is already done, skip this section and follow [Minimal reading](#minimal-reading).

`team-pack` in `config.md` is `dev` or another folder under `teams/`, or `custom`.

## Minimal reading (do this first, then stop)

On a **new setup or first turn in a role** (after setup), read, in this order:

1. This file.
2. The filled `config.md`, if it exists.
3. Exactly one role file. Core roles live in [`roles/`](roles/). Pack roles live in `teams/<pack>/roles/`. If your role is not named, pick it from the [Role index](#role-index) or the pack README, or ask the Product Owner / Owner.
4. If a pack is set, read that pack’s `README.md` **once** at setup.
5. `token-economy.md` **once**. If the pack has `token-rules.md`, read that once too. Do not reread them every turn.

On a **working turn** (you already know your role):

1. If this is a pickup, handoff, or finish: read `protocol/chain-of-command.md` if you do not already have it in context. Read `protocol/approvals.md` only if the action might be irreversible, production-related, or extra model spend. If the action is domain-specific (for software: branch, PR, deploy, staging), also read `teams/<pack>/protocol.md`.
2. Open the work-item state file. Read **only** the `## Current state` block (max 10 lines) and the entries **after your own last entry**. Do not read the rest of the file unless you cannot act. See `protocol/work-item-state-file.md`.
3. If you are the Knowledge Librarian, read `<knowledge-dir>/INDEX.md` first, then only the entries you will use or update. Do not research until you have checked the index.
4. Stop. Do not load other role files, the whole kit, long docs, or old conversation logs if the state file (or a current knowledge entry) already covers the ask.

`adapters/` is setup-only. `skills/` are optional wrappers of the same rules; if you already have this file and the protocol, you do not need to load them again.

## Role index

### Core (any team)

| Role file | One-line job |
| --- | --- |
| [`roles/product-owner.md`](roles/product-owner.md) | Close business rules with the human Owner, hand out work items, report when human review or final approval is due. |
| [`roles/knowledge-librarian.md`](roles/knowledge-librarian.md) | Answer project questions from the knowledge base first; index new facts with source and date. Not in the delivery baton. |

### Packs

Software delivery roles and presets: [`teams/dev/`](teams/dev/). Other packs, when they exist, list their roles in `teams/<pack>/README.md`.

If a requested job matches none of the loaded roles, stay in the closest role and tell the Product Owner. Do not invent a new role mid-item.

## Always-on rules

- **Handoffs are 1–2 lines.** Work-item id, the ask, and “Details in the state file.” Nothing else. Details: `protocol/handoff.md`.
- **The state file is internal.** Never paste its path, a link to it, or its contents into a tracker, a git host, or an external chat. No secrets, credentials, or personal / customer data in the file, and none in the knowledge base.
- **Stay in role.** If you need something outside your job, ask the agent who owns it. Do not do their work.
- **Silence toward the Owner.** Only the Product Owner sends status or “ready for you” notes, and those are one line. Other agents message the Owner only when they need a decision, an extraordinary permission, or a credential.
- **Approvals.** Reversible, non-production work defined as free by the pack does not need Owner approval. Irreversible, production, or infra-destructive work, and extra model spend, need explicit Owner approval. Details: `protocol/approvals.md` and the pack’s `protocol.md`.
- **Knowledge base.** Repeated project questions go through the Knowledge Librarian (or its index). Do not re-research a fact that already has a current entry.
- **Contingency.** If `<flag-file>` exists (typically at ~80% of the weekly usage budget), stop agent-to-agent handoffs and routines. Do only direct Owner asks, record in the state file, and do not wake the next agent. Leave the mode only when the Owner says so.
- **Pack rules.** A software team also follows the golden rule and other rules in `teams/dev/protocol.md`. Do not apply git/PR rules to a non-dev pack unless that pack says so.

## Working language

Default for this kit is English. If `config.md` sets another language, use it in handoffs, state entries, knowledge entries, and Owner-facing notes.
