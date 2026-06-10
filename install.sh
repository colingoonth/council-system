#!/usr/bin/env bash
#
# install.sh — Install the Council multi-agent deliberation system into ~/.claude
#
# What it does:
#   1. Copies 54 council agents      → ~/.claude/agents/
#   2. Copies the /council skill     → ~/.claude/skills/council/
#   3. Copies meta + project template → ~/.claude/council/
#
# It is idempotent and SAFE: every file it would overwrite is backed up first to
# a timestamped folder, and it never touches your own non-council agents.
#
# Usage:
#   ./install.sh              # interactive, asks before overwriting
#   ./install.sh --yes        # non-interactive, auto-backup-and-overwrite
#   ./install.sh --dry-run    # show what would happen, change nothing
#
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_HOME:-$HOME/.claude}"
AGENTS_DST="$CLAUDE_DIR/agents"
SKILL_DST="$CLAUDE_DIR/skills/council"
COUNCIL_DST="$CLAUDE_DIR/council"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$CLAUDE_DIR/.council-backup-$STAMP"

ASSUME_YES=0
DRY_RUN=0
for arg in "$@"; do
  case "$arg" in
    --yes|-y) ASSUME_YES=1 ;;
    --dry-run|-n) DRY_RUN=1 ;;
    --help|-h)
      grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown arg: $arg" >&2; exit 1 ;;
  esac
done

say()  { printf '\033[1;36m%s\033[0m\n' "$*"; }
ok()   { printf '\033[1;32m  ✓ %s\033[0m\n' "$*"; }
warn() { printf '\033[1;33m  ! %s\033[0m\n' "$*"; }
run()  { if [ "$DRY_RUN" = 1 ]; then echo "  [dry-run] $*"; else eval "$*"; fi; }

backup_if_exists() {
  local f="$1"
  if [ -e "$f" ]; then
    local rel="${f#$CLAUDE_DIR/}"
    run "mkdir -p \"$(dirname "$BACKUP_DIR/$rel")\""
    run "cp -p \"$f\" \"$BACKUP_DIR/$rel\""
  fi
}

say "Council installer"
echo "  repo:    $REPO_DIR"
echo "  target:  $CLAUDE_DIR"
[ "$DRY_RUN" = 1 ] && warn "DRY RUN — nothing will be written"

if [ ! -d "$CLAUDE_DIR" ]; then
  warn "$CLAUDE_DIR does not exist. Is Claude Code installed for this user?"
  if [ "$ASSUME_YES" = 0 ] && [ "$DRY_RUN" = 0 ]; then
    read -r -p "  Create it anyway? [y/N] " a; [ "$a" = y ] || exit 1
  fi
  run "mkdir -p \"$CLAUDE_DIR\""
fi

if [ "$ASSUME_YES" = 0 ] && [ "$DRY_RUN" = 0 ]; then
  echo
  echo "  This will install 54 agents, 1 skill, and the council state scaffold."
  echo "  Existing files of the same name will be backed up to:"
  echo "    $BACKUP_DIR"
  read -r -p "  Proceed? [y/N] " a; [ "$a" = y ] || { echo "aborted."; exit 1; }
fi

# 1) Agents -----------------------------------------------------------------
say "Installing agents → $AGENTS_DST"
run "mkdir -p \"$AGENTS_DST\""
count=0
for f in "$REPO_DIR"/agents/*.md; do
  name="$(basename "$f")"
  backup_if_exists "$AGENTS_DST/$name"
  run "cp \"$f\" \"$AGENTS_DST/$name\""
  count=$((count+1))
done
ok "$count agents installed"

# 2) Skill ------------------------------------------------------------------
say "Installing skill → $SKILL_DST"
run "mkdir -p \"$SKILL_DST\""
backup_if_exists "$SKILL_DST/SKILL.md"
run "cp \"$REPO_DIR/skill/SKILL.md\" \"$SKILL_DST/SKILL.md\""
ok "skill installed"

# 3) Council scaffold -------------------------------------------------------
say "Installing council scaffold → $COUNCIL_DST"
run "mkdir -p \"$COUNCIL_DST/_meta\" \"$COUNCIL_DST/PROJECT_TEMPLATE/sessions\""
for f in "$REPO_DIR"/council/_meta/*; do
  name="$(basename "$f")"
  backup_if_exists "$COUNCIL_DST/_meta/$name"
  run "cp \"$f\" \"$COUNCIL_DST/_meta/$name\""
done
ok "_meta installed (8 files)"

# Project template — only seed if not already present (don't clobber live projects)
if [ ! -f "$COUNCIL_DST/PROJECT_TEMPLATE/status.json" ]; then
  run "cp -R \"$REPO_DIR/council/PROJECT_TEMPLATE/.\" \"$COUNCIL_DST/PROJECT_TEMPLATE/\""
  ok "PROJECT_TEMPLATE seeded"
else
  warn "PROJECT_TEMPLATE already present — left untouched"
fi

# Root README for the council dir
backup_if_exists "$COUNCIL_DST/_README.md"
run "cp \"$REPO_DIR/council/_README.md\" \"$COUNCIL_DST/_README.md\""

echo
if [ -d "$BACKUP_DIR" ]; then
  say "Backups of overwritten files: $BACKUP_DIR"
fi
say "Done."
echo "  Next:"
echo "    1. Restart Claude Code (so it picks up the new agents + skill)."
echo "    2. Read docs/06-customization.md and personalize the value-keeper seats."
echo "    3. Run:  bash scripts/lint.sh   (validates the install is self-consistent)"
echo "    4. In Claude Code, try:  /council <a genuinely contested design question>"
