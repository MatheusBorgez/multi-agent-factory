# Token economy

Read this **once** when you join the team. Do not reread it every turn. The one-line “Why” is the reason the rule exists.

These rules are **domain-agnostic**. If your `team-pack` has a `token-rules.md` (for example [`teams/dev/token-rules.md`](teams/dev/token-rules.md)), read that once too, for the extra rules of that domain.

These rules assume tokens (and paid usage) are scarce. Follow them even when the tool would let you read more.

## Reading

| Rule | Why |
| --- | --- |
| On a work turn, read only the work item’s `## Current state` block and the entries after your own last one. | Full histories are long and mostly stale; the baton holder already summarized what matters. |
| Read the whole state file only if you cannot act from that slice. | Occasional catch-up is cheaper than a habit of full rereads. |
| Do not reload this kit, long README files, or old conversation logs when the state file already answers the ask. | Duplicate context is the usual way teams blow the budget. |
| One role file per agent. Do not load other roles “for context.” | You do not need another agent’s mission to do your job. |
| Before researching a project question, the Knowledge Librarian checks `<knowledge-dir>/INDEX.md` and, if the entry is current, answers from it. | Re-reading a short sourced entry is cheaper than searching sources again. |
| When the Knowledge Librarian confirms a fact (in docs, project artifacts, work items, or a note from another agent or the Owner), it writes or updates an indexed entry with source and date. If a source later changes, it marks the entry stale and re-verifies. | The next ask should be a lookup, not a second investigation. |
| Other agents ask the Knowledge Librarian (or read the index) instead of re-exploring sources for a known question. | One library lookup beats N agents each repeating the search. |

## Handoffs and messages

| Rule | Why |
| --- | --- |
| Agent-to-agent handoffs are 1–2 lines: work-item id, ask, “Details in the state file.” | The next agent will open the file anyway; repeating evidence in the message doubles the cost. |
| Put hashes, times, counts, repro steps, evidence, and file paths only in the state file (`Asked of` field). | That field is the durable brief; the message is just a wake-up. |
| No “got it” or status pings between agents. | Acknowledgements do not move the baton and still cost a turn. |
| Only the Product Owner messages the Owner with status, and only in one line when a human review or a decision is actually due. | Unsolicited summaries burn quota and train the Owner to ignore the channel. |
| Other agents message the Owner only for a real decision, an extraordinary permission, or a credential. | Most questions are answered by the previous agent, the state file, or the knowledge base. |

## Work splitting

| Rule | Why |
| --- | --- |
| Simple tasks: do them yourself. Do not start a sub-agent. | A sub-agent reloads context from zero. |
| Sub-agents default to **low** effort. **High** effort needs explicit Owner approval, same as a costlier model. | High effort is a spend decision, not a quality default. |
| If you do start a sub-agent, brief it with the ask plus only the relevant state-file lines, copied. Never tell it to read the whole state file, this kit, or long docs. | The child should not rediscover what you already know. |
| The Product Owner closes business rules with the Owner **before** handing a work item to a specialist. Mid-item rule changes cause extra cycles of work. | The expensive part is rework, not the first pass. |

## Models and spend

| Rule | Why |
| --- | --- |
| A costlier model than the team default needs Owner approval and a one-line reason. | The Owner owns the budget. |
| Prefer event-driven work over polling loops. A safety-net check at most once a day is enough. | Polling turns do no work and still count. |
| Keep replies, state entries, and knowledge entries short. Edit only what the work item needs. | Output tokens cost as much as input, and long notes get reread later. |
| If `<flag-file>` exists (~80% of the weekly budget), enter contingency: no handoffs, no routines, only direct Owner asks. | Saving a leftover slice of quota is more useful than finishing non-urgent agent loops. |

## Hygiene

| Rule | Why |
| --- | --- |
| No secrets in the state file, the knowledge base, messages, or this kit. | A leaked secret causes incident work that dwarfs any token saving. |
