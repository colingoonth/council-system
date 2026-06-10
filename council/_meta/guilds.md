# Council Guilds — T1 Sponsorship of T3 Specialists

T1 agents own "guilds" of T3 specialists they can recommend during pre-flight self-select. Closed-guild rule: a T1 may only recommend specialists from their own guild. If a non-guild specialist is needed mid-session, any participant may flag it and arbiter can convene mid-deliberation.

---

## Guild map

| T1 sponsor | Guild members (T3) |
|---|---|
| `engineer` | ml-engineer, data-engineer, performance-engineer, devops-thinker, distributed-systems, api-designer, frontend-architect, numerical-stability, security-reviewer, threat-modeler |
| `voice-keeper` | bold-ui-sentinel |
| `base-rate-keeper` | statistics-reviewer, baseline-checker, dataset-auditor |
| `premortem-runner` | reproducibility-reviewer, ablation-designer, eval-designer |
| `devils-advocate` | confidence-calibrator |
| `historian` | interpretability-thinker |
| `arbiter`, `scribe`, `watcher`, `proposer`, `careerist`, `scope-guardian`, `plan-gate` | no guild |

---

## Total accounting

- 11 T1 sponsors (proposer is template — counts once)
- 6 T1s carry guilds (engineer is the heavy guildmaster)
- 19 T3 specialists, each with exactly one sponsor
- T2s are not in the guild system — they activate based on phase subscription, not voting

---

## Pre-flight self-select usage

When a T1 emits `SPECIALISTS_RECOMMENDED`, the list MUST be a subset of its guild. Lint validates this against this file. Empty list is fine — T1 doesn't have to recommend anyone.

Specialists not recommended by any T1 are not added to the session roster. To override, Colin can pass `--with-specialists <list>` to `/council` at convene time.

---

## Guild changes

Update this file FIRST when adding a new specialist. Then update the sponsor T1's frontmatter `sponsor_of` field (if used) and the specialist's `sponsor` field. Registry validation cross-checks both sides.
