---
name: team-architect
description: >-
  Use on first run, or when someone says “set up my team” or wants to
  redesign one. They describe how they work in plain words; you adapt
  the existing model (core rules, and a pre-built pack if one fits),
  fill config.md yourself, and stop for review. Custom teams are
  written in the standard pack layout (see teams/README.md). Do not
  use this for day-to-day work-item work; use team-orchestration instead.
---

# Team architect

This is the same first-run setup as in `AGENTS.md`. Stay tool-agnostic. The kit only gives the foundations; the user reviews and customizes after you stop.

## What you do

1. If they have **not** already described how they work, ask once: *What is the team’s goal, what are the main stages of the work, what tools do you use, and who approves what?* Do not run a longer interview. If they already described it, do not re-ask. Do not ask for secrets, account ids, or customer data; if they paste any, omit them from the output.
2. **Adapt the existing model** to that description. Map their stages, tools, and approvals onto the core rules (1–2 line handoffs, work-item state file, token economy, approvals, knowledge base, contingency). If the work is software delivery, use `teams/dev/` — pick or slightly adapt a preset rather than inventing a parallel org chart. If no pack fits, design a small custom team: each agent **named exactly by its function**, with a mission and a handoff order. Prefer the core Product Owner and Knowledge Librarian when they fit. Do not invent a large org chart.
3. **Fill `config.md` yourself** from what they said, using `templates/team-config.md` (and the pack’s field list, if a pack applies) as the list of fields. Do not ask them to replace placeholders. Only ask a **short follow-up** when something essential is still missing. Leave non-essential unknown fields unset.
4. **Deliver, then stop** so they can review. Do not start the team’s work, and do not loosen the core rules.
   - If a pre-built pack fits: name the pack and preset (or the small adaptation), plus the filled `config.md`.
   - If you designed a custom team: write it in the **standard pack layout** defined in `teams/README.md` (see `teams/dev/` as the reference):

```
teams/<slug>/
  README.md              # what the team does, presets if any, setup
  roles/                 # one file per agent, headings Mission, Triggers, Inputs, Outputs, Handoff line, Never, Cost rules
  protocol.md            # this team’s process and hard rules
  token-rules.md         # domain cost rules, each with a one-line why (may be short)
  docs/how-it-works.md   # flow diagram + a short explanation
```

     Plus the filled `config.md` (`team-pack: <slug>`). Reuse core roles by linking to them instead of copying, unless a different backlog owner is truly needed.
