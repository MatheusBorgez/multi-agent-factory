# Adapter: Codex

“Codex” here means an OpenAI Codex-style coding agent or CLI that can read project files. Details vary by product and version. If something below does not match your tool, fall back to `adapters/generic-chat.md`.

## Setup

1. Many of these tools look for a file named `AGENTS.md` at the project root. If yours does, you can use this kit’s `AGENTS.md` as that entry point, or copy a short pointer to it into the product repo’s `AGENTS.md`.
2. Say “set up my team” and describe how you work in plain words. The agent follows the first-run section of `AGENTS.md`, fills `config.md` itself, and stops for review. You do not replace placeholders by hand.
3. After review, give each agent the filled `config.md`, the one role file it is playing (`roles/` or `teams/<pack>/roles/`), and `<state-dir>`.
4. If you use the Dev pack’s Code Reviewer minimal path, this is a common place to point `<review-model>`: the Dev opens the PR, the Code Reviewer forwards the PR URL to the review agent, and writes one line in the state file. You can do the same with any other review model; this kit does not require a particular one.
5. Pass the model explicitly when you start a coding job, following `teams/dev/token-rules.md` if you are on the Dev pack. Keep sub-agent effort low unless the Owner approved more.

## What not to assume

Do not assume a particular command name, a cloud-only workflow, or automatic ticket-tracker integration. Handoffs stay 1–2 lines in whichever chat or comment thread you already use.
