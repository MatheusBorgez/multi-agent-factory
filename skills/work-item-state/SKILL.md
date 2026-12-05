---
name: work-item-state
description: >-
  Use when creating or updating a work-item state file, or when deciding
  how much of that file to read. Covers the 10-line Current state block,
  append-only entries, minimal reading, and what must never be written
  in the file.
---

# Work-item state file

Path: `<state-dir>/<WORK-ITEM-ID>.md`. Create it from `templates/work-item-state.md` if it is missing. Full protocol: `protocol/work-item-state-file.md`.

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
- Result/links: <pointer, environment, evidence — no secrets>
- Asked of <Role>: <complete instruction; the next agent should be able to act from this plus Current state>
- Open questions: <if any>
```

Never edit or delete older entries. Keep new ones short; do not repeat the file.

## Minimal reading

Read `## Current state` and only the entries after your last heading. Read the whole file only if you still cannot act.

## Handoffs

The message is 1–2 lines and must not duplicate the `Asked of` details. Exception: the next agent cannot access the file — then send the full entry and ask someone to append it.

## Never write

Secrets, credentials, personal data, customer data, or regulated payloads. Do not mention this file’s path or contents in a tracker, a git host, or external chat.
