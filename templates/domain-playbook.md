# Domain playbook (pattern)

Use this outline when a role needs a repeatable, domain-specific procedure (for example a release checklist, an on-call incident, or a vendor integration). Keep it as plain Markdown. Put the filled playbook in `skills/<name>/SKILL.md` or in your team’s private docs — not in a ticket state file.

Do not copy product-specific runbooks into a public fork of this kit.

```
---
name: <playbook-name>
description: >-
  When to load this playbook (the situations, not the steps).
---

# <Playbook title>

## Rules agreed with the Owner
- What may run without approval (usually <staging> only).
- What always needs explicit Owner approval (production deploys, infra-destructive changes, merges).
- What must never appear in messages, PRs, ticket state files, or the knowledge base (secrets, personal / customer data).

## 1. Inputs
- What artifact or access you need, in what shape.
- Who provides it.

## 2. Prepare
- Checks and transforms before anything is applied.
- Known validation steps.

## 3. Destination
- Which account, project, or environment this run targets.

## 4. Staging run
- How to apply the playbook on `<staging>`.
- How to tell it finished and how to verify, without dumping sensitive payloads into the state file.

## 5. Reset (if needed)
- How to undo a staging run safely.

## 6. Production
- Stop and ask the Owner before this section.
- Short checklist only after approval.

## Pitfalls
- Mistakes this team has already made, and the decision that followed. No customer payloads.

## Decision log
- Date, decision, reason. Keep it short so later runs do not rediscover the same choice.
```
