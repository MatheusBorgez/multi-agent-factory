# SETUP.md

You are installing the Multi-Agent Factory kit into the user’s project and then running first-run team setup. Do this before any other work. **Do not clone the git repository.**

Default install directory: `.agent-team/` at the project root.

Kit sources:

- Release zip: `https://github.com/MatheusBorgez/multi-agent-factory/releases/latest/download/multi-agent-factory.zip`
- Raw files: `https://raw.githubusercontent.com/MatheusBorgez/multi-agent-factory/master/<path>`
- Releases page (manual): `https://github.com/MatheusBorgez/multi-agent-factory/releases`

## A. Get the kit onto disk

1. Detect whether you can run a shell (Unix: `curl` and `unzip` or `python3`; Windows: PowerShell).
2. **Shell available.** If `.agent-team/` (or the chosen dir) already exists and is non-empty, ask once whether to reuse it or pick another folder. Do not overwrite unless the user agrees. Then download the release zip and extract it into that folder (unwrap a single top-level directory if the zip has one). Unix: `curl -fsSL <zip-url> -o /tmp/maf.zip && unzip`. Windows: `Invoke-WebRequest` + `Expand-Archive`. If you can fetch `install.sh` or `install.ps1` from `master`, you may run those instead (`MAF_DIR` / `--dir` to choose the folder; `--force` or `MAF_FORCE=1` only with the user’s ok).
3. **No shell, but you can fetch URLs.** Fetch files on demand from the raw base above, starting with `AGENTS.md`, then core paths (`token-economy.md`, `protocol/`, `roles/`, `templates/`, `teams/README.md`, `skills/` as needed) and, once a pack is chosen, `teams/<pack>/`. Write them under `.agent-team/` if you can write files; otherwise keep them in context.
4. **Neither.** Tell the user to download `multi-agent-factory.zip` from the releases page, attach it or extract it into the project (e.g. `.agent-team/`), and come back. Then continue from B.

## B. First-run team setup

Read `.agent-team/AGENTS.md` (or the fetched `AGENTS.md`) and follow **First run (setup)** there. In short: if the user has not already described how they work, ask once (goal, main stages, tools, who approves what). Adapt that description to the core rules and, if it is software delivery, the Dev pack (`teams/dev/`); otherwise a small custom team in the standard pack layout. Fill `config.md` yourself. Only ask a short follow-up when something essential is missing. Then stop for review. Do not start the team’s work.

## C. Hook the project

So later sessions find the team, add a short pointer to the project’s tool entry file. **Never overwrite existing user content** — append only, and only if this pointer is not already present. If the file does not exist, create it with only the pointer.

- Default, Cursor, Codex, and most tools that auto-read `AGENTS.md`: the project’s `AGENTS.md` (not the kit’s copy inside `.agent-team/`).
- Claude Code: `CLAUDE.md` when the project already uses it; otherwise the project’s `AGENTS.md`.
- Other tools: see `adapters/` and use that tool’s usual project brief file, same append-only rule.

Pointer (change the path if the kit is not in `.agent-team/`):

```
## Multi-Agent Factory

This project uses the agent-team kit in `.agent-team/`. At the start of a session, read `.agent-team/AGENTS.md`. After setup, also use `.agent-team/config.md` and the one role file assigned to you.
```

Then stop. Tell the user what you installed, where it lives, and that they should review the generated team.
