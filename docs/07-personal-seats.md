# 07 — The personalized seats, mapped

These are the seats that encode the original author's (Colin's) specific context.
Each entry tells you: **what rule it enforces**, **which file(s) it reads**,
**how it generalizes**, and **a concrete repurpose idea**. Work down the list
during customization (`docs/06-customization.md`).

Everything else in the 54 is universal and needs no per-user change.

> All of these read from `~/.claude/projects/-Users-colin/memory/` — a path that
> won't exist on your machine. For each, either repoint to your own memory files
> or inline the rule text directly (often cleaner). See customization Step 2.

---

## The hard-personal seats (rewrite or delete)

### `careerist` — T1, opus
- **Encodes:** does this decision strengthen *Colin's path into industry ML*
  (hireability, portfolio signal)? Personal projects only; ignores classwork and
  his research program.
- **Reads:** `user_career_motivation.md`, `feedback_personal_project_ml_lead.md`.
- **Generalizes to:** "does this serve my north-star goal?" Almost everyone has
  one (shipping a product, landing a role, growing a skill).
- **Repurpose:** rename to `north-star` and swap in *your* career/project goal.
  If you have no single overriding goal, delete it.

### `reu-firewall` — T2, sonnet
- **Encodes:** protect a specific summer-2026 research program (an REU) from
  personal-project scope creep. Hard-coded dates.
- **Reads:** `project_ncsu_reu.md`, `project_summer_2026_personal_projects.md`.
- **Generalizes to:** "protect my one non-negotiable commitment's time window."
- **Repurpose:** rename to `deadline-firewall` / `dayjob-firewall`; swap the
  protected window. Delete if nothing in your life is a protected commitment
  that side projects must yield to.

### `ml-ownership-sentinel` — T2, sonnet
- **Encodes:** Colin must personally own ML/modeling decisions on portfolio
  projects (so he's actually building the hireable skill); agents/collaborators
  pair, they don't own.
- **Reads:** `feedback_personal_project_ml_lead.md`, `user_career_motivation.md`.
- **Generalizes to:** "don't delegate away the exact skill I'm trying to build."
- **Repurpose:** keep if you're skill-building in a domain; swap "ML" for your
  domain. Delete if you're happy delegating.

### `load-checker` — T2, sonnet
- **Encodes:** flags when new work collides with Colin's class load + research +
  active projects.
- **Reads:** `project_summer_2026_personal_projects.md` + per-class references.
- **Generalizes to:** general capacity awareness — "do I actually have time?"
  This one is broadly useful; just repoint it at *your* commitments.
- **Repurpose:** keep; replace the commitment list with yours (job, courses,
  projects).

### `two-pass-enforcer` — T2, sonnet
- **Encodes:** high-stakes artifacts (practice exams, answer keys, research
  deliverables) must go through a build → independent verifier → judge pipeline.
- **Reads:** `feedback_two_pass_verifier.md`.
- **Generalizes to:** "for outputs where a quiet error is costly, require a
  second independent pass." Broadly useful.
- **Repurpose:** keep; redefine what counts as "high-stakes" for you (migrations,
  financial calcs, anything irreversible).

### `humanize-checker` — T2, sonnet
- **Encodes:** strip AI-tells from anything a human will read (assignments,
  READMEs, slides), because Colin submits graded work that must read as
  human-written.
- **Reads:** `feedback_humanize_assignments.md`, `feedback_presentation_design.md`,
  `feedback_serif_display_rejected.md`.
- **Generalizes to:** "match a target voice for human-facing output." Useful if
  you care about tone; less so for internal tooling.
- **Repurpose:** keep & retune for your voice, or delete.

### `bold-ui-sentinel` — T3 (sponsored by `voice-keeper`), sonnet
- **Encodes:** blocks AI-default palettes (cream / generic green / generic navy)
  and editorial-serif display fonts (Fraunces, DM Serif Display) — Colin's
  specific aesthetic rejections.
- **Reads:** `feedback_ui_bold_first.md`, `feedback_serif_display_rejected.md`.
- **Generalizes to:** "enforce my design taste against AI defaults."
- **Repurpose:** swap in your own banned/required design tokens, or delete (and
  drop it from `voice-keeper`'s guild — see customization Route B).

---

## The soft-personal seats (probably keep, lightly adapt)

These reference Colin but encode principles many people share. Adapt the
specifics; the machinery is worth keeping.

### `voice-keeper` — T1, sonnet
- **Encodes:** pattern-match proposals against Colin's documented preferences and
  flag violations (local-first ML, no spending, no AI-default UI, humanize,
  no-sending…).
- **Reads:** `MEMORY.md` and the `feedback_*` / `reference_*` files it indexes.
- **Generalizes to:** the *meta* value-keeper — it enforces *whatever rules you've
  written down*. If you keep Claude memory files, repoint it at yours and it just
  works. If not, list your rules inline in its body.

### `local-first-auditor` — T2, sonnet
- **Encodes:** zero paid-API calls on the inference path; HuggingFace weight
  downloads are fine; training-time API use is a softer concern.
- **Reads:** `feedback_local_first_ml.md`, `feedback_no_spending.md`.
- **Generalizes to:** a cost/dependency guard. Widely applicable to anyone who
  cares about not wiring a paid dependency into the hot path.
- **Repurpose:** keep as-is if you share the rule; otherwise relax the threshold.

### `clean-room-marshal` — T2, sonnet
- **Encodes:** on hackathon-origin rebuilds, the original *code* is off-limits but
  the original *spec* is fair game (clean-room rule).
- **Reads:** `feedback_clean_room_rebuilds.md`.
- **Generalizes to:** any clean-room / IP-hygiene situation. Niche but real.
- **Repurpose:** keep if you do rebuilds; it `PARTICIPATE: no`s itself on
  non-rebuild work, so it's harmless to leave in.

### `finish-vs-tinker-advocate` — T2, opus
- **Encodes:** push "good enough to demo" over "one more refactor" to protect a
  shippable portfolio for ML hiring.
- **Reads:** `project_summer_2026_personal_projects.md`, `user_career_motivation.md`.
- **Generalizes to:** the anti-perfectionism seat — useful for *anyone* who
  over-polishes. The career framing is cosmetic.
- **Repurpose:** keep; drop the portfolio-specific reasoning if it doesn't apply.

---

## Seats that *name* Colin but aren't personalized

Many universal seats say "routes to Colin" or "Colin's project" in passing — that
is just the human-in-the-loop. The global rename in customization Step 1 handles
all of these. They encode no personal *rule*: `arbiter`, `scribe`, `engineer`,
`stakeholder-empath`, `ml-engineer`, `security-reviewer`, `threat-modeler`, and
the rest. No per-seat work needed beyond the rename.

---

## Quick decision table

| Seat | Keep generically? | Action |
|------|-------------------|--------|
| `careerist` | only if you have a north-star goal | rewrite goal or delete |
| `reu-firewall` | only if you have a protected window | repurpose or delete |
| `ml-ownership-sentinel` | only if skill-building | swap domain or delete |
| `load-checker` | yes | repoint at your commitments |
| `two-pass-enforcer` | yes | redefine "high-stakes" |
| `humanize-checker` | if you care about voice | retune or delete |
| `bold-ui-sentinel` | if you do UI | swap tokens or delete |
| `voice-keeper` | yes (it's the meta-enforcer) | repoint at your rules |
| `local-first-auditor` | yes | keep or relax |
| `clean-room-marshal` | harmless | leave or delete |
| `finish-vs-tinker-advocate` | yes | drop career framing |
