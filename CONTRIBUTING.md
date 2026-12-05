# Contributing

This kit must stay **universal**: plain Markdown first, no required tool, no vendor lock-in.

## Rules

- Write in English. A short translation block is allowed only in `README.md`.
- Keep files terse. Prefer lists and tables over prose.
- Put tool-specific notes only in `adapters/`. If you are unsure a tool has a feature, say so or keep the note generic. Do not invent capabilities.
- Do not add product, company, person, infrastructure, or account details. Use placeholders like `<owner>`, `<main-branch>`, `<staging>`, `<issue-tracker>`, `<state-dir>`.
- Do not commit secrets, live ticket state, or a filled `config.md`.
- New roles go in `roles/<role>.md` using the same headings as the existing files, and get a line in the `AGENTS.md` role index and the README starter table if they belong in a pack.
- Protocol changes should be reflected in `skills/team-orchestration/SKILL.md` so the skill and the protocol do not drift.
- Phase-2 generation (`skills/team-architect`) must still emit files that follow these rules.

## Suggested change flow

1. Edit the Markdown.
2. Search the repo (case-insensitive) for private or specific names you may have leaked.
3. Open a PR against `<main-branch>` of this repo, once it is published.

## License

By contributing, you agree your changes are licensed under the MIT License in `LICENSE`.
