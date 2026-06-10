# Session 01 — What structural fixes should we make to the council's overall architecture before deeper testing?

**Date:** 2026-06-05
**Verdict:** UNIFIED_OPTION — instrumentation + hygiene patch (synthesizer's unified option, chosen by arbiter via convergence of all three proposers)

## Approaches considered

**A — Conservative (0.72 → 0.74, refined)**
Fix the 3 observable defects (abstain protocol, T2 schemas C-15+, mcpServers field) and add explicit 90-day escalation triggers: Colin abandons council ≥2x, agent override ≥3x without log, zero invocations in 30-day window. Small upward revision driven by adding escalation triggers in response to devils-advocate's WEAKEST_POINT.

**B — Aggressive (0.72 → 0.42, refined — essentially abandoned)**
Initially proposed restructure-now. Final form dropped the restructure entirely: lock T2 contract schema + mcpServers; treat next 2–3 convenings as instrumentation pass. Large downward revision driven by evidence-fetcher (Cemri MAST taxonomy, ChatDev retrospective) and stakeholder-empath.

**C — Pragmatic (0.78 → 0.58, refined)**
Initially 5 surgical fixes. Final form dropped 3 of 5; kept phase-validation in registry + abstain protocol + observability logging (contested-vote seat-presence + abstentions, surfaced monthly). Downward revision driven by premortem-runner's specific failure paths.

**UNIFIED_OPTION (synthesizer, chosen)**
1. Formalize abstain protocol (interpretation B: exclude from denominator) in registry/C-02.
2. Lock T2 contract schemas as C-15+ in contracts.md.
3. Add optional mcpServers field to agent_template.md + registry validation.
4. Add lightweight logging: phase-time, agent-utilization, contract-miss rate, contested-vote seat-presence + abstentions; surfaced monthly; written as observability slot (no execution-drift).
5. Define 90-day escalation triggers as cadence note (not new meta-process).

Defer (with named origin paths committed in writing):
- Quorum rules → `contracts.md`
- Specialist caps → `phases.json`
- Kick-back loop limits → `~/.claude/skills/council/SKILL.md`
- Phase reordering / full restructure → only if 90-day logs justify

## Position updates

- **B big drop (0.72 → 0.42):** evidence-fetcher (arxiv 2503.13657 Cemri MAST taxonomy + ChatDev retrospective showing pre-deployment architectural fixes largely don't survive contact; effective fixes are retrofitted post-failure) and stakeholder-empath. Honest update.
- **C drop (0.78 → 0.58):** premortem-runner's 6-month obituary naming specific failure paths (phantom quorum, ignored kick-back loops, proposer-controlled specialist slot). Honest update.
- **A small up (0.72 → 0.74):** added 90-day escalation triggers in response to devils-advocate's WEAKEST_POINT.

## Critique highlights

- **evidence-fetcher:** arxiv 2503.13657 (Cemri MAST taxonomy) + ChatDev retrospective — speculative pre-deployment architectural fixes largely don't survive contact. Effective fixes are retrofitted post-failure.
- **premortem-runner:** 6-month obituary for C named phantom quorum + ignored kick-back loops + proposer-controlled specialist slot.
- **base-rate-keeper:** 60–80% of pre-usage architectural critique misses real problems (Du 2023, MetaGPT, Olson 1965).
- **product-thinker in frame:** RECOMMEND_BUILD: no.
- **assumption-surfacer:** 6 unstated framing assumptions, multiple high-criticality.

## Arbiter reasoning

CHOSEN: UNIFIED_OPTION. The convergence of all three proposers toward the synthesizer's option was itself the verdict — B and C both moved downward significantly in confidence, A moved slightly up, and the unified package absorbed the surviving pieces of each (phase-validation and abstain protocol from C, escalation triggers from A, instrumentation-first posture from B's final form).

Blocking concerns addressed in the remedy:
- **reproducibility-reviewer (HIGH):** logging needs session manifest with model IDs, git SHA, contract version, hashes → added to spec.
- **eval-designer (HIGH):** triggers measure noise without controls; need SOLO counterfactual + 2-week retrospective tag → added.
- **scope-guardian (FLAG):** #4 risks execution drift, #5 too process-heavy → #4 kept as observability-slot-only, #5 reframed as cadence note.
- **root-cause-warden (FLAG):** defer-and-instrument risks calcifying → origin paths committed in writing.

## Dissents

- **B's full restructure** remains the right call if 90-day logs show quadratic compound (15–35% likelihood per confidence-calibrator). Preserved as the escalation branch.
- **C's surgical 5-fix** kept partial credit: phase-validation + abstain protocol survived into UNIFIED.

## Open questions

- Abstain protocol interpretation B has been ratified for council-self — codify in C-02 contract as the global default.
- Instrumentation logging implementation: engineer recommended ~150 LOC bash+jq or python writer; Colin to choose language.
- Origin paths committed in writing — Colin to add to `council/_meta/` as a deferred-fixes log.

## Unblocks

- Main Claude / Colin apply the 5 patches per the verdict.
- Run a real council session on a heavy-project question (Guardian, explainit, Pokemon RL) to start populating real metrics.
