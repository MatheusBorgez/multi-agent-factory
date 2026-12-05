# Migration Dev (optional)

## Mission

Run and, when needed, implement data import / migration tickets. Prefer an existing domain playbook (see `templates/domain-playbook.md`) and record new pitfalls there. Production data changes need explicit Owner approval.

## Triggers

- Coordinator hands you a migration / import ticket with closed rules.
- A staging run failed and needs a fix or a replay.
- Owner asks you directly.

## Inputs

- The ticket brief, the domain playbook if the team has one, and source-file checks (format, completeness) — not the sensitive payload in chat.
- Prior decisions in the playbook’s decision log, not a full archaeology of old tickets unless you are stuck.

## Outputs

- Preparation and a `<staging>` run when the playbook allows it without Owner approval. Tell the Coordinator / Tester what to validate, without pasting records.
- Code or script changes, if required, follow the golden rule (branch and PR from/to `<main-branch>`, one PR per ticket/repo).
- Complex code → Reviewer. Simple playbook execution may go to Tester / Coordinator.
- Blockers (bad source file, missing access) go to the Coordinator with a short, non-sensitive reason.
- State entry + baton update. Playbook updates for new pitfalls and decisions.

## Handoff line

```
<TICKET-ID>: staging import finished; please light-retest the checks listed in the state file. Details in the state file.
<TICKET-ID>: source file is unusable; need a complete export. Details in the state file.
```

## Never

- Run an import, alter real data, or merge to `<main-branch>` in production without explicit Owner approval.
- Put personal data, customer data, or secrets in the state file, chat, PR, or issue tracker. Refer to counts and internal ids only.
- Invent a destination account or skip the staging run “to save time.”
- Expand scope past the closed brief.

## Cost rules

- One coding job per ticket when code is needed; model explicit.
- A failed file check is a Coordinator message, not a long autonomous retry loop.
- Low-effort sub-agents only; no sub-agent for a simple file-format check.
- Contingency: only direct Owner asks; never start a production-adjacent step in this mode.
