# 01 — Overview & philosophy

## The problem it solves

Single-agent Claude is excellent at *doing* and decent at *deciding*, but on a
genuinely contested architectural call it has a failure mode: it picks a
plausible approach quickly, then rationalizes it. There's no adversary, no
record of what was *rejected*, and no way to know six months later *why* you
went with Postgres over SQLite or a local model over a hosted API.

The Council is a structured antidote. It forces:

- **Multiple positions, argued by separate agents** who don't share a context
  window, so each builds the strongest case for *its* approach instead of
  hedging.
- **Adversarial pressure before judgment** — a devil's advocate and a
  premortem-runner whose entire job is to find the failure mode.
- **A written record** — the verdict, the reasoning, *and the dissents*, so a
  future decision can reopen the question when its assumptions change.

## Design principles

**1. Default SOLO. Convene rarely.**
The most important number in the system is how *often* it runs: ideally almost
never. The gate (triage) exists to keep it that way. A council that fires on
every question is just expensive thrash. The bar is deliberately high: ≥2
defensible approaches **and** you genuinely can't pre-pick **and** a wrong choice
costs multiple weeks.

**2. Decide, never execute.**
The council produces a *decision*, not code. A dedicated `plan-gate` seat fires
if the deliberation starts drifting into implementation. This separation is what
keeps sessions short and keeps the decision auditable — execution is a separate,
later, solo step.

**3. Reward updating, penalize entrenchment.**
The arbiter explicitly weighs *position changes* as evidence of good reasoning.
A proposer who abandons their case after a strong counter is rewarded; one who
clings to it is marked down. This is baked into the universal rules every seat
carries: "You update if a counter is stronger. Stubbornness costs."

**4. Contracts over prose.**
Every seat emits a fixed text schema. This isn't bureaucracy — it's what lets
phase N+1 reliably consume phase N without a human in the loop, and it's what
makes the transcript auditable. The schemas live in `contracts.md` and are
labeled `C-01` through `C-14`.

**5. Cheap when irrelevant.**
Most seats subscribe to only a few phases and pass instantly otherwise. A
security specialist on a pure-scheduling question outputs one line and stops. You
pay for depth only where depth is relevant — decided by the pre-flight vote.

**6. Structural fixes at the origin, not more monitors.**
When a recurring problem is found, the rule (see `deferred-fixes.md`) is to fix
it at the file where it originates — not to bolt on another observability layer.
"Adding monitoring instead of the structural fix is forbidden — that path is how
instrumentation becomes the permanent fix."

## Why so many seats?

54 sounds like a lot, but most of any given session is 8–15 active seats. The
roster is a *menu*, not a *guest list*. The tiers and guilds exist precisely so
that the right ~10 seats show up for *this* question and the other ~44 stay home:

- **T1** seats decide whether they're relevant (self-select) and vote specialists
  in.
- **T2** seats subscribe to specific phases and only speak there.
- **T3** specialists are summoned by vote, only when their domain is in play.

So the count buys *coverage* — there's a seat for numerical stability, for
dataset leakage, for API ergonomics, for "should we even build this" — without
making every session heavyweight.

## Where it came from

This was built as a personal system by someone who works across several
long-lived ML and software projects and wanted decisions on those projects to be
deliberate and recorded. The first time it ran, it deliberated on *its own
design* — that session is preserved in `council/examples/council-self/` and is
the best demonstration of the whole machine working end to end. Read
`docs/04-lifecycle.md` for the walkthrough.

## What it is *not*

- Not an executor. It will not write your code.
- Not an autonomous trigger. It never convenes without your explicit approval.
- Not a replacement for `/plan`, `/debug`, or any existing skill — if a skill
  covers the task, triage will route you there instead.
- Not a daily driver. If you're using it constantly, the gate is miscalibrated.
