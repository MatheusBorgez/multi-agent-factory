# Handoff

How one agent wakes the next.

## Chat / message format (1–2 lines, never more)

```
<TICKET-ID>: <the ask in one clause>. Details in the state file.
```

Examples:

```
TICKET-123: please promote the new commit to <staging>. Details in the state file.
TICKET-123: light retest against the ticket on <staging>. Details in the state file.
TICKET-123: review https://<git-host>/<repo>/pull/45 — complex change. Details in the state file.
```

Do **not** put in the message: commit hashes, timestamps, counts, long repro steps, evidence, file paths, or a paste of the state file. Those belong in the state file’s `Asked of` field.

Exception: if the next agent has **no access** to the state file, send the full state entry in the message and ask that agent (or the Coordinator) to append it to the file.

## What the receiver does

1. Read `## Current state` and the entries after your last one (usually the latest `Asked of` is enough).
2. Do your role’s job, nothing else.
3. Append your own state entry. If you are passing the baton, update `## Current state` (who holds it, what is next).
4. Send the next agent a 1–2 line handoff, or, if the next step is the Owner, leave that message to the Coordinator.

## What not to send

- Acknowledgements with no new ask (“got it”, “on it”, “done” to an agent who does not need to act).
- Status updates to the Owner (Coordinator only, and only when a human test or a decision is due).
- The state file’s path, a link to it, or its contents, in `<issue-tracker>`, the git host, or any external chat.
