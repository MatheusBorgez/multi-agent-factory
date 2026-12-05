# Adapter: Grok Bot (and similar multi-bot workspaces)

Use this if you run several named bots in one workspace (each bot is a role) and they can share a filesystem or a document store. These are setup hints, not a product manual.

## Setup

1. Give one bot `AGENTS.md` and access to this kit. Say “set up my team” and describe how you work in plain words. It follows the first-run section of `AGENTS.md`, fills `config.md` itself, and stops for review. You do not replace placeholders by hand.
2. After you accept the team, create one bot (or one assistant) per role. Put in its instructions: `AGENTS.md` (or a short pointer to it), the filled `config.md`, and **that** role’s file (`roles/` or `teams/<pack>/roles/`). Do not paste every role into every bot.
3. If the workspace supports skills or reusable workflows, install `skills/team-orchestration` and `skills/work-item-state` so every bot loads them when picking up a work item. The `skills/team-architect` skill is for setup only — do not give it to every bot as an always-on skill.
4. Give every bot write access to the same `<state-dir>`. That shared folder is the source of truth. Do not paste state-file paths into a tracker or a git host.
5. Wire handoffs to whatever “message another bot” or group-chat feature you have. The text is still 1–2 lines, per `protocol/handoff.md`.
6. Set `<flag-file>` to a path every bot can see. When weekly usage is near 80%, create that file and tell the bots; they should stop agent-to-agent work until the Owner says otherwise.

## Models

Pass the model explicitly for coding jobs if you use the Dev pack (see `teams/dev/token-rules.md`). A costlier model needs Owner approval and a reason.

## What not to assume

Bot export links, avatar settings, and billing dashboards are workspace-specific. This kit does not depend on them. If you cannot message another bot directly, the Owner (or the Product Owner) can copy the 1–2 line handoff by hand.
