# 05 — Contracts: how phases chain together

The contracts are what make this a *system* and not just a pile of agents. Each
seat emits a fixed text schema; the next phase consumes it. The authoritative
schemas live in `council/_meta/contracts.md` — this doc explains *how they flow*.

## Why plain text, not JSON

All contracts are plain text with `UPPER_SNAKE_CASE` headers, deliberately **not**
JSON. Reason: the whole deliberation is a transcript that later seats (and the
arbiter) read as context. Text blocks are readable inline; JSON would be noise.
Field names are still rigid so downstream seats can rely on them.

## The dependency chain

```
pre-flight
  C-01 self-select ──┐
                     ├──▶ C-02 vote ──▶ roster (who sits)
  (guild noms) ──────┘

deliberation
  C-11 BRIEF (scribe, frame)
        │
        ▼
  C-13 historian ─┐
  C-14 base-rate ─┼──▶ background context
  assumptions ────┘
        │
        ▼
  C-03 proposals ──────────────┐
        │                      │
        ▼                      │
  C-04 devils-advocate ◀───────┤  (attacks each C-03)
  C-05 premortem ◀─────────────┤
  C-08 evidence-fetcher ◀──────┘  (resolves LOOKUP_REQUESTs from any phase)
        │
        ▼
  C-03' proposer updates  +  bayesian-updater tracks deltas
        │
        ▼
  C-06 value-keepers  +  C-07 specialists  (domain-check)
        │
        ▼
  C-09 arbiter input bundle  ──▶  C-10 arbiter verdict
        │
        ▼
  C-11 DECISION_DOC (scribe, record)  ──▶  decisions.log + dissents.md
```

## Contract reference

| ID | Emitter | Consumed by | Carries |
|----|---------|-------------|---------|
| **C-01** | every T1 (pre-flight) | the vote (C-02) | `PARTICIPATE`, `SPECIALISTS_RECOMMENDED` |
| **C-02** | participating T1s | roster assembly | per-specialist `yes/no/abstain` |
| **C-03** | proposers | critique, arbiter | `APPROACH`, `CASE`, `CONFIDENCE`, `ASSUMPTIONS`, `LOOKUP_REQUESTS` |
| **C-03'** | proposers (response) | arbiter, bayesian-updater | `POSITION_UPDATE` (held/refined/abandoned), `WHY_UPDATED` |
| **C-04** | devils-advocate | proposers, arbiter, steelmanner | `ATTACKS`, `WEAKEST_POINT`, `STRAWMAN_FLAG` |
| **C-05** | premortem-runner | arbiter | `FAILURE_OBITUARY`, `KEY_FAILURE_DRIVERS`, `EARLY_WARNING_SIGNALS` |
| **C-06** | value-keepers | arbiter | `CONCERN`, `DOCUMENTED_PREF`, `SEVERITY`, `REMEDY` |
| **C-07** | specialists + engineer | arbiter | `DOMAIN`, `FINDING`, `RISK_LEVEL`, `RECOMMENDATION` |
| **C-08** | evidence-fetcher | whoever raised the lookup | `LOOKUP_RESULTS` (question/answer/source/confidence) |
| **C-09** | (input view) | arbiter | the assembled bundle of all the above |
| **C-10** | arbiter | scribe | `VERDICT`, `CHOSEN_APPROACH`, `REASONING`, `BLOCKING_CONCERNS_ADDRESSED`, `DISSENT_NOTES` |
| **C-11** | scribe | files on disk | `BRIEF` (frame) and `DECISION_DOC` (record) |
| **C-12** | watcher | main Claude | `RECOMMEND`, `SUGGESTED_QUESTION` |
| **C-13** | historian | arbiter | `ECHO_FOUND`, `PRIOR_DECISIONS`, `ANALOGY_HOLDS` |
| **C-14** | base-rate-keeper | proposers, arbiter | `REFERENCE_CLASS`, `BASE_RATE`, `INSIDE_VIEW_RISK` |

(C-15+ are reserved for T2 schemas per the council-self session; see
`contracts.md`.)

## The two cross-cutting mechanisms

**LOOKUP_REQUESTS → evidence-fetcher.** Any seat can append a `LOOKUP_REQUESTS`
list to its output. The scribe aggregates them; the evidence-fetcher resolves
them with web search and emits `C-08`. This is how facts enter the deliberation
without every seat having web access.

**SEVERITY: blocking.** Value-keepers (`C-06`) can escalate a concern to
`blocking`. The arbiter **must** address every blocking concern in
`BLOCKING_CONCERNS_ADDRESSED` before it can declare `chosen` — otherwise the only
legal move is a kick-back. This is the hard-stop mechanism (e.g.
`local-first-auditor` on a paid-API inference path).

## The contract-update protocol

The one rule that keeps the system coherent (from `contracts.md`):

> If you find a contract gap during build, update `contracts.md` **first**, then
> update the agent. Never let an agent file drift from the contract.

The lint (`scripts/lint.py`) enforces the *phase* side of this automatically. The
*field* side is enforced by discipline + the contract-update protocol — when you
change what a seat emits, update `contracts.md` and every downstream consumer
named in the table above.
