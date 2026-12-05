# Adapter: Claude Code

Setup hints only. If your Claude Code build differs, fall back to `adapters/generic-chat.md`.

## Setup

1. Put this kit where the CLI can read it (in the project, or a well-known parent folder). Point the session at `AGENTS.md`.
2. Say “set up my team” and describe how you work in plain words. The agent follows the first-run section of `AGENTS.md`, fills `config.md` itself, and stops for review. You do not replace placeholders by hand.
3. Many Claude Code setups use a `CLAUDE.md` (or similar) file as the first project brief. If yours does, include `AGENTS.md` there, plus a pointer to the filled `config.md` and to **one** role file for that session or worktree. Keep it short.
4. If your build supports Agent Skills (`SKILL.md` with `name` and `description` frontmatter), you may copy `skills/team-orchestration` and `skills/work-item-state` into the project or user skills directory your install documents. `skills/team-architect` is for setup only. Do not also paste those skills in full into `CLAUDE.md` if they will be loaded automatically.
5. Work-item state lives in `<state-dir>`, shared across sessions. Teach the agent to read only `## Current state` plus new entries.

## Sessions

Prefer one session (or one worktree) per role, or at least remind the model of its role at the start of a work item. Do not load every role file at once.

Software teams: pass models explicitly when you start a coding session, following `teams/dev/token-rules.md`.

## What not to assume

Slash-command names, hooks, and MCP connectors vary. This kit does not require any of them.
