# 02 — Architecture

The full mental model in one document: tiers, guilds, phases, contracts, and how
they fit together.

## The four moving parts

```
┌─────────────┐     ┌──────────────┐     ┌───────────────┐     ┌────────────┐
│   SKILL     │     │    AGENTS    │     │     _meta     │     │  PROJECT   │
│ SKILL.md    │     │ 54 .md files │     │ source of     │     │  STATE     │
│             │     │              │     │ truth         │     │            │
│ triage +    │────▶│ each seat is │◀───▶│ phases.json   │     │ per-slug   │
│ orchestrate │     │ a subagent   │     │ contracts.md  │────▶│ dirs:      │
│ phases      │     │ with a fixed │     │ guilds.md     │     │ briefs,    │
│             │     │ output       │     │ models.md     │     │ decisions, │
│             │     │ contract     │     │ registry.md   │     │ dissents…  │
└─────────────┘     └──────────────┘     └───────────────┘     └────────────┘
   the verb            the voices          the rulebook          the memory
```

- **SKILL.md** is the only thing the user invokes (`/council …`). It runs triage,
  and if a council is warranted, it orchestrates the phases by spawning agents.
- **Agents** are ordinary Claude Code subagents. Each has frontmatter (tier,
  phases, model, sponsor) and a body (role, output contract, rules).
- **_meta** is the rulebook all of them read so they stay consistent.
- **Project state** is the durable memory: one directory per project under
  `~/.claude/council/<slug>/`.

## Tiers

| Tier | Count | Role | When they speak |
|------|-------|------|-----------------|
| **T1** | 13 | Core machinery + value-keepers | Self-select in pre-flight; speak in their declared phases |
| **T2** | 22 | Process & perspective seats | Subscribe to specific phases |
| **T3** | 19 | Domain specialists (guilds) | Only if voted in during pre-flight |

**T1 (13).** The seats the council can't run without, plus the personalized
value-keepers. `arbiter`, `scribe`, `devils-advocate`, `proposer` (a template,
spun fresh per question), `engineer`, `historian`, `base-rate-keeper`,
`premortem-runner`, `careerist`, `voice-keeper`, `scope-guardian`, `plan-gate`,
and the outside-council `watcher`. Every T1 except the watcher participates in
the two pre-flight phases — it decides whether it's relevant and which specialists
from its guild to nominate.

**T2 (22).** Phase-bound seats that sharpen the deliberation: `moderator`
(referee), `steelmanner`, `synthesizer`, `false-dichotomy-breaker`,
`assumption-surfacer`, `bayesian-updater`, `reversibility-checker`,
`cost-of-deliberation-tracker`, `motivated-reasoning-spotter`,
`stakeholder-empath`, `product-thinker`, `user-advocate`, plus the "owner-meta"
value seats (`humanize-checker`, `root-cause-warden`, `ml-ownership-sentinel`,
`local-first-auditor`, `clean-room-marshal`, `reu-firewall`,
`finish-vs-tinker-advocate`, `two-pass-enforcer`, `load-checker`,
`evidence-fetcher`).

**T3 (19).** Specialists, grouped into guilds under a T1 sponsor: `ml-engineer`,
`data-engineer`, `performance-engineer`, `devops-thinker`, `distributed-systems`,
`api-designer`, `frontend-architect`, `numerical-stability`, `security-reviewer`,
`threat-modeler`, `eval-designer`, `ablation-designer`,
`reproducibility-reviewer`, `statistics-reviewer`, `baseline-checker`,
`dataset-auditor`, `interpretability-thinker`, `confidence-calibrator`,
`bold-ui-sentinel`.

## Guilds (T1 sponsors → T3 specialists)

A T1 may only nominate specialists from *its own* guild during pre-flight. This
keeps the specialist pool from ballooning. The full map is in
`council/_meta/guilds.md`:

| T1 sponsor | Guild (T3 members) |
|------------|--------------------|
| `engineer` | ml-engineer, data-engineer, performance-engineer, devops-thinker, distributed-systems, api-designer, frontend-architect, numerical-stability, security-reviewer, threat-modeler |
| `base-rate-keeper` | statistics-reviewer, baseline-checker, dataset-auditor |
| `premortem-runner` | reproducibility-reviewer, ablation-designer, eval-designer |
| `historian` | interpretability-thinker |
| `devils-advocate` | confidence-calibrator |
| `voice-keeper` | bold-ui-sentinel |
| arbiter, scribe, watcher, proposer, careerist, scope-guardian, plan-gate | *no guild* |

If a needed specialist isn't in any participating T1's guild, the arbiter can
convene them mid-session, or you can force them with `--with-specialists` at
convene time.

## Phases

Eleven phases total: one outside-council (`watch`), two pre-flight, and eight
deliberation phases that run in `order`. Defined authoritatively in
`council/_meta/phases.json`.

```
 watch (−1)         outside council — the watcher only
 ─────────────────────────────────────────────────────
 pre-flight-self-select (0)    who's relevant? nominate specialists
 pre-flight-vote        (0.5)  vote the nominated specialists in/out
 ─────────────────────────────────────────────────────
 frame          (1)   restate question, classify reversibility, check framing
 background     (2)    historical echoes, base rates, hidden assumptions
 proposals      (3)   proposers build their cases
 critique       (4)    devil's advocate + premortem + specialists attack
 response       (5)    proposers update; synthesizer hunts common ground
 domain-check   (6)    specialists & value-keepers interject-or-pass
 arbitration    (7)    arbiter decides (chosen / tied / kick-back)
 record         (8)    scribe writes the decision doc
```

**The subscriber rule (lint-enforced).** A seat listed in a phase's
`default_subscribers` MUST list that phase in its frontmatter `phases:` field,
and vice versa. `scripts/lint.py` checks this in both directions — it's how the
skill knows whom to spawn for each phase.

**Kick-back.** Arbitration can bounce the question back to `critique` or
`response` once (max one kick-back per session) if the debate is genuinely
unresolved. After a kick-back returns, the arbiter must call it.

## Contracts

Each seat emits a structured text block (not JSON — so it's transcript-friendly)
with `UPPER_SNAKE_CASE` field names. The contracts are the glue between phases.
Key ones:

| ID | Emitter | Purpose |
|----|---------|---------|
| C-01 | every T1 (pre-flight) | participate y/n + specialist nominations |
| C-02 | participating T1s | vote on nominated specialists |
| C-03 | proposers | the case for one approach (+ a response variant) |
| C-04 | devils-advocate | attacks on each proposal |
| C-05 | premortem-runner | the 6-months-out failure obituary |
| C-06 | value-keepers | a documented-rule violation flag |
| C-07 | specialists | domain finding + risk level |
| C-08 | evidence-fetcher | resolved web lookups |
| C-10 | arbiter | the verdict |
| C-11 | scribe | the brief (frame) and the decision doc (record) |
| C-13 | historian | past-decision echoes |
| C-14 | base-rate-keeper | reference class + base rate |

Full schemas: `council/_meta/contracts.md`. How they chain: `docs/05-contracts.md`.

## Models

`council/_meta/models.md` assigns each seat to **opus** (reasoning, argument
craft, subtle pattern detection) or **sonnet** (mechanical writing, schema
population, checklist enforcement). The watcher uses **haiku** (cheap, frequent
trigger checks). The policy is explicit: *don't default to sonnet; when a seat
needs real reasoning, use opus.* The lint validates that every seat's `model:`
is one of these three.

## Project state

On first convene of a project, the skill copies `PROJECT_TEMPLATE/` to
`~/.claude/council/<slug>/`. Files:

| File | Meaning |
|------|---------|
| `brief.md` | The original convening ask. Stable across the project. |
| `roster.md` | Append-only log of who sat each session + vote dispositions. |
| `session-buffer.md` | Transient. Main Claude appends context between councilings; scribe truncates it at frame. |
| `decisions.log` | Append-only one-line verdicts. The skim view. |
| `dissents.md` | Losing positions worth re-examining if assumptions change. |
| `open-questions.md` | Live list the scribe maintains. |
| `links.md` | Pointers to external notes. |
| `status.json` | Machine-readable state (active / paused / closed) + vault routing. |
| `sessions/session-NN.md` | The full per-session record. |

See `council/examples/council-self/` for a populated example of every one of
these.
