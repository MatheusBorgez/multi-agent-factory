# Adapter: Claude Code

Setup hints only. If your Claude Code build differs, fall back to `adapters/generic-chat.md`.

## Setup

1. Put this kit where the CLI can read it (in the project, or a well-known parent folder).
2. Many Claude Code setups use a `CLAUDE.md` (or similar) file as the first project brief. If yours does, copy or include `AGENTS.md` there, plus a pointer to `config.md` and to **one** role file for that session or worktree. Keep it short.
3. If your build supports Agent Skills (`SKILL.md` with `name` and `description` frontmatter), you may copy `skills/team-orchestration` and `skills/card-state` into the project or user skills directory your install documents. Do not also paste those skills in full into `CLAUDE.md` if they will be loaded automatically.
4. Ticket state lives in `<state-dir>`, shared across sessions. Teach the agent (in `CLAUDE.md` or the skill) to read only `## Current state` plus new entries.

## Sessions

Prefer one session (or one worktree) per role, or at least remind the model of its role at the start of a ticket. Do not load every role file at once.

Pass models explicitly when you start a coding session, following `token-economy.md`.

## What not to assume

Slash-command names, hooks, and MCP connectors vary. This kit does not require any of them.
