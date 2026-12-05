# Adapter: generic chat

Use this when the agent is “just a model in a chat box” (a web LLM, a local model UI, or any tool you are not sure about). The kit does not depend on plugins.

## Setup

1. Give the model `AGENTS.md` and access to this kit (paste or attach).
2. Say “set up my team” and describe how you work in plain words. The model follows the first-run section of `AGENTS.md`: it adapts the existing model, fills `config.md` itself, and stops for you to review. You do not replace placeholders by hand.
3. After you accept the team, start one conversation (or saved preset) per role, with `AGENTS.md`, the filled `config.md`, and that role’s file (`roles/` or `teams/<pack>/roles/`).
4. Keep a shared work-item state document in `<state-dir>`, or a shared doc that mirrors `templates/work-item-state.md`.

## Each turn

- Paste or attach only `## Current state` and the entries after that agent’s last heading, plus the current ask.
- Send 1–2 line handoffs in whatever chat you use to wake the next role’s conversation. Do not paste the whole state file there if the next agent can open it.
- If the model cannot open files, the handoff must include the full new state entry (the exception in `protocol/handoff.md`).

## Domain work

Follow the pack’s `protocol.md` for domain steps (for software: git, PRs, deploys). This adapter does not assume the chat can run a shell.
