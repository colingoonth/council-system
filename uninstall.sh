#!/usr/bin/env bash
#
# uninstall.sh — Remove the Council system from ~/.claude
#
# Removes the 54 council agents (identified by `council: true` in frontmatter),
# the /council skill, and the _meta scaffold. By default it LEAVES your project
# state dirs (anything under ~/.claude/council/ that isn't _meta or
# PROJECT_TEMPLATE) so you don't lose real deliberations.
#
# Usage:
#   ./uninstall.sh             # remove agents + skill + _meta, keep projects
#   ./uninstall.sh --purge     # also remove ~/.claude/council/ entirely
#   ./uninstall.sh --dry-run   # show what would be removed
#
set -euo pipefail
CLAUDE_DIR="${CLAUDE_HOME:-$HOME/.claude}"
DRY_RUN=0; PURGE=0
for a in "$@"; do case "$a" in
  --dry-run|-n) DRY_RUN=1 ;; --purge) PURGE=1 ;;
  --help|-h) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  *) echo "unknown arg: $a" >&2; exit 1 ;; esac; done

run() { if [ "$DRY_RUN" = 1 ]; then echo "[dry-run] $*"; else eval "$*"; fi; }

echo "Removing council agents (only files flagged 'council: true')…"
removed=0
for f in "$CLAUDE_DIR"/agents/*.md; do
  [ -e "$f" ] || continue
  if grep -q '^council: true' "$f"; then run "rm \"$f\""; removed=$((removed+1)); fi
done
echo "  removed $removed agents"

echo "Removing skill…"
run "rm -rf \"$CLAUDE_DIR/skills/council\""

echo "Removing _meta + template…"
run "rm -rf \"$CLAUDE_DIR/council/_meta\" \"$CLAUDE_DIR/council/PROJECT_TEMPLATE\" \"$CLAUDE_DIR/council/_README.md\""

if [ "$PURGE" = 1 ]; then
  echo "Purging entire council state dir…"
  run "rm -rf \"$CLAUDE_DIR/council\""
else
  echo "Kept your project state dirs under $CLAUDE_DIR/council/ (use --purge to remove)."
fi
echo "Done. Restart Claude Code."
