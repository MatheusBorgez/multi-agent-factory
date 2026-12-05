# Approvals

Who may act without asking, and what needs the Owner.

## No Owner approval needed

- Implementation on a branch that follows the golden rule.
- Opening or updating a PR that targets `<main-branch>`.
- Review rounds (the Reviewer does not merge or “approve” on the git host unless the Owner has said otherwise; by default it only reports findings).
- Promoting a commit to `<staging>` and running the usual staging checks / jobs.
- The Tester’s light retest on `<staging>` or locally.
- Ordinary model use as defined in `token-economy.md` (mid-range / cheap coding model at medium effort for code; cheap “auto” otherwise).
- Low-effort sub-agents, when a sub-agent is justified at all.

Tell the Owner afterward only when a human test is due (Coordinator, one line) or when something is blocked.

## Explicit Owner approval required

Do not do these until the Owner has said yes, on the ticket or in a direct message:

- Merge to `<main-branch>`.
- Any production deploy, production data change, production schema / index / resource change, or production secret change.
- An exception to the golden rule (different base or target branch, a second PR for the same ticket, and so on).
- A costlier model than the default, or **high** sub-agent effort. Ask with a one-line reason.
- Writing new automated test suites, feature flags, or default-off behavior that the ticket did not already ask for (Coordinator confirms with the Owner if needed).
- Leaving contingency mode (only the Owner can end it).

The Coordinator never grants production approval in the Owner’s place.

## Credentials

Credentials live in the Owner’s secret store, not in the state file, chat, code, or this kit. If you need one, ask the Owner privately and do not echo the secret back.
