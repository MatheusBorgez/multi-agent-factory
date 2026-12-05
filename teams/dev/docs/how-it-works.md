# How the Dev pack works

Software delivery on top of the core chain of command: the Product Owner closes business rules with the human Owner and hands a ticket to a Dev. Complex changes go to the Code Reviewer (one round by default); simple ones skip review. Work that needs a `<staging>` environment goes through DevOps (staging is free; production and infra-destructive changes need Owner approval). The QA Tester does a light, focused retest; a human always does the final test. Failures go back to the Dev (at most two rounds). Passes go back to the Product Owner, who tells the Owner a human test is due.

Knowledge Librarian and Performance Optimizer are on call. They do not take the delivery baton unless the Product Owner assigns a ticket.

The hard rules (golden rule for branches and PRs, review path, approvals) are in [`../protocol.md`](../protocol.md).

```mermaid
flowchart TD
  Owner[Owner] -->|priorities, business rules, prod approval| PO[Product Owner]
  PO -->|rules closed| Dev[Bugfix / Feature Dev]
  Dev -->|complex change| Rev[Code Reviewer]
  Dev -->|simple change| Gate{Needs staging?}
  Rev -->|approved or suggestions only| Gate
  Rev -->|blocking after round 2| PO
  Gate -->|yes| DO[DevOps]
  Gate -->|no| QA[QA Tester]
  DO -->|available on staging| QA
  QA -->|fail + evidence| Dev
  QA -->|pass| PO
  PO -->|ready for human test| Owner
  Lib[Knowledge Librarian] -.->|answers from the knowledge base| Anyone[Any agent or owner]
  Opt[Performance Optimizer] -.->|optional, diagnose first| PO
```
