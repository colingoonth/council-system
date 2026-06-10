# 04 — A session, start to finish

This walks the complete lifecycle, using the real `council-self` session as the
worked example. That session is preserved under
`council/examples/council-self/` — open those files alongside this doc.

The question that session deliberated:

> *What structural fixes should we make to the council's overall architecture
> before deeper testing?*

(Yes — the council's first real session was about its own design. That's
intentional; it stress-tests every phase under real conditions.)

---

## 0. You ask

```
/council What structural fixes should we make before deeper testing?
```

The `/council` skill parses your input. No sub-command keyword → it's treated as
a question to triage.

## 1. Triage (the gate)

**Main Claude — not a subagent — runs this.** It reads your question and the
recent conversation and emits a verdict block:

```
VERDICT: council
SEATS_TO_SPIN: [proposer×3 — Conservative vs Aggressive vs Pragmatic]
REASONING:
  - 3 defensible structural directions exist; can't pre-pick
  - Wrong structural call compounds across every future session
  - No existing skill covers council self-design
```

The rules (from `SKILL.md`):

- **SOLO** if it's a single-file change, under ~2 hours, answerable from one
  read, covered by an existing skill, or has only one defensible approach.
- **COUNCIL** only if ≥2 defensible approaches genuinely exist **and** you can't
  pre-pick **and** a wrong choice has multi-week cost.

You reply `approve` (or `cancel`, or `downgrade to solo`). **Nothing spends until
you approve.**

## 2. Convene — set up the project

- **Slug:** defaults to the cwd basename, or `--project <slug>`. Here:
  `council-self`.
- A new slug copies `PROJECT_TEMPLATE/` → `~/.claude/council/council-self/` and
  asks once which vault the close-out notes route to (`status.json:project_vault`).
- The scribe writes `brief.md` (open the example — question, scope in/out,
  success criteria, constraints) and a session-summary primer from your
  conversation.

## 3. Pre-flight self-select (`C-01`)

Every T1 except the watcher is spawned in parallel with the brief. Each answers:

```
PARTICIPATE: yes | no
REASONING: <why this is in/out of my wheelhouse>
SPECIALISTS_RECOMMENDED: [<from my guild only>]
```

In the real session, `careerist` and `voice-keeper` said **no** (not a
personal-project or documented-pref question), while `arbiter`, `scribe`,
`devils-advocate`, `engineer`, `historian`, `base-rate-keeper`, and
`premortem-runner` said yes. `devils-advocate` nominated `confidence-calibrator`
from its guild. Open `roster.md` in the example to see the full self-select
table.

## 4. Pre-flight vote (`C-02`)

The nominated specialists go to a ballot; participating T1s vote yes/no/abstain.
Tally rule (ratified in this very session, interpretation B):

- Abstains are **excluded from the denominator**.
- A specialist joins if `yes / (yes + no) > 0.50`. Ties → excluded.

The result is written to `roster.md`.

## 5. Proposals (`C-03`)

Per the triage's `SEATS_TO_SPIN`, three `proposer` agents are spun, each with a
distinct injected approach:

- **A — Conservative:** fix the few observable defects + add escalation triggers.
- **B — Aggressive:** restructure now.
- **C — Pragmatic:** five surgical fixes.

Each emits its strongest case, an explicit `CONFIDENCE: 0.0–1.0`, and its
`ASSUMPTIONS`. The steelmanner stands ready to recast any weak version.

## 6. Critique (`C-04`, `C-05`, `C-08`)

- `devils-advocate` attacks each proposal and names each one's WEAKEST_POINT.
- `premortem-runner` writes a six-months-out obituary: for proposal C it named
  *phantom quorum*, *ignored kick-back loops*, and a *proposer-controlled
  specialist slot* as the things that killed it.
- `evidence-fetcher` resolved lookups — in this session it surfaced the Cemri
  MAST taxonomy (arXiv 2503.13657) and a ChatDev retrospective showing that
  speculative pre-deployment architectural fixes *largely don't survive contact*.

## 7. Response (`C-03` update)

Proposers revisit with the critiques in hand. This is where the system's core
value showed:

- **B dropped 0.72 → 0.42** (essentially abandoned) on the evidence-fetcher +
  stakeholder-empath input. An honest update.
- **C dropped 0.78 → 0.58** on the premortem's specific failure paths.
- **A rose 0.72 → 0.74** after adding escalation triggers.

`bayesian-updater` logs every shift; `synthesizer` looks for a unified option —
and here it found one.

## 8. Domain-check (`C-06`, `C-07`)

`engineer` and any voted-in specialists + value-keepers interject *only if
relevant*; everyone else passes cheaply with one line. In a software/ML question
this is where `security-reviewer`, `numerical-stability`, `dataset-auditor`,
etc. would weigh in.

## 9. Arbitration (`C-10`)

The `arbiter` reads the **entire** transcript and calls it. Three legal verdicts:
`chosen`, `tied` (punt to you, with a reason), or `kick-back` (max once). In the
example the verdict was a **UNIFIED_OPTION** — the synthesizer's merge, chosen
because all three proposers converged on it. The arbiter must also clear any
`SEVERITY: blocking` value-keeper concern before declaring.

Supporting seats interject here too: `cost-of-deliberation-tracker` ("good
enough?"), `reversibility-checker` (caution weighting), `plan-gate`
(no-execution), and the value-keepers that must be addressed pre-verdict.

## 10. Record (`C-11`)

The `scribe` writes:

- `sessions/session-01.md` — the full record (open it; it's the best example of
  the output format).
- A one-line entry appended to `decisions.log`.
- Losing positions to `dissents.md`.
- Updated `open-questions.md`.
- Truncates `session-buffer.md`.

## 11. Adjourn

You're shown the decision-doc path and asked: `pause`, `close`, or `continue with
a follow-up question`.

- `pause` → `status: paused`, exit.
- `close` → fires the appropriate librarian/note handoff per `project_vault`,
  then `status: closed`.
- `continue` → spin proposers for the follow-up, reuse the roster.

---

## Between sessions

While you work normally, main Claude appends council-relevant context (deferred
decisions, constraints, tradeoffs noticed) to that project's `session-buffer.md`.
You can also append explicitly:

```
/council note council-self Considered moving logging to a cron job — revisit next session
```

At the next convene, the scribe digests the buffer into the new brief and clears
it. The `watcher` may also fire on triggers and suggest convening — but it never
convenes on its own.

## The shape of the output

The thing you actually keep is the decision doc + the dissents. Months later,
when an assumption changes, `dissents.md` tells you which rejected approach is
now worth reopening, and `historian` will surface it automatically the next time
a question rhymes with this one. That memory loop is the whole point.
