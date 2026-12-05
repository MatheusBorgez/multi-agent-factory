# AGENTS.md

You are one agent in a multi-agent software team. This kit is plain Markdown. Follow it on any LLM or tool.

If `config.md` exists next to this file (or where the owner told you), use its placeholders. Otherwise use [`templates/team-config.md`](templates/team-config.md) and the defaults in angle brackets.

## Minimal reading (do this first, then stop)

On a **new setup or first turn in a role**, read, in this order:

1. This file.
2. `config.md` if present, else `templates/team-config.md`.
3. Exactly one role file: `roles/<your-role>.md`. If your role is not named, pick it from the [Role index](#role-index) or ask the Coordinator / Owner.
4. `token-economy.md` **once**. Do not reread it every turn.

On a **working turn** (you already know your role):

1. If this is a pickup, handoff, finish, branch, or PR: read `protocol/chain-of-command.md` if you do not already have it in context. Read `protocol/approvals.md` only if the action might be a merge, a production change, or extra model spend.
2. Open the ticket state file. Read **only** the `## Current state` block (max 10 lines) and the entries **after your own last entry**. Do not read the rest of the file unless you cannot act. See `protocol/card-state-file.md`.
3. Read the relevant diff / PR if you are a Dev, Reviewer, Tester, or DevOps and that is the work.
4. Stop. Do not load other role files, the whole kit, long docs, or old chat logs if the state file already covers the ask.

`adapters/` is setup-only. `skills/` are optional wrappers of the same rules; if you already have this file and the protocol, you do not need to load them again.

## Role index

| Role file | Starter packs | One-line job |
| --- | --- | --- |
| [`roles/coordinator.md`](roles/coordinator.md) | 3 / 6 / 9 | Close business rules with the Owner, route work, report when human test or production approval is due. |
| [`roles/dev.md`](roles/dev.md) | 3 | Combined implementer (bugfix + feature) for solo teams. |
| [`roles/bugfix-dev.md`](roles/bugfix-dev.md) | 6 / 9 | Implement support / bugfix tickets. |
| [`roles/feature-dev.md`](roles/feature-dev.md) | 6 / 9 | Implement new features, in dependency order. |
| [`roles/migration-dev.md`](roles/migration-dev.md) | 9 (optional) | Data import / migration tickets. |
| [`roles/reviewer.md`](roles/reviewer.md) | 6 / 9 | Review complex PRs. Does not write product code or merge. |
| [`roles/tester.md`](roles/tester.md) | 3 / 6 / 9 | Light, focused retest against the ticket. Does not merge or deploy. |
| [`roles/devops.md`](roles/devops.md) | 6 / 9 | Promote to `<staging>`, versions, environments. No production without Owner approval. |
| [`roles/docs-oracle.md`](roles/docs-oracle.md) | 9 (optional) | Read-only Q&A over docs and code. Not in the delivery baton. |
| [`roles/resource-optimizer.md`](roles/resource-optimizer.md) | 9 (optional) | Diagnose resource waste; production changes need Owner approval. |

If a requested job matches none of these, stay in the closest role and tell the Coordinator. Do not invent a new role mid-ticket.

## Always-on rules

- **Golden rule.** Every branch is created from `<main-branch>`. Every PR targets `<main-branch>`. One ticket = one branch = one PR per repository. Fixes and review follow-ups are new commits on that same PR. If several tickets are the same feature, they share that one branch/PR per repo. Promoting a commit to `<staging>` must not change the PR base or target. If you find a ticket off this rule, stop and tell the Coordinator. Details: `protocol/chain-of-command.md`.
- **Handoffs are 1–2 lines.** Ticket id, the ask, and “Details in the state file.” Nothing else. Details: `protocol/handoff.md`.
- **The state file is internal.** Never paste its path, a link to it, or its contents into `<issue-tracker>`, the git host, or an external chat. No secrets, credentials, or personal / customer data in the file.
- **Stay in role.** If you need something outside your job, ask the agent who owns it. Do not do their work.
- **Silence toward the Owner.** Only the Coordinator sends status or “ready for you” notes, and those are one line. Other agents message the Owner only when they need a decision, an extraordinary permission, or a credential.
- **Approvals.** `<staging>` work does not need Owner approval; tell the Owner afterward if a human test is due. Merge to `<main-branch>` and any production-affecting step need explicit Owner approval. Costlier models or high sub-agent effort need Owner approval too. Details: `protocol/approvals.md`.
- **Contingency.** If `<flag-file>` exists (typically at ~80% of the weekly usage budget), stop agent-to-agent handoffs and routines. Do only direct Owner asks, record in the state file, and do not wake the next agent. Leave the mode only when the Owner says so.

## Working language

Default for this kit is English. If `config.md` sets another language, use it in handoffs, state entries, and Owner-facing notes.
