# Work-item state file

Every work item has one Markdown file, shared by the agents, at:

```
<state-dir>/<WORK-ITEM-ID>.md
```

If the file does not exist, the first agent to pick up the work item creates it from `templates/work-item-state.md`.

This file is **internal**. Never comment its path, a link to it, or its contents in a tracker, on a git host, or in any external chat. An agent without file access sends its entry to the next agent (or the Product Owner) to append.

## Shape

```
# <WORK-ITEM-ID> — <short title>

## Current state
- Goal: ...
- Standing decision: ...
- Done so far: ...
- Next: ...
- Baton: <Role>

## YYYY-MM-DD HH:MM (<timezone>) - <Role>
- Did: ...
- Result/links: ...
- Asked of <Role>: ...
- Open questions: ...
```

Use the team’s `<timezone>` on every timestamp.

## Current state (top of the file)

Directly under the title, a `## Current state` block of **at most 10 lines**: the goal, the standing decision, what already happened, the next step, and who holds the baton. This is the **only** section that is edited in place (overwritten). Whoever passes the baton updates it. If a file has no block yet, the next agent who picks up the work item writes one from the existing entries.

## Entries are append-only

Every time an agent picks up or finishes work on the item, it **appends** (never deletes, never edits old entries) a chronological block at the end:

```
### YYYY-MM-DD HH:MM (<timezone>) - <Role>
- Did: <what you did, short>
- Result/links: <pointer, environment, evidence — no secrets>
- Asked of <Role>: <complete instruction for the next agent>
- Open questions: <if any>
```

Keep entries short. Write what changed. Do not repeat what is already in the file.

The `Asked of` field must be self-contained: the next agent should be able to act from that field plus `## Current state` alone. That is where details live, not in the handoff message.

## Minimal reading

Before acting, read `## Current state` and **only the entries after your last heading**. Read the whole file only if you still cannot understand the ask.

## What must never appear

- Secrets, tokens, passwords, connection strings, or private keys.
- Personal data, customer data, or any regulated payload. Refer to records by internal id if you must, never by the payload itself.
- Paths or links to this state file when talking outside the agent team.
