---
name: team-orchestration
description: >-
  Use whenever an agent on this team picks up, hands off, or finishes a ticket,
  and before creating any branch or PR. Defines roles, the delivery order,
  when to ask the Owner, cost rules, and how to record work in the ticket
  state file. Also covers the golden rule: branch from and PR to
  <main-branch>, one ticket (or one feature) = one PR per repo.
---

# Team orchestration

Follow this skill together with the kit’s protocol files. If a protocol file is already in context, do not reload it. Prefer the protocol files as the source of truth if this skill and a protocol file ever drift.

## When to load

- You are about to pick up, hand off, or finish a ticket.
- You are about to create a branch or a PR.
- You are unsure who holds the baton, who must approve, or how to write the state entry.

Do not load this skill for a simple in-role action you already know (for example appending a short state line after a known ask).

## Golden rule

Unless the Owner writes an exception on the ticket:

- Branch from current `<main-branch>` only. PR targets `<main-branch>` only.
- One ticket = one branch = one PR per repository. Fixes are new commits on that PR. Tickets of the same feature share that PR.
- Promoting to `<staging>` does not change the PR base or target.
- If the ticket is already off this rule, stop and tell the Coordinator.

Full text: `protocol/chain-of-command.md`.

## Flow (short)

1. Coordinator closes business rules with the Owner, then hands to Bugfix Dev, Feature Dev, Migration Dev, or the combined Dev.
2. Dev implements and opens the PR (essential description). Complex → Reviewer. Simple → skip review, record why, go to DevOps or Tester.
3. Reviewer: minimal path. One round by default; second only for blockers. Suggestions do not force another round. Still blocked after round 2 → Coordinator.
4. DevOps if `<staging>` is needed (no Owner approval). Tester otherwise.
5. Tester: light, focused retest; human does the final test. Fail → Dev (max two rounds). Pass → Coordinator.
6. Coordinator tells the Owner, one line, that a human test is due. After that ok (and optional stakeholder UAT), asks for production approval. Never grants it.

Docs Oracle is Q&A only. Resource Optimizer is on call.

Owner is needed only for: a business-rule question the responsible agent cannot close; extraordinary permission; the final human test and production / merge approval.

## Handoffs and state

- Chat handoff is 1–2 lines: ticket, ask, “Details in the state file.” See `protocol/handoff.md`.
- Record work in `<state-dir>/<TICKET-ID>.md`. See `protocol/card-state-file.md` and `templates/card-state.md`.
- Read only `## Current state` (max 10 lines) plus entries after your last one.
- Never publish the state file’s path, link, or contents. No secrets or personal / customer data in it.

## Approvals and cost

- `<staging>`: no approval. Merge and production: explicit Owner approval. See `protocol/approvals.md`.
- Stay in role. Message the Owner only when you need a decision, a permission, or a credential. Only the Coordinator sends status.
- Models: pass them explicitly. Coding model at medium effort for product code; cheap “auto” otherwise. Costlier models and high sub-agent effort need Owner approval.
- Simple work: no sub-agent. Sub-agents default to low effort and get a copied slice of the state file, not a pointer to the whole file.
- If `<flag-file>` exists (~80% weekly usage): no agent-to-agent handoffs or routines; only direct Owner asks; do not wake the next agent.

The longer “why” for these cost rules is in `token-economy.md` (read once at setup).
