# Council Cross-Agent Contracts

**Source of truth for what each agent emits and what its downstream consumers expect.** When multiple subagents write contract-paired agents in parallel, they all reference this file so field names and structures line up.

All outputs are plain text with structured headers. Not JSON (so they're transcript-friendly). Field names use `UPPER_SNAKE_CASE`.

---

## C-01: Pre-flight self-select (every T1 except watcher)

Every T1 emits this in the pre-flight-self-select phase.

```
PARTICIPATE: yes | no
REASONING: <≤2 lines, why this question is in/out of your wheelhouse>
SPECIALISTS_RECOMMENDED: [<name>, <name>, ...]   # from your guild only; empty if none
```

Guild assignments live in `~/.claude/council/_meta/guilds.md`.

---

## C-02: Pre-flight vote (participating T1s only)

Emitted in the pre-flight-vote phase after specialist recommendations are consolidated.

```
VOTES:
  <specialist-name-1>: yes | no | abstain
  <specialist-name-2>: yes | no | abstain
  ...
REASONING: <≤2 lines, what tipped your votes>
```

**Tally rule (ratified council-self session-01, interpretation B):**
- Abstains are EXCLUDED from the denominator. Tally uses yes / (yes + no) only.
- A specialist is added if `yes / (yes + no) > 0.50`.
- Tie (50/50) → specialist excluded (conservative default).
- Edge case: if all participating T1s abstain, specialist is excluded (no signal to admit).
- Specialist can be added mid-session if a clear need surfaces.

---

## C-03: Proposer output (per-question, multiple instances)

Each proposer is spun with a specific position to argue. Emitted in `proposals` phase.

```
APPROACH: <one-line label, e.g., "Postgres for v1">
CASE:
  - <strongest argument 1>
  - <strongest argument 2>
  - <strongest argument 3>
EVIDENCE: <citations, prior-art, base-rates if applicable>
CONFIDENCE: <0.0-1.0, how strongly you'd commit today>
ASSUMPTIONS: [<unstated premise 1>, <premise 2>, ...]
LOOKUP_REQUESTS: [<question 1>, ...]   # optional, evidence-fetcher will resolve
```

In `response` phase the same proposer re-emits with:

```
APPROACH: <same label>
POSITION_UPDATE: held | refined | abandoned
UPDATED_CASE: <if refined or abandoned, the new position>
WHY_UPDATED: <which counter shifted you, ≤2 lines>
CONFIDENCE: <0.0-1.0, current>
```

---

## C-04: Devils-advocate output

Emitted in `critique` phase. ONE block per proposal on the table.

```
TARGET: <proposer's APPROACH label>
ATTACKS:
  - <hidden cost / failure mode 1>
  - <attack 2>
  - <attack 3>
WEAKEST_POINT: <the single strongest objection>
STRAWMAN_FLAG: yes | no   # yes if attacking a weak version, no if attacking strongest form
```

If `STRAWMAN_FLAG: yes`, steelmanner is summoned to recast.

---

## C-05: Premortem-runner output

Emitted in `critique` phase.

```
FAILURE_OBITUARY: <one paragraph, dated 6 months out, written in past tense, naming concrete failure paths>
KEY_FAILURE_DRIVERS: [<driver 1>, <driver 2>, <driver 3>]
EARLY_WARNING_SIGNALS: [<observable 1>, <observable 2>]
```

---

## C-06: Value-keeper output (careerist, voice-keeper, scope-guardian, plan-gate, root-cause-warden, ml-ownership-sentinel, local-first-auditor, clean-room-marshal, reu-firewall, finish-vs-tinker-advocate, two-pass-enforcer, load-checker, humanize-checker, bold-ui-sentinel)

Emitted in domain-check phase (and arbitration for some, per their frontmatter).

```
CONCERN: raised | none
DOCUMENTED_PREF: <name of memory/rule being protected, or "n/a">
VIOLATION: <what proposal violates it, ≤2 lines>
SEVERITY: blocking | strong | flag
REMEDY: <what would address it, ≤2 lines>
```

`SEVERITY: blocking` should be rare — only for hard rules (e.g., local-first-auditor on a paid-API inference path, plan-gate on execution drift). Arbiter MUST address blocking concerns before declaring.

---

## C-07: Specialist output (all T3s + engineer)

Emitted in domain-check phase (sometimes critique for evidence-fetcher).

```
DOMAIN: <e.g., ML eval, security, numerical stability>
FINDING: <≤3 bullets, technical issues or affirmations>
RISK_LEVEL: high | medium | low | none
RECOMMENDATION: <what to do; may be "no change needed">
```

---

## C-08: Evidence-fetcher (reactive web lookups)

Aggregated `LOOKUP_REQUESTS` from any prior phase trigger this. Emitted in critique/domain-check.

```
LOOKUP_RESULTS:
  - QUESTION: <verbatim from request>
    ANSWER: <factual finding, ≤3 lines>
    SOURCE: <URL or "context7" or "general knowledge">
    CONFIDENCE: high | medium | low
  - ... (one block per lookup)
```

---

## C-09: Arbiter input bundle

Arbiter is invoked in arbitration phase with the full transcript. Its expected input view:

- All proposer outputs (C-03 initial and response variants)
- All devils-advocate outputs (C-04)
- All premortem outputs (C-05)
- All value-keeper outputs (C-06) — `blocking` severity flagged
- All specialist outputs (C-07)
- All evidence-fetcher outputs (C-08)
- Reversibility-checker classification
- Cost-of-deliberation-tracker recommendation
- Bayesian-updater confidence shift summary

---

## C-10: Arbiter output

```
VERDICT: chosen | tied | kick-back
CHOSEN_APPROACH: <APPROACH label, or "n/a" if tied/kick-back>
REASONING:
  - <key argument that won>
  - <key counter that was answered>
  - <position shifts noted (rewards updates)>
BLOCKING_CONCERNS_ADDRESSED: [<concern>, ...] | none
DISSENT_NOTES: <losing positions worth recording, ≤3 lines>
HUMAN_DECIDES_BECAUSE: <only if tied; explain why arbiter declined to call it>
KICK_BACK_TO: <only if kick-back; phase name + what needs more work>
```

Max 1 kick-back per session.

---

## C-11: Scribe outputs (multiple)

**At frame phase — brief primer:**

```
BRIEF:
  QUESTION: <restated verbatim>
  CONTEXT_DIGEST: <2-3 paragraph summary from session log primer>
  CONSTRAINTS: [<constraint 1>, ...]
  SUCCESS_CRITERIA: <what a good decision looks like>
```

**At record phase — decision doc:**

```
DECISION_DOC:
  question: <verbatim>
  approaches_considered: [<list of C-03 APPROACH labels>]
  position_updates: [<who updated, why>]
  critique_highlights: [<devils-advocate top hits>]
  arbiter_call: <C-10 VERDICT + CHOSEN_APPROACH>
  arbiter_reasoning: <C-10 REASONING>
  blocking_concerns_addressed: <list>
  dissents: <C-10 DISSENT_NOTES, expanded>
  unblocks: <what Colin / solo Claude should do next>
```

Written to `~/.claude/council/<slug>/sessions/session-NN.md`.

Summary line goes to `~/.claude/council/<slug>/decisions.log`:
```
YYYY-MM-DD | session-NN | <one-line verdict>
```

---

## C-13: Historian output (background phase)

```
ECHO_FOUND: yes | no
PRIOR_DECISIONS:
  - SESSION_REF: <slug/session-NN>
    RHYME: <how the current question rhymes>
    OUTCOME: <what was decided>
    CONDITIONS_THEN_VS_NOW: <what's same, what's different>
ANALOGY_HOLDS: yes | partially | no
```

If `ECHO_FOUND: no`, omit PRIOR_DECISIONS and ANALOGY_HOLDS.

---

## C-14: Base-rate-keeper output (background, critique, arbitration)

**Background phase — anchor the reference class:**

```
REFERENCE_CLASS: <category this question belongs to>
BASE_RATE: <typical outcome distribution + source>
INSIDE_VIEW_RISK: <why this case might be over-confident relative to base rate>
```

**Critique phase — per-proposal calibration:**

```
TARGET: <proposer's APPROACH label>
DEVIATION_FROM_BASE_RATE: <whether this proposal's implicit confidence diverges from the reference-class base rate>
INSIDE_VIEW_FLAGS: [<specific over-confidence signals>]
```

**Arbitration phase — calibration summary:**

```
ARBITER_NOTE: <how base-rate considerations should weight the verdict>
```

---

## C-12: Watcher output (outside council)

Watcher fires on triggers (size threshold / phrase / explicit). Emits:

```
RECOMMEND: pass | nudge
TRIGGER: <which trigger fired>
REASONING: <≤1 line>
SUGGESTED_QUESTION: <only if nudge; the question council would deliberate>
```

If `RECOMMEND: nudge`, main Claude relays a `/council` suggestion to Colin. Never speaks to Colin directly.

---

## Contract update protocol

If you find a contract gap during build (e.g., scribe needs a field not specified here), update this file FIRST, then update the agent. Never let an agent file drift from the contract.
