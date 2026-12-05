# Adapter: generic chat

Use this when the agent is “just a model in a chat box” (a web LLM, a local model UI, or any tool you are not sure about). The kit does not depend on plugins.

## Setup (once per agent)

1. Start one conversation (or one saved preset) per role.
2. Paste, attach, or add to the system / custom instructions, in this order:
   - `AGENTS.md`
   - your filled `config.md`
   - that role’s file in `roles/`
3. Optionally paste `token-economy.md` in the first turn, then do not paste it again.
4. Keep a shared ticket state document the humans or the agents can edit: a file in `<state-dir>`, or a shared doc that mirrors `templates/card-state.md`. Someone must be able to update it.

## Each turn

- Paste or attach only `## Current state` and the entries after that agent’s last heading, plus the current ask.
- Send 1–2 line handoffs in whatever chat you use to wake the next role’s conversation. Do not paste the whole state file there if the next agent can open it.
- If the model cannot open files, the handoff must include the full new state entry (the exception in `protocol/handoff.md`).

## Branch and PR work

Do the git steps yourself, or in a separate coding tool, following the golden rule. Paste the PR link back into the state file. This adapter does not assume the chat can run a shell.
