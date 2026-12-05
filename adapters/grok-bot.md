# Adapter: Grok Bot (and similar multi-bot workspaces)

Use this if you run several named bots in one workspace (each bot is a role) and they can share a filesystem or a document store. These are setup hints, not a product manual.

## Setup

1. Create one bot (or one assistant) per role in your starter pack. Put in its instructions: `AGENTS.md` (or a short pointer to it), `config.md`, and **that** role’s `roles/<role>.md`. Do not paste every role into every bot.
2. If the workspace supports skills or reusable workflows, install `skills/team-orchestration` and `skills/card-state` so every bot loads them when picking up a ticket or opening a PR. The phase-2 `skills/team-architect` is for setup only — do not give it to every bot as an always-on skill.
3. Give every bot write access to the same `<state-dir>`. That shared folder is the source of truth. Do not paste state-file paths into the issue tracker or the git host.
4. Wire handoffs to whatever “message another bot” or group-chat feature you have. The text is still 1–2 lines, per `protocol/handoff.md`.
5. Set `<flag-file>` to a path every bot can see. When weekly usage is near 80%, create that file and tell the bots; they should stop agent-to-agent work until the Owner says otherwise.

## Models

Pass the model explicitly for coding jobs. Use a mid-range / cheap coding model at medium effort for product code, and a cheap default for coordination, review forwarding, light tests, and ops. A costlier model needs Owner approval and a reason.

## What not to assume

Bot export links, avatar settings, and billing dashboards are workspace-specific. This kit does not depend on them. If you cannot message another bot directly, the Owner (or the Coordinator) can copy the 1–2 line handoff by hand.
