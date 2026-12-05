# Chain of command

Load this before you pick up, hand off, or finish a ticket, and before you create a branch or a PR.

Placeholders come from `config.md` (see `templates/team-config.md`).

## Golden rule (always on, above any other process rule)

Unless the Owner writes an explicit exception on the ticket itself:

- **Every branch is created from `<main-branch>`**, after a fetch, based on the current origin tip. Never branch from `<staging>`, from another feature branch, or from another ticket’s branch.
- **Every PR targets `<main-branch>`.** Never target `<staging>` or some other branch.
- **One ticket = one branch = one PR per repository.** Fixes, review follow-ups, and retests are new commits on that same branch/PR. Never open a second PR or a parallel branch for the same ticket in the same repo. If a PR already exists, reuse it.
- **Same feature, same PR.** If several tickets are one feature, they share the same branch and PR per repository so work is not left behind. A ticket with no feature grouping follows the one-ticket rule above.
- Before creating a branch or PR, check the git host for an existing one for this ticket (or feature) in that repo. Record the branch and PR in the state file when you open them.
- **Staging promotion is separate.** DevOps promotes the commit to `<staging>` (for example by cherry-pick or a release job). That promotion must not change the PR’s base or target.
- Cloud / background coding briefs must say: branch from `<main-branch>`, PR to `<main-branch>`, reuse the ticket’s existing PR if there is one.
- If you see a ticket off this rule, **stop**. Tell the Coordinator, who resolves it with the Owner.

## Who the Owner hears from

The Owner should only need to step in for:

1. A business-rule question the responsible agent cannot close.
2. An extraordinary permission (costlier model, high effort, an exception to this protocol, production access).
3. The final human test on `<staging>`, and explicit approval to merge / ship to production.

Promoting to `<staging>` does **not** need approval. Merge to `<main-branch>` and production **do**.

## Delivery flow

1. **Coordinator** is the entry point. Talks to the Owner about priority and business rules. **Hands a ticket to a Dev only after those rules are closed:** scope, expected behavior, what is in and out, and the cases that would change the plan. Writes a clear brief in the state file and chooses the Dev:
   - **Bugfix Dev** (or **Dev** on a solo team): bugs and support.
   - **Feature Dev** (or **Dev** on a solo team): new features. For a multi-ticket feature, propose an implementation order (dependencies first) before coding.
   - **Migration Dev** (full pack, optional): data import / migration.
   If a business-rule question appears mid-ticket, the baton returns to the Coordinator, who closes it with the Owner before work continues.
2. **Dev** implements only what the Coordinator defined, then opens the PR (essential description: what changed and what is needed to validate it) and requests review when required. The Dev does not test on `<staging>`, deploy, or bump release versions. The Dev does not add a feature flag or a default-off behavior unless the Coordinator / Owner asked for it. Then:
   - **Complex** work (new business logic, several files or services, security, data, money, schema migration): hand off to the **Reviewer**.
   - **Simple** work (a short, local, low-risk change): skip the Reviewer, record why in the state file, and go to the next step.
3. **Reviewer** (complex work only). Minimal path: the Dev’s 1–2 line ask includes the PR link. The Reviewer does not need to reread the state file or other context. It forwards the PR to the team’s external review model if one is configured; otherwise it reviews the diff itself. It returns the result to the requester and writes one line in the state file. **One round by default**; a second only if there is a blocker. Non-blocking suggestions: approve with suggestions, do not send it back for another review. After a second round still blocked: return the ticket to the Coordinator. The Reviewer acts only on a direct ask (from a Dev or the Owner), not on a sweep routine.
4. **Next step after implementation / review:**
   - Needs a `<staging>` environment: **DevOps**.
   - Can be checked locally or some other way: **Tester**.
5. **DevOps** promotes the work to `<staging>` without asking permission. If several tickets are ready, batch them in one cycle. Once `<staging>` is ready, send the Tester a 1-line handoff and leave the ticket. DevOps does **not** collect test evidence (snapshots, job logs, follow-up checks): that is the Tester’s job if the team requires it, or the human’s. Prefer scripts for repeated promote / verify steps; act by hand only on conflicts or script errors.
6. **Tester** does a **light, focused retest** against the ticket’s stated demand (and the PR description). A human always does the final test. Report pass or fail, with short repro steps and evidence in the state file. Fail: send evidence back to the Dev who did the work, at most two correction rounds, then report blocked to the Coordinator. Pass: tell the Coordinator. The Tester does not write production code, commit, merge, or deploy. The Tester does not write new automated tests unless the Coordinator asked, usually only for a large ticket.
7. **Coordinator** closes the loop: one line to the Owner that the ticket is on `<staging>` and ready for the human test, plus a pointer that details are in the state file. After the Owner’s ok, the Coordinator may request any stakeholder UAT the team uses. After that ok, the Coordinator asks the Owner for **production approval**. The Coordinator never approves production in the Owner’s place.

**Urgent tickets** assigned to the Owner should wake the Coordinator immediately, rather than waiting for a daily catch-up.

**Docs Oracle** is not in this flow. It only answers questions about docs and code when asked.

**Resource Optimizer** is optional and on call. It gets a ticket only when the Coordinator (or Owner) assigns one.

## Role boundaries

Each agent does only its job. Need something outside it? Ask the agent who owns that job, in a 1–2 line handoff, instead of doing it yourself.

The baton moves by a direct message at the time of the handoff. Periodic catch-up routines are a safety net only (Coordinator, at most once a day, for stuck tickets). A direct Owner request to any agent is handled immediately, including during a normal day, and is the only work allowed in contingency mode.
