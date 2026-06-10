# Brief

**Project:** council-self
**First convened:** 2026-06-05
**Vault:** main

## Original question

What structural fixes should we make to the council's overall architecture before deeper testing?

## Scope

In: phase ordering, voting rules, contract design, kick-back limits, guild assignments, the pre-flight protocol, registry/lint checks, persistence layout, model/cost defaults, and any other architectural element of the council system.

Out: individual agent system prompts (deferred to a later council session per Colin's plan), execution of fixes (council decides, never executes — fixes get applied separately after the decision doc), and meta-questions about whether council is the right idea (already settled).

## Success criteria

A short list of the structural changes that, if made before any deeper testing, would most reduce the risk of protocol bugs or design gaps derailing real council sessions. Verdict should name the specific fixes, with reasoning, not just "tune things."

## Constraints

- Heavy-projects-only invocation (council should never auto-fire)
- Per-session API-equivalent budget ~$2-3
- Sonnet for mechanical work, opus for reasoning (per models.md)
- Default verdict is always SOLO; this council is a deliberate exception
- 54 agents already written — restructuring should respect that work unless something is genuinely broken
- 11 T1s present + 22 T2s phase-relevant + 19 T3s guild-sponsored
