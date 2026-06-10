# 00 — Install, manual install, and troubleshooting

## The easy path

```bash
git clone <repo-url> council-system
cd council-system
./install.sh
```

Then **restart Claude Code**. Agents and skills are loaded at startup, so a
running session won't see the new seats until you relaunch.

### Installer flags

| Flag | Effect |
|------|--------|
| (none) | Interactive. Asks before doing anything; backs up overwritten files. |
| `--yes` / `-y` | Non-interactive. Still backs up; just doesn't prompt. |
| `--dry-run` / `-n` | Prints every action without changing a single file. |
| `--help` / `-h` | Prints the header comment. |

### What it touches

| Source (repo) | Destination |
|---------------|-------------|
| `agents/*.md` (54 files) | `~/.claude/agents/` |
| `skill/SKILL.md` | `~/.claude/skills/council/SKILL.md` |
| `council/_meta/*` (8 files) | `~/.claude/council/_meta/` |
| `council/PROJECT_TEMPLATE/` | `~/.claude/council/PROJECT_TEMPLATE/` (only if absent) |
| `council/_README.md` | `~/.claude/council/_README.md` |

It does **not** install `council/examples/` — that's documentation, not runtime state.

### Safety guarantees

- Any existing file with the same path is copied to
  `~/.claude/.council-backup-<timestamp>/` before being overwritten.
- Your own non-council agents are never touched (the installer only writes the
  54 files it ships).
- An existing `PROJECT_TEMPLATE` is left alone, so you can't clobber a customized
  template.
- `CLAUDE_HOME=/some/path ./install.sh` redirects the target if your Claude
  config lives somewhere other than `~/.claude`.

## Manual install (Windows, or if you don't trust the script)

Copy three things into your Claude config directory (`~/.claude` on macOS/Linux,
`%USERPROFILE%\.claude` on Windows):

1. Everything in `agents/` → `<claude>/agents/`
2. `skill/SKILL.md` → `<claude>/skills/council/SKILL.md`
3. Everything in `council/_meta/` → `<claude>/council/_meta/`, and
   `council/PROJECT_TEMPLATE/` → `<claude>/council/PROJECT_TEMPLATE/`

Restart Claude Code.

## Verify

```bash
bash scripts/lint.sh --claude-dir ~/.claude
```

Should print `✓ clean — 54 agents, 0 warning(s)`. If it reports fewer than 54
agents, some files didn't copy; re-run the installer. If it reports phase
mismatches, you have a stale `phases.json` — overwrite it from the repo.

In Claude Code, confirm the skill is visible:

```
/council status
```

It should respond (with "no projects yet" on a fresh install), not "unknown
command."

## Uninstall

```bash
./uninstall.sh            # removes the 54 agents, the skill, and _meta
./uninstall.sh --purge    # also deletes ~/.claude/council/ (your project data!)
./uninstall.sh --dry-run  # preview
```

By default your real deliberations (anything under `~/.claude/council/` that
isn't `_meta` or `PROJECT_TEMPLATE`) are **kept**. The uninstaller identifies
council agents by the `council: true` frontmatter flag, so it won't remove your
own agents.

## Troubleshooting

| Symptom | Cause / fix |
|---------|-------------|
| `/council` is "unknown" | Claude Code wasn't restarted, or the skill landed in the wrong dir. Confirm `~/.claude/skills/council/SKILL.md` exists. |
| A seat "doesn't exist" mid-session | That agent file didn't install. Run the lint with `--claude-dir`; re-install. |
| Lint says `< 54 agents` | Partial copy. Re-run `./install.sh --yes`. |
| Lint phase mismatch after edits | You changed an agent's `phases:` but not `phases.json` (or vice versa). The lint message names both sides. |
| Personal seats flag rules that aren't yours | Expected before customization — see `docs/06-customization.md`. |
| `python3: command not found` | The lint needs python3; the council itself doesn't. Install python3 or read `scripts/lint.py` and check by hand. |
