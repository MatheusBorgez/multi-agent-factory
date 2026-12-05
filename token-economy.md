# Token economy

Read this **once** when you join the team. Do not reread it every turn. The one-line “Why” is the reason the rule exists.

These rules assume tokens (and paid usage) are scarce. Follow them even when the tool would let you read more.

## Reading

| Rule | Why |
| --- | --- |
| On a work turn, read only the ticket’s `## Current state` block and the entries after your own last one. | Full histories are long and mostly stale; the baton holder already summarized what matters. |
| Read the whole state file only if you cannot act from that slice. | Occasional catch-up is cheaper than a habit of full rereads. |
| Do not reload this kit, long README files, or old chat logs when the state file already answers the ask. | Duplicate context is the usual way teams blow the budget. |
| One role file per agent. Do not load other roles “for context.” | You do not need another agent’s mission to do your job. |
| Split a product repo’s `AGENTS.md` (or equivalent) into small per-directory files, written terse. | Agents then open only the guide for the tree they are editing. |

## Handoffs and messages

| Rule | Why |
| --- | --- |
| Agent-to-agent handoffs are 1–2 lines: ticket, ask, “Details in the state file.” | The next agent will open the file anyway; repeating evidence in chat doubles the cost. |
| Put hashes, times, counts, repro steps, evidence, and file paths only in the state file (`Asked of` field). | That field is the durable brief; the chat message is just a wake-up. |
| No “got it” or status pings between agents. | Acknowledgements do not move the baton and still cost a turn. |
| Only the Coordinator messages the Owner with status, and only in one line when a human test or a decision is actually due. | Unsolicited summaries burn quota and train the Owner to ignore the channel. |
| Other agents message the Owner only for a real decision, an extraordinary permission, or a credential. | Most questions are answered by the previous agent or the state file. |

## Work splitting

| Rule | Why |
| --- | --- |
| Simple tasks: do them yourself. Do not start a sub-agent. | A sub-agent reloads context from zero. |
| Sub-agents default to **low** effort. **High** effort needs explicit Owner approval, same as a costlier model. | High effort is a spend decision, not a quality default. |
| If you do start a sub-agent, brief it with the ask plus only the relevant state-file lines, copied. Never tell it to read the whole state file, this kit, or long docs. | The child should not rediscover what you already know. |
| One coding agent (or one cloud/background coding job) per ticket. | Two implementations of the same ticket diverge and waste review. |
| The Coordinator closes business rules with the Owner **before** handing a ticket to a Dev. Mid-ticket rule changes cause extra deploy and test cycles. | The expensive part is rework, not the first implementation. |
| DevOps turns repeated environment flows into scripts and only acts by hand on conflicts or script errors. | A scripted path is one short turn; a manual path is a long one, every time. |
| The Tester does a **light, focused retest** against the ticket. A human does the final test. | A full exploratory pass by an agent is slow and still not the acceptance test. |
| The Reviewer uses the **minimal path**: the Dev opens the PR with a short essential description and asks for review in 1–2 lines with the PR link. The Reviewer forwards the PR to the external review model if the team has one, returns the result, and writes one line in the state file. It does not reread the whole state file for context. | Review is for the diff; reloading the ticket story is optional and usually unnecessary. |
| Skip the Reviewer on simple changes (small, local, low risk). Record why in the state file and go to DevOps or Tester. | Review rounds are expensive when the risk is already low. |
| One review round by default; a second only if there are blockers. Non-blocking suggestions stay in the state file and do not come back for another review. | Suggestion ping-pong rarely changes the merge decision. |
| Tester correction loop: at most two rounds, then the Coordinator marks the ticket blocked and asks the Owner. | Endless fix/test cycles hide a requirements or design problem. |

## Models and spend

| Rule | Why |
| --- | --- |
| Always pass the model **explicitly** to coding jobs. Do not rely on a hidden default. | Silent upgrades to a costly model are hard to notice and harder to undo. |
| Default: a mid-range / cheap coding model at medium effort for product code; a cheap “auto” model for everything else (routing, state updates, light tests, ops). | Most turns are coordination, not hard coding. |
| A costlier model needs Owner approval and a one-line reason. | The Owner owns the budget. |
| Prefer event-driven work over polling loops. A safety-net check at most once a day is enough. | Polling turns do no work and still count. |
| Keep replies, state entries, PR descriptions, and review notes short. Edit only what the ticket needs. | Output tokens cost as much as input, and long notes get reread later. |
| If `<flag-file>` exists (~80% of the weekly budget), enter contingency: no handoffs, no routines, only direct Owner asks. | Saving a leftover slice of quota is more useful than finishing non-urgent agent loops. |

## Repo hygiene that saves later turns

| Rule | Why |
| --- | --- |
| Commit messages include the ticket id and a short description. | Later agents can trace work without opening extra tools. |
| PR description is essential only: what changed and what is needed to validate it. | Reviewers and Testers should not hunt for intent. |
| No secrets in the repo, the state file, or chat. | A leaked secret causes incident work that dwarfs any token saving. |
