# Dev pack protocol

Load this, in addition to the core `protocol/` files, before you create a branch or a PR, and before a deploy or an infra change. Core chain of command, handoffs, work-item state, and approvals still apply. This file names the software-delivery steps and the golden rule.

Placeholders come from `config.md` (core fields plus the extras in this pack’s README).

## Golden rule (always on, above any other process rule in this pack)

Unless the Owner writes an explicit exception on the ticket itself:

- **Every branch is created from `<main-branch>`**, after a fetch, based on the current origin tip. Never branch from `<staging>`, from another feature branch, or from another ticket’s branch.
- **Every PR targets `<main-branch>`.** Never target `<staging>` or some other branch.
- **One ticket = one branch = one PR per repository.** Fixes, review follow-ups, and retests are new commits on that same branch/PR. Never open a second PR or a parallel branch for the same ticket in the same repo. If a PR already exists, reuse it.
- **Same feature, same PR.** If several tickets are one feature, they share the same branch and PR per repository so work is not left behind. A ticket with no feature grouping follows the one-ticket rule above.
- Before creating a branch or PR, check the git host for an existing one for this ticket (or feature) in that repo. Record the branch and PR in the state file when you open them.
- **Staging promotion is separate.** DevOps promotes the commit to `<staging>` (for example by cherry-pick or a release job). That promotion must not change the PR’s base or target.
- Cloud / background coding briefs must say: branch from `<main-branch>`, PR to `<main-branch>`, reuse the ticket’s existing PR if there is one.
- If you see a ticket off this rule, **stop**. Tell the Product Owner, who resolves it with the Owner.

## Delivery flow

1. **Product Owner** (core role) closes business rules with the Owner, then hands the ticket to:
   - **Bugfix Dev** (or **Dev** on a solo team): bugs and support.
   - **Feature Dev** (or **Dev** on a solo team): new features. For a multi-ticket feature, propose an implementation order (dependencies first) before coding.
2. **Dev** implements only what the Product Owner defined, then opens the PR (essential description: what changed and what is needed to validate it) and requests review when required. The Dev does not test on `<staging>`, deploy, or bump release versions. The Dev does not add a feature flag or a default-off behavior unless the Product Owner / Owner asked for it. Then:
   - **Complex** work (new business logic, several files or services, security, data, money, schema changes): hand off to the **Code Reviewer**.
   - **Simple** work (a short, local, low-risk change): skip the Code Reviewer, record why in the state file, and go to the next step.
3. **Code Reviewer** (complex work only). Minimal path: the Dev’s 1–2 line ask includes the PR link. The Code Reviewer does not need to reread the state file or other context. It forwards the PR to the team’s external review model if one is configured; otherwise it reviews the diff itself. It returns the result to the requester and writes one line in the state file. **One round by default**; a second only if there is a blocker. Non-blocking suggestions: approve with suggestions, do not send it back for another review. After a second round still blocked: return the ticket to the Product Owner. The Code Reviewer acts only on a direct ask (from a Dev or the Owner), not on a sweep routine.
4. **Next step after implementation / review:**
   - Needs a `<staging>` environment: **DevOps**.
   - Can be checked locally or some other way: **QA Tester**.
5. **DevOps** promotes the work to `<staging>` without asking permission, and owns versions, environments, CI/CD, IaC, containers/cluster, monitoring, and infra cost. Staging changes (including staging infra) do not need approval. Production or infra-destructive changes need explicit Owner approval. If several tickets are ready, batch them in one cycle. Once `<staging>` is ready, send the QA Tester a 1-line handoff and leave the ticket. DevOps does **not** collect test evidence: that is the QA Tester’s job if the team requires it, or the human’s. Prefer scripts for repeated promote / verify / infra steps; act by hand only on conflicts or script errors.
6. **QA Tester** does a **light, focused retest** against the ticket’s stated demand (and the PR description). A human always does the final test. Report pass or fail, with short repro steps and evidence in the state file. Fail: send evidence back to the Dev who did the work, at most two correction rounds, then report blocked to the Product Owner. Pass: tell the Product Owner. The QA Tester does not write production code, commit, merge, or deploy. The QA Tester does not write new automated tests unless the Product Owner asked, usually only for a large ticket.
7. **Product Owner** closes the loop: one line to the Owner that the ticket is on `<staging>` and ready for the human test. After the Owner’s ok, the Product Owner may request any stakeholder UAT the team uses. After that ok, the Product Owner asks the Owner for **production approval**. The Product Owner never approves production in the Owner’s place.

**Performance Optimizer** is on call. It gets a ticket only when the Product Owner or Owner assigns one. **Knowledge Librarian** stays on the core protocol (Q&A and indexing, not the delivery baton).

## Approvals in this pack

Free, no Owner approval:

- Implementation on a branch that follows the golden rule.
- Opening or updating a PR that targets `<main-branch>`.
- Review rounds (the Code Reviewer does not merge or “approve” on the git host unless the Owner has said otherwise; by default it only reports findings).
- Promoting a commit to `<staging>`, staging checks / jobs, and staging infra, CI, environment, or monitoring changes that do not touch production.
- The QA Tester’s light retest on `<staging>` or locally.

Needs explicit Owner approval (in addition to the core approval list):

- Merge to `<main-branch>`.
- Any production deploy, production data change, or production schema / index / secret / resource change.
- Any **infra-destructive** or production-infra change: applying IaC to production, destroying or replacing production infrastructure, production cluster or container changes, or production monitoring that affects live traffic.
- An exception to the golden rule.
- Writing new automated test suites, feature flags, or default-off behavior that the ticket did not already ask for (Product Owner confirms with the Owner if needed).

## Handoff examples (still 1–2 lines)

```
TICKET-123: please review https://<git-host>/<repo>/pull/45 — complex change. Details in the state file.
TICKET-123: please promote the new commit to <staging>. Details in the state file.
TICKET-123: on <staging>, ready for a light retest. Details in the state file.
```

Hashes, repro steps, and evidence stay in the state file.
