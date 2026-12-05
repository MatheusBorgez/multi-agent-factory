# Adapter: Cursor

This kit is plain Markdown. Cursor can read it like any other repo files. The notes below are setup hints, not a claim about every Cursor feature.

## Setup

1. Give each agent (or each chat) access to this kit folder, or add the folder to the workspace.
2. Point the agent at `AGENTS.md` as the first file to read. If you use project rules, a user rule, or a team rule, you can point that rule at `AGENTS.md` plus **one** role file. Do not drop the entire `roles/` directory into every agent’s always-on context.
3. Put a filled `config.md` where the agents can read it. Keep live ticket state in `<state-dir>`, not in a public repo.
4. Optional: copy or add the folders in `skills/` as project skills if your Cursor build uses the Agent Skills `SKILL.md` format (frontmatter `name` + `description`). If you are not sure, skip this — loading `AGENTS.md` and the protocol files is enough.
5. Coding jobs: pass the model explicitly, as in `token-economy.md`. One coding job per ticket. Default sub-agent effort is low.

## Per-role agents

If you run several Cursor agents or bots, give each one a single role file and the same `AGENTS.md`. They should share `<state-dir>` and hand off in 1–2 lines in your usual chat.

## What not to assume

Do not assume a built-in “import this kit” button, a specific cloud-agent API, or a specific model name. If a feature is missing, fall back to `adapters/generic-chat.md`.
