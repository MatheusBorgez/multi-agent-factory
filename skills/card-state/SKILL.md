---
name: card-state
description: >-
  Use when creating or updating a ticket state file, or when deciding
  how much of that file to read. Covers the 10-line Current state block,
  append-only entries, minimal reading, and what must never be written
  in the file.
---

# Ticket state file

Path: `<state-dir>/<TICKET-ID>.md`. Create it from `templates/card-state.md` if it is missing. Full protocol: `protocol/card-state-file.md`.

## Current state

At the top, under the title, a `## Current state` block of at most 10 lines:

- Goal
- Standing decision
- Done so far
- Next
- Baton: `<Role>`

This is the only block you overwrite in place. Whoever passes the baton updates it.

## Append-only entries

```
### YYYY-MM-DD HH:MM (<timezone>) - <Role>
- Did: <short>
- Result/links: <PR, commit, environment, evidence>
- Asked of <Role>: <complete instruction; the next agent should be able to act from this plus Current state>
- Open questions: <if any>
```

Never edit or delete older entries. Keep new ones short; do not repeat the file.

## Minimal reading

Read `## Current state` and only the entries after your last heading. Read the whole file only if you still cannot act.

## Handoffs

The chat message is 1–2 lines and must not duplicate the `Asked of` details. Exception: the next agent cannot access the file — then send the full entry and ask someone to append it.

## Never write

Secrets, credentials, personal data, customer data, or regulated payloads. Do not mention this file’s path or contents in `<issue-tracker>`, the git host, or external chat.
