# Adapter: Cursor

This kit is plain Markdown. Cursor can read it like any other repo files. The notes below are setup hints, not a claim about every Cursor feature.

## Setup

1. Give the agent access to this kit folder, or add the folder to the workspace, and point it at `AGENTS.md`.
2. Say “set up my team” and describe how you work in plain words. The agent follows the first-run section of `AGENTS.md`: it adapts the existing model, fills `config.md` itself, and stops for you to review. You do not replace placeholders by hand.
3. After review, each agent (or chat) gets `AGENTS.md` plus **one** role file (`roles/` or `teams/<pack>/roles/`) and the filled `config.md`. Do not drop every role directory into every agent’s always-on context. Keep live work-item state in `<state-dir>`, not in a public repo.
4. Optional: copy or add the folders in `skills/` as project skills if your Cursor build uses the Agent Skills `SKILL.md` format (frontmatter `name` + `description`). If you are not sure, skip this — loading `AGENTS.md` and the protocol files is enough.
5. Sub-agents default to low effort. Software teams: pass the coding model explicitly, as in `teams/dev/token-rules.md`, and use one coding job per ticket.

## Per-role agents

If you run several Cursor agents or bots, give each one a single role file and the same `AGENTS.md`. They should share `<state-dir>` and hand off in 1–2 lines in your usual chat.

## What not to assume

Do not assume a built-in “import this kit” button, a specific cloud-agent API, or a specific model name. If a feature is missing, fall back to `adapters/generic-chat.md`.
