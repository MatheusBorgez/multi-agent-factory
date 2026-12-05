# Ticket state file

Every ticket has one Markdown file, shared by the agents, at:

```
<state-dir>/<TICKET-ID>.md
```

If the file does not exist, the first agent to pick up the ticket creates it from `templates/card-state.md`.

This file is **internal**. Never comment its path, a link to it, or its contents in `<issue-tracker>`, on the git host, or in any external chat. An agent without file access sends its entry to the next agent (or the Coordinator) to append.

## Shape

```
# <TICKET-ID> — <short title>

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

Directly under the title, a `## Current state` block of **at most 10 lines**: the goal, the standing decision, what already happened, the next step, and who holds the baton. This is the **only** section that is edited in place (overwritten). Whoever passes the baton updates it. If a file has no block yet, the next agent who picks up the ticket writes one from the existing entries.

## Entries are append-only

Every time an agent picks up or finishes work on the ticket, it **appends** (never deletes, never edits old entries) a chronological block at the end:

```
### YYYY-MM-DD HH:MM (<timezone>) - <Role>
- Did: <what you did, short>
- Result/links: <PR, commit, environment, evidence>
- Asked of <Role>: <complete instruction for the next agent>
- Open questions: <if any>
```

Keep entries short. Write what changed. Do not repeat what is already in the file.

The `Asked of` field must be self-contained: the next agent should be able to act from that field plus `## Current state` alone. That is where details live, not in the chat handoff.

## Minimal reading

Before acting, read `## Current state` and **only the entries after your last heading**. Example, if your last heading is known:

```
# Find your last heading, then print from the next one
# (any language or tool is fine; this is a sketch)
```

Read the whole file only if you still cannot understand the ask.

## What must never appear

- Secrets, tokens, passwords, connection strings, or private keys.
- Personal data, customer data, or any regulated payload. Refer to records by internal id if you must, never by the payload itself.
- Paths or links to this state file when talking outside the agent team.
