# Team config

Field list the **LLM fills** into `config.md` during setup, from the user’s description of how they work. Do not ask the user to replace placeholders by hand. Leave a field unset if it was not described and is not essential; ask one short follow-up only for something essential that is still missing.

Do not commit a filled `config.md` to a public remote.

Core fields (any team):

```
# config.md
owner: <owner>
team-pack: <dev | custom | pack-slug>
state-dir: <state-dir>              # shared folder the agents can write to
knowledge-dir: <knowledge-dir>      # e.g. knowledge/, or a separate docs repo
flag-file: <flag-file>              # e.g. <state-dir>/CONTINGENCY
timezone: <timezone>                # e.g. UTC or Europe/Berlin; use this label on timestamps
working-language: <working-language>  # default: English
default-model: <default-model>      # cheap "auto" model for ordinary turns
```

Pack-specific fields (branch names, environments, review models, and so on) are listed in that pack’s README. The LLM adds the ones it can infer to the same `config.md`.

All protocol files refer to these names in angle brackets.
