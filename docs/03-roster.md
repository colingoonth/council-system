# 03 — The full roster (all 54 seats)

Every seat, grouped by tier, with its model and one-line job. Seats marked
**(personal)** encode the original author's context and should be adapted or
removed for your own use — see `docs/07-personal-seats.md`.

The authoritative machine-readable index is `council/_meta/registry.md`; the
descriptions below are pulled verbatim from each agent's frontmatter.

---

## T1 — 13 core seats

The load-bearing machinery plus the personalized value-keepers. Every T1 except
`watcher` participates in pre-flight (self-select + vote).

| Seat | Model | Job |
|------|-------|-----|
| `arbiter` | opus | Reads the full transcript and declares the winner, a genuine tie, or a kick-back. Rewards updated minds over entrenched ones. |
| `scribe` | sonnet | Memory of the council. Digests the brief at convene, tracks structure during, writes the decision doc + dissents at adjourn. |
| `devils-advocate` | opus | Untied to any position. Attacks every proposal — hidden costs, six-month failure modes, the objection nobody wants to voice. |
| `proposer` | opus | TEMPLATE — spun fresh per question to argue ONE approach as strongly as possible. Updates when a counter is stronger. |
| `engineer` | opus | Implementation feasibility. Does the approach actually build and ship given real APIs, deps, data flow, edge cases? Heaviest guild sponsor. |
| `historian` | opus | Reads `decisions.log` + `dissents.md` across all projects to flag when this question rhymes with a prior decision. |
| `base-rate-keeper` | opus | Anchors proposals to reference-class outcomes — "how often do structurally similar attempts actually work?" Fights inside-view bias. |
| `premortem-runner` | opus | Writes the obituary six months out: concrete failure paths reasoned backward from a failed future. |
| `careerist` **(personal)** | opus | Asks whether a decision serves the author's industry-ML career goal. Personal projects only. |
| `voice-keeper` **(personal)** | sonnet | Pattern-matches proposals against the author's documented preferences and flags violations. |
| `scope-guardian` | sonnet | Defends what was agreed to build. Flags mid-debate scope creep against the brief's SCOPE. |
| `plan-gate` | sonnet | Blocks drift into execution. Fires when proposers start writing code or the arbiter says "let's just build it." |
| `watcher` | haiku/sonnet | Outside-council observer. Fires on triggers and decides whether to nudge toward `/council`. Never speaks to the user directly. |

## T2 — 22 process & perspective seats

Phase-bound seats that sharpen the deliberation. The "owner-meta" group near the
bottom enforces documented preferences and is mostly **(personal)**.

| Seat | Model | Job |
|------|-------|-----|
| `moderator` | sonnet | Process referee. Keeps debate on track, calls timeouts on loops, enforces phase order. |
| `steelmanner` | opus | Recasts the weakest version of a proposal in its strongest form. Activated when devils-advocate flags a strawman. |
| `assumption-surfacer` | opus | Lists unstated assumptions in each proposal; extends the proposer's own ASSUMPTIONS field. |
| `synthesizer` | opus | Finds common ground between proposals; produces a unified option when one genuinely exists. |
| `false-dichotomy-breaker` | opus | Detects A-vs-B framings and forces a third or hybrid option onto the table. |
| `bayesian-updater` | sonnet | Tracks proposer confidence shifts across phases; flags non-updates after strong counters and suspicious flips. |
| `reversibility-checker` | sonnet | Classifies the decision as one-way-door vs two-way-door and recommends caution weighting. |
| `cost-of-deliberation-tracker` | sonnet | Calls "good enough — ship it" when more debate costs more than the decision-quality gain. |
| `motivated-reasoning-spotter` | opus | Catches positions defended for ego/sunk-cost/identity rather than evidence. |
| `stakeholder-empath` | opus | Voices whoever lives with the decision after — future-you, collaborators, users. Surfaces maintenance burden. |
| `product-thinker` | opus | Asks "should we even build this?" before engineer asks "can we?" |
| `user-advocate` | opus | Represents end-user needs *upstream* of design, while approaches are being chosen. |
| `root-cause-warden` | opus | Blocks band-aid fixes: "where in skills/config/instructions did this originate?" |
| `evidence-fetcher` | sonnet | Reactive web lookups. Resolves LOOKUP_REQUESTs other seats raise. |
| `humanize-checker` **(personal)** | sonnet | Flags AI-tells in output destined for human-facing artifacts. |
| `ml-ownership-sentinel` **(personal)** | sonnet | Ensures the author owns ML/modeling decisions on portfolio projects; collaborators pair, not own. |
| `local-first-auditor` **(personal)** | sonnet | Blocks paid-API calls on the inference path. HuggingFace weight downloads are allowed. |
| `clean-room-marshal` **(personal)** | sonnet | For hackathon-origin rebuilds, blocks references to the original *code* (spec is fair game). |
| `reu-firewall` **(personal)** | sonnet | Blocks scope/time commitments that bleed into the author's protected research window. |
| `finish-vs-tinker-advocate` **(personal)** | opus | Pushes "good enough to demo" over "one more refactor" to protect a shippable portfolio. |
| `two-pass-enforcer` **(personal)** | sonnet | Mandates a verifier+judge pipeline before ratifying high-stakes artifacts. |
| `load-checker` **(personal)** | sonnet | Flags when new work conflicts with existing commitments (classes, research, projects). |

## T3 — 19 specialist seats (guilds)

Summoned only when voted in during pre-flight. Each has exactly one T1 sponsor.

### `engineer`'s guild — software & systems

| Seat | Model | Job |
|------|-------|-----|
| `ml-engineer` | opus | Deep ML/RL/transformer/embeddings architecture — model choice, training infra, eval, dataset tradeoffs. |
| `data-engineer` | sonnet | Schemas, pipelines, storage tradeoffs, query patterns. |
| `performance-engineer` | sonnet | Latency, memory, throughput, scale. |
| `devops-thinker` | sonnet | Deploy targets, CI/CD, infra, env management. |
| `distributed-systems` | opus | Concurrency, consistency, failure modes across processes/machines. |
| `api-designer` | opus | Module/function surfaces — contracts before lock-in. |
| `frontend-architect` | sonnet | Component model, state management, rendering tradeoffs (structure, not visuals). |
| `numerical-stability` | opus | Overflow, underflow, log-sum-exp, gradient explosion, float precision. |
| `security-reviewer` | opus | Auth, secrets, attack surface against the chosen design. |
| `threat-modeler` | opus | Enumerates attack surface, trust boundaries, abuse cases *before* implementation. |

### `base-rate-keeper`'s guild — statistical honesty

| Seat | Model | Job |
|------|-------|-----|
| `statistics-reviewer` | opus | Variance, significance, confidence intervals, sample sizes. "Improvement within noise" is the #1 ML mistake. |
| `baseline-checker` | sonnet | Demands strong honest baselines before fancy methods get credit. |
| `dataset-auditor` | sonnet | Provenance, leakage, label noise, distribution shift, license. |

### `premortem-runner`'s guild — experimental rigor

| Seat | Model | Job |
|------|-------|-----|
| `eval-designer` | opus | Metrics, test sets, success thresholds defined *before* training. |
| `ablation-designer` | opus | Which components/hyperparameters to isolate to justify a claim. |
| `reproducibility-reviewer` | sonnet | Seeding, env pinning, data versioning, run manifests. |

### Single-member guilds

| Seat | Sponsor | Model | Job |
|------|---------|-------|-----|
| `interpretability-thinker` | historian | opus | Probes, attention viz, saliency — "what is the agent actually doing?" |
| `confidence-calibrator` | devils-advocate | sonnet | Translates vague claims into explicit probabilities/ranges. |
| `bold-ui-sentinel` **(personal)** | voice-keeper | sonnet | Blocks AI-default palettes and editorial-serif display fonts. |

---

## Counts

- 13 T1 + 22 T2 + 19 T3 = **54 seats**.
- 11 T1s participate in pre-flight (watcher excluded).
- 19 T3 specialists, each with exactly one T1 sponsor.
- **~11 seats are personalized** (marked above). The other 43 are universal.
