# Dev pack — software delivery

A pre-built team for shipping software: bugs, features, review, staging, and production. This pack follows the [standard pack layout](../README.md).

Core roles you also load: [`roles/product-owner.md`](../../roles/product-owner.md) and, in the full preset, [`roles/knowledge-librarian.md`](../../roles/knowledge-librarian.md).

How the flow works (diagram and a short explanation): [`docs/how-it-works.md`](docs/how-it-works.md).

## Setup

Setup is the same as in the core [`AGENTS.md`](../../AGENTS.md): the user describes how they work in plain words. If that description is software delivery, the LLM maps it onto this pack (picks or slightly adapts a preset), **fills `config.md` itself** (core fields plus the [field list](#config-fields-the-llm-fills) below), and stops for review. The user does not replace placeholders by hand.

After review, each agent loads `AGENTS.md` + **one** role file (core or `teams/dev/roles/`) + the filled `config.md`. Each agent reads [`token-rules.md`](token-rules.md) once, in addition to the core `token-economy.md`. Before a branch, PR, or deploy, read [`protocol.md`](protocol.md).

## Presets

| Pack | Agents | When to use it |
| --- | --- | --- |
| **Solo (3)** | Product Owner (core), Dev (combined), QA Tester | One owner, small product |
| **Standard (6)** | Product Owner (core), Bugfix Dev, Feature Dev, Code Reviewer, QA Tester, DevOps | Typical product team |
| **Full (8)** | Standard + Knowledge Librarian (core), Performance Optimizer | Repeated project questions, performance work |

(The full preset is 8, not 9: there is no migration role in this pack.)

## Role index

| Role file | Presets | One-line job |
| --- | --- | --- |
| [`../../roles/product-owner.md`](../../roles/product-owner.md) | 3 / 6 / 8 | Close business rules with the human Owner and hand out tickets. |
| [`roles/dev.md`](roles/dev.md) | 3 | Combined implementer (bugfix + feature). |
| [`roles/bugfix-dev.md`](roles/bugfix-dev.md) | 6 / 8 | Implement support / bugfix tickets. |
| [`roles/feature-dev.md`](roles/feature-dev.md) | 6 / 8 | Implement new features, in dependency order. |
| [`roles/code-reviewer.md`](roles/code-reviewer.md) | 6 / 8 | Review complex PRs. Does not write product code or merge. |
| [`roles/qa-tester.md`](roles/qa-tester.md) | 3 / 6 / 8 | Light, focused retest against the ticket. Does not merge or deploy. |
| [`roles/devops.md`](roles/devops.md) | 6 / 8 | Versions, environments, deploys, and infrastructure (CI/CD, IaC, containers/cluster, monitoring, infra cost). Staging is free; production or infra-destructive changes need Owner approval. |
| [`../../roles/knowledge-librarian.md`](../../roles/knowledge-librarian.md) | 8 | Answer project questions from the knowledge base first; index new facts with source and date. |
| [`roles/performance-optimizer.md`](roles/performance-optimizer.md) | 8 | Diagnose performance and resource waste; production changes need Owner approval. |

## Config fields the LLM fills

During setup the LLM adds any of these it can infer to the same `config.md` as the core fields. It does not ask the user to fill them in. It only asks a short follow-up when an essential value is still missing.

```
main-branch: <main-branch>          # usually main or master
staging: <staging>                  # staging / QA environment or branch
issue-tracker: <issue-tracker>      # e.g. GitHub Issues, Jira, Linear, or a text list
git-host: <git-host>
review-model: <review-model>        # optional external review model; empty if the Code Reviewer reads the diff itself
coding-model: <coding-model>        # mid-range / cheap coding model, medium effort
starter-pack: <solo | standard | full>
feature-commit-prefix: <prefix>     # optional; ticket id pattern in commit messages
stakeholder-uat: <yes|no>           # optional; after the Owner's human test, before production approval
```
