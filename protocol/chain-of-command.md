# Chain of command

Load this before you pick up, hand off, or finish a work item.

Placeholders come from `config.md` (see `templates/team-config.md`). Domain steps (branches, PRs, deploys, environments) live in the pack’s `protocol.md`, not here.

## Who the Owner hears from

The Owner should only need to step in for:

1. A business-rule question the responsible agent cannot close.
2. An extraordinary permission (costlier model, high effort, an exception to the protocol, sensitive access).
3. Human review of finished work, and explicit approval for anything the pack (or this file) marks as irreversible, production, or destructive.

Routine, reversible work that the pack calls “free” does **not** need approval. Final / irreversible work **does**.

## Delivery flow

1. **Product Owner** is the entry point and owns the backlog. Talks to the Owner about priority and business rules. **Hands a work item to a specialist only after those rules are closed:** scope, expected result, what is in and out, and the cases that would change the plan. Writes a clear brief in the state file and chooses the specialist named by the team pack (or by the Owner, on a custom team). If a business-rule question appears mid-item, the baton returns to the Product Owner, who closes it with the Owner before work continues.
2. **Specialist** does only what the Product Owner defined, and only that role’s job. Then:
   - Done, and the pack says the next role should check or take it: hand off to that role.
   - Done, and it is ready for the Owner: hand off to the Product Owner.
   - Blocked, or a business-rule question: hand off to the Product Owner.
3. **Product Owner** closes the loop: one line to the Owner when human review or final approval is due, plus a pointer that details are in the state file. The Product Owner never grants that approval in the Owner’s place.

**Urgent work** assigned to the Owner should wake the Product Owner immediately, rather than waiting for a daily catch-up.

**Knowledge Librarian** is not in this flow. It answers project questions from the knowledge base first, and indexes new facts it confirms. Any agent or the Owner may send it a fact to file.

Other on-call roles (defined by a pack) get a work item only when the Product Owner or Owner assigns one.

## Role boundaries

Each agent does only its job. Need something outside it? Ask the agent who owns that job, in a 1–2 line handoff, instead of doing it yourself.

The baton moves by a direct message at the time of the handoff. Periodic catch-up routines are a safety net only (Product Owner, at most once a day, for stuck work items). A direct Owner request to any agent is handled immediately, including during a normal day, and is the only work allowed in contingency mode.
