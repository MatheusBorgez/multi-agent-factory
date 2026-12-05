---
name: team-orchestration
description: >-
  Use whenever an agent on this team picks up, hands off, or finishes a
  work item. Defines the generic chain of command, when to ask the Owner,
  cost rules, and how to record work in the work-item state file. For a
  software team, also load teams/dev/protocol.md before a branch, PR, or
  deploy. Do not use this for first-run team setup — use team-architect
  or the First run section of AGENTS.md.
---

# Team orchestration

Follow this skill together with the kit’s core protocol files. If a protocol file is already in context, do not reload it. Prefer the protocol files as the source of truth if this skill and a protocol file ever drift. If `team-pack` is set, also follow `teams/<pack>/protocol.md` for domain steps.

## When to load

- You are about to pick up, hand off, or finish a work item.
- You are unsure who holds the baton, who must approve, or how to write the state entry.

Do not load this skill for first-run setup, or for a simple in-role action you already know (for example appending a short state line after a known ask).

## Flow (short)

1. Product Owner closes business rules with the Owner, then hands to the specialist named by the pack (or by the custom team).
2. Specialist does only that job and hands on: to the next role the pack names, back to the Product Owner if blocked or a rule is open, or to the Product Owner when the Owner must review or approve.
3. Product Owner tells the Owner, one line, when human review or final approval is due. Never grants it.

Knowledge Librarian is on call: answers from the knowledge base first, and indexes new facts.

Owner is needed only for: a business-rule question the responsible agent cannot close; extraordinary permission; human review; and approval of irreversible, production, or infra-destructive work.

Software delivery adds the golden rule, review path, staging, and QA retest in `teams/dev/protocol.md`.

## Handoffs and state

- Handoff is 1–2 lines: work-item id, ask, “Details in the state file.” See `protocol/handoff.md`.
- Record work in `<state-dir>/<WORK-ITEM-ID>.md`. See `protocol/work-item-state-file.md` and `templates/work-item-state.md`.
- Read only `## Current state` (max 10 lines) plus entries after your last one.
- Never publish the state file’s path, link, or contents. No secrets or personal / customer data in it, or in the knowledge base.

## Approvals and cost

- Reversible work the pack calls free: no approval. Irreversible, production, and infra-destructive changes: explicit Owner approval. See `protocol/approvals.md` and the pack protocol.
- Stay in role. Message the Owner only when you need a decision, a permission, or a credential. Only the Product Owner sends status.
- Costlier models and high sub-agent effort need Owner approval. Simple work: no sub-agent. Sub-agents default to low effort and get a copied slice of the state file.
- Project questions: Knowledge Librarian checks the index first and files new facts with source and date.
- If `<flag-file>` exists (~80% weekly usage): no agent-to-agent handoffs or routines; only direct Owner asks; do not wake the next agent.

The longer “why” is in `token-economy.md` and, for software, `teams/dev/token-rules.md` (read once at setup).
