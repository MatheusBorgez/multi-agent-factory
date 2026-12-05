# Adapter: Codex

“Codex” here means an OpenAI Codex-style coding agent or CLI that can read project files. Details vary by product and version. If something below does not match your tool, fall back to `adapters/generic-chat.md`.

## Setup

1. Many of these tools look for a file named `AGENTS.md` at the project root. If yours does, you can use this kit’s `AGENTS.md` as that entry point, or copy its “minimal reading” section into the `AGENTS.md` of your product repo and point at this kit.
2. Give the agent access to `config.md`, the one role file it is playing, and `<state-dir>`.
3. If you use the Reviewer’s minimal path, this is a common place to point `<review-model>`: the Dev opens the PR, the Reviewer forwards the PR URL to the review agent, and writes one line in the state file. You can do the same with any other review model; this kit does not require a particular one.
4. Pass the model explicitly when you start a job. Keep sub-agent effort low unless the Owner approved more.

## What not to assume

Do not assume a particular command name, a cloud-only workflow, or automatic ticket-tracker integration. Handoffs stay 1–2 lines in whichever chat or comment thread you already use.
