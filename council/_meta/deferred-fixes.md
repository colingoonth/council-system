# Deferred Structural Fixes

Ratified council-self session-01 (2026-06-05). When 90-day logs show recurrence of any of these failure modes, the fix lands at the named origin path — not as a new monitor or workaround.

| Deferred fix | Trigger to apply | Origin path |
|---|---|---|
| Quorum rules for pre-flight vote (e.g., ≥50% of participating T1s must yes-or-no for vote to count) | Phantom-quorum pattern: same 3-4 T1s decide >70% of contested votes across unrelated project slugs | `~/.claude/council/_meta/contracts.md` (C-02) |
| Specialist count cap (e.g., N=3 per question) | Proposer-controlled specialist slot turns C-03 into rubber-stamping; or specialist count exceeds budget targets | `~/.claude/council/_meta/phases.json` (rules section) |
| Conditional kick-back limit (max 1 per distinct blocking concern, hard cap 3 total) | Arbiter kicks back ≥2 times on same decision without proposer revising the underlying tradeoff | `~/.claude/skills/council/SKILL.md` (Step 6 phase 7 spec) |
| Full restructure (phase consolidation 8→4, formal voting rules, roster prune) | 90-day logs show structural debt actually compounding non-linearly (confidence-calibrator estimated 15-35% likelihood) | All of `_meta/` + `SKILL.md` + 54 agent files |

## Rule

If a deferred fix is applied, the patch MUST edit the origin path. Adding more monitoring/observability instead of the structural fix is forbidden — that path is how instrumentation becomes the permanent fix.
