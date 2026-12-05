# Handoff

How one agent wakes the next.

## Message format (1–2 lines, never more)

```
<WORK-ITEM-ID>: <the ask in one clause>. Details in the state file.
```

Examples:

```
ITEM-123: rules are closed; please take this work. Details in the state file.
ITEM-123: blocked on a business rule; please close it with the Owner. Details in the state file.
```

A team pack may add domain examples (PR links, environments) in its `protocol.md`. Those details still belong in the state file, not in a longer message.

Do **not** put in the message: hashes, timestamps, counts, long repro steps, evidence, file paths, or a paste of the state file. Those belong in the state file’s `Asked of` field.

Exception: if the next agent has **no access** to the state file, send the full state entry in the message and ask that agent (or the Product Owner) to append it to the file.

## What the receiver does

1. Read `## Current state` and the entries after your last one (usually the latest `Asked of` is enough).
2. Do your role’s job, nothing else.
3. Append your own state entry. If you are passing the baton, update `## Current state` (who holds it, what is next).
4. Send the next agent a 1–2 line handoff, or, if the next step is the Owner, leave that message to the Product Owner.

## What not to send

- Acknowledgements with no new ask (“got it”, “on it”, “done” to an agent who does not need to act).
- Status updates to the Owner (Product Owner only, and only when a human review or a decision is due).
- The state file’s path, a link to it, or its contents, in a tracker, a git host, or any external chat.
