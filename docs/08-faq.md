# 08 — FAQ & gotchas

### When should I actually convene a council?

Almost never. The bar is all three of:

1. **≥2 defensible approaches** genuinely exist.
2. You **can't pre-pick** — if you already know the answer, you don't need a debate.
3. A wrong choice has **multi-week downstream cost** (a one-way door).

Good fits: "Postgres vs SQLite for v1 of a thing we'll scale," "local model vs
hosted API for the inference path," "monorepo vs split repos," "which RL reward
shape," "rewrite vs refactor this subsystem." Bad fits: anything you'd finish in
an afternoon, anything a `/plan` already covers, anything reversible in an hour.

### When should I NOT use it?

- Single-file changes, quick edits, lookups → just do them.
- A skill already covers it (`/plan`, `/debug`, `/review`, etc.) → triage will
  route you there.
- You already have a `/plan` for it → the decision's been made.
- You're using it daily → your gate is miscalibrated; tighten the triage rubric.

### It said SOLO. Can I force a council?

You can `approve` only a `council` verdict, but you can push back in conversation
("I think there are really two approaches here, reconsider"). If triage still
says SOLO and you disagree, that's a signal the question isn't actually contested
— or that you should sharpen what the competing approaches *are* before convening.

### How much does a session cost?

~$2–3 of API-equivalent usage: triage is free, pre-flight ~$0.50, the eight
deliberation phases ~$1.50–2.00. On a Claude Max plan it's negligible. On metered
API billing it adds up — which is why a Max plan is recommended (see README
Requirements).

### Why 54 agents? Isn't that wasteful?

Only 8–15 seats are active in any given session. The roster is a *menu*: tiers
and guilds ensure the right ~10 show up for *this* question and the other ~44 stay
home. Non-relevant seats either don't subscribe to the phase or pass in one line.

### What's the difference between `devils-advocate` and `premortem-runner`?

`devils-advocate` attacks the proposal **on present grounds** — hidden costs,
weak arguments, the objection you're avoiding. `premortem-runner` assumes it
**already failed** six months out and reasons backward to *why*. Present-tense
attack vs future-tense autopsy. They catch different things.

### What's a "kick-back"?

The arbiter's third verdict (besides `chosen` and `tied`): bounce the question
back to `critique` or `response` for more debate. Capped at **one per session** —
after a kick-back returns, the arbiter must call it. It exists so the arbiter
isn't forced to rule on a genuinely under-cooked debate, but the cap stops
infinite loops.

### What's the `watcher` and will it spam me?

No. The watcher is an *outside-council* observer that fires on triggers (a phrase
pattern, a session-buffer growing large, or you running `/council check`). It
emits a recommendation to **main Claude**, never to you directly, and it can only
ever *suggest* convening. It never convenes anything. If you find its nudges
noisy, raise its trigger thresholds in `watcher.md`.

### A seat is flagging rules that aren't mine.

Expected before customization — about 11 value-keeper seats encode the original
author's preferences. Do the 15-minute customization pass
(`docs/06-customization.md` + `docs/07-personal-seats.md`).

### The lint failed after I edited an agent.

You almost certainly changed an agent's `phases:` without updating
`phases.json` (or vice versa). The lint message names *both* sides of the
mismatch. The rule is bidirectional: a seat lists phase P ⟺ `phases.json`'s
`default_subscribers[P]` lists the seat. Fix both, re-lint.

### Can the council write code?

No, by design. It decides; execution happens later via solo Claude. The
`plan-gate` seat fires if the deliberation drifts toward implementation. If you
want the decision *executed*, take the decision doc and ask Claude to implement
it in a normal (non-council) turn.

### Where do decisions get recorded?

Per project, under `~/.claude/council/<slug>/`:
`decisions.log` (one-liners), `sessions/session-NN.md` (full records),
`dissents.md` (losing positions worth reopening). The `historian` seat reads
these across *all* projects to flag when a new question rhymes with an old one.

### Is the logging/metrics layer implemented?

No. `council/_meta/logging-spec.md` is a *design* (per-turn metrics, audit
manifests, a monthly aggregator) that was deliberately deferred. Implementing it
is the most natural first project — see `CONTRIBUTING.md`.

### Can I run two projects at once?

Yes. Each project is an independent slug directory. `/council status` lists them
all. The `historian` deliberately reads across projects so decisions in one can
inform another.

### Does this work without a Claude Max plan?

It runs on metered API billing too — but it fans out to dozens of opus/sonnet
agents per session, so costs accrue. A Max plan makes it effectively free. The
council itself needs nothing but Claude Code; `python3` is only for the lint.
