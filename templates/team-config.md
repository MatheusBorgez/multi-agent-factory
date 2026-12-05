# Team config

Copy this file to `config.md` (repo root or next to `<state-dir>`) and replace every `<placeholder>`. Do not commit a filled copy to a public remote.

```
# config.md
owner: <owner>
main-branch: <main-branch>          # usually main or master
staging: <staging>                  # staging / QA environment or branch
issue-tracker: <issue-tracker>      # e.g. GitHub Issues, Jira, Linear, or a text list
git-host: <git-host>
state-dir: <state-dir>              # shared folder the agents can write to
flag-file: <flag-file>              # e.g. <state-dir>/CONTINGENCY
timezone: <timezone>                # e.g. UTC or Europe/Berlin; use this label on timestamps
working-language: <working-language>  # default: English
starter-pack: <solo | standard | full>
review-model: <review-model>        # optional external review model; leave empty if the Reviewer reads the diff itself
coding-model: <coding-model>        # mid-range / cheap coding model, medium effort
default-model: <default-model>      # cheap "auto" model for non-code turns
```

Optional:

```
feature-commit-prefix: <prefix>     # e.g. a ticket id pattern in commit messages
stakeholder-uat: <yes|no>           # after the Owner's human test, before production approval
```

All protocol files refer to these names in angle brackets. If a value is missing, ask the Coordinator / Owner once, then write it here.
