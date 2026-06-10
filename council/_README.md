# ~/.claude/council/

Per-project state for the standing council deliberation system.

## Layout

```
council/
  _meta/                      # Source of truth (read by skill + subagents)
    agent_template.md         # Required structure for all council agent files
    contracts.md              # Cross-agent output contracts
    guilds.md                 # T1 → T3 sponsorship map
    models.md                 # Sonnet vs opus assignment policy
    phases.json               # Phase definitions + default subscribers
    registry.md               # All council agents indexed (auto-maintained by lint)
  PROJECT_TEMPLATE/           # Skeleton copied on first convene of a new project
    brief.md
    roster.md
    session-buffer.md         # empty
    decisions.log             # empty
    dissents.md
    open-questions.md
    links.md
    status.json
    sessions/.keep
  <project-slug>/             # One dir per heavy project
    ...same files...
```

## How council state moves

1. `/council <question>` → triage by main Claude → if approved, create slug dir from `PROJECT_TEMPLATE/`
2. Each council session writes `sessions/session-NN.md` (scribe owns this)
3. Main Claude appends to `session-buffer.md` between councilings as context surfaces
4. Scribe truncates `session-buffer.md` at the start of each new session (after digesting into BRIEF)
5. `status.json` tracks state: active | paused | closed

## What goes where

- **brief.md** — Original convening ask. Stable across the project.
- **roster.md** — Append-only log of who sat for each session, with vote dispositions.
- **session-buffer.md** — Transient. Cleared every convene. Main Claude appends council-relevant context here during normal work.
- **decisions.log** — Append-only one-line entries. The skim view.
- **dissents.md** — Append-only. Losing positions worth re-examining if assumptions change.
- **open-questions.md** — Live list. Scribe maintains.
- **links.md** — Pointers to vault notes (main vault or ResearchVault).
- **status.json** — Machine-readable state.
- **sessions/session-NN.md** — Per-session full record.

## Vault routing

`status.json:project_vault` is set on first convene (`main` or `research`) and inherited by subsequent sessions. Determines which librarian fires at `/council close`.

## Do not manually edit

`session-buffer.md` may be edited via `/council note <slug> <text>`. Everything else is owned by the council agents or the /council skill. Manual edits will be overwritten.
