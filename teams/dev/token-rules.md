# Dev pack token rules

Read this **once** in addition to the core [`token-economy.md`](../../token-economy.md). Do not reread it every turn. Each rule has a one-line why.

| Rule | Why |
| --- | --- |
| Always pass the model **explicitly** to coding jobs. Do not rely on a hidden default. | Silent upgrades to a costly model are hard to notice and harder to undo. |
| Default: a mid-range / cheap coding model at medium effort for product code; a cheap “auto” model for everything else (routing, state updates, light tests, ops, knowledge lookups). | Most turns are coordination, not hard coding. |
| One coding agent (or one cloud/background coding job) per ticket. | Two implementations of the same ticket diverge and waste review. |
| Split a product repo’s `AGENTS.md` (or equivalent) into small per-directory files, written terse. | Agents then open only the guide for the tree they are editing. |
| DevOps turns repeated environment, deploy, and infra flows into scripts and only acts by hand on conflicts or script errors. | A scripted path is one short turn; a manual path is a long one, every time. |
| The QA Tester does a **light, focused retest** against the ticket. A human does the final test. | A full exploratory pass by an agent is slow and still not the acceptance test. |
| The Code Reviewer uses the **minimal path**: the Dev opens the PR with a short essential description and asks for review in 1–2 lines with the PR link. The Code Reviewer forwards the PR to the team’s external review model if the team has one, returns the result, and writes one line in the state file. It does not reread the whole state file for context. | Review is for the diff; reloading the ticket story is optional and usually unnecessary. |
| Skip the Code Reviewer on simple changes (small, local, low risk). Record why in the state file and go to DevOps or QA Tester. | Review rounds are expensive when the risk is already low. |
| One review round by default; a second only if there are blockers. Non-blocking suggestions stay in the state file and do not come back for another review. | Suggestion ping-pong rarely changes the merge decision. |
| QA Tester correction loop: at most two rounds, then the Product Owner marks the ticket blocked and asks the Owner. | Endless fix/test cycles hide a requirements or design problem. |
| Commit messages include the ticket id and a short description. | Later agents can trace work without opening extra tools. |
| PR description is essential only: what changed and what is needed to validate it. | Code Reviewers and QA Testers should not hunt for intent. |
