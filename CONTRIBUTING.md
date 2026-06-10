# Contributing / Extending the Council

You don't need to "contribute upstream" — this is a personal system you've
cloned. But the same rules apply whether you're adding a seat for yourself or
sending a PR: **the lint must stay green.** This doc shows how to change the
system without breaking it.

## Golden rule

Every structural fact lives in exactly one place, and the lint enforces that the
places agree:

| Fact | Source of truth |
|------|-----------------|
| What phases exist + who subscribes | `council/_meta/phases.json` |
| Each seat's output schema | `council/_meta/contracts.md` |
| T1 → T3 sponsorship | `council/_meta/guilds.md` |
| opus vs sonnet per seat | `council/_meta/models.md` |
| The required shape of a seat file | `council/_meta/agent_template.md` |
| The human-readable index | `council/_meta/registry.md` |

When you change one side of a relationship, change the other side too, then run
`bash scripts/lint.sh`.

## Adding a new seat

1. **Read** `council/_meta/agent_template.md` end to end, then open
   `agents/arbiter.md` as the worked example.
2. **Create** `agents/<name>.md` with all 8 required frontmatter fields:
   `name, description, tools, model, tier, phases, sponsor, council`.
   - `name` MUST equal the filename without `.md`.
   - `council: true` is mandatory (it's how the installer/uninstaller/lint find
     council seats).
   - Body H2 headers, in order: `Role`, `Phase subscription`, `Inputs`,
     `Output contract`, `Behavioral rules`, `Anti-patterns`.
3. **Register the phases.** For every phase in the seat's `phases:` list, add the
   seat to that phase's `default_subscribers` in `phases.json` (and vice versa —
   the lint checks *both* directions).
4. **If it's a T3 specialist:** set `sponsor:` to a T1 name and add the seat to
   that T1's guild row in `guilds.md`.
5. **If it emits a new contract:** add the schema to `contracts.md` *first*, then
   reference it from the seat's `Output contract` section. Never let a seat drift
   from its contract.
6. **Pick a model** per the policy in `models.md` (reasoning-heavy → opus,
   mechanical → sonnet). Don't default to sonnet.
7. **Add a row** to `registry.md`.
8. **Lint:** `bash scripts/lint.sh` must print `✓ clean`.

## Modifying an existing seat

- Changing its phases? Update `phases.json` on both sides.
- Changing its output? Update `contracts.md` and every downstream consumer named
  in `contracts.md` (`C-09` lists what the arbiter expects, for instance).
- Re-tiering it? Update `registry.md`, and `guilds.md` if sponsorship changes.

## Removing a seat

1. Delete `agents/<name>.md`.
2. Remove it from every `default_subscribers` list in `phases.json`.
3. Remove it from `guilds.md` (as a member or, if it was a T1 sponsor, the whole row).
4. Remove its row from `registry.md`.
5. Update the `--expect` count if you run the lint with a fixed total:
   `python3 scripts/lint.py --expect 53`.
6. Lint.

## The deferred work (good first projects)

The system shipped with two things intentionally parked:

- **Logging/observability** (`council/_meta/logging-spec.md`). A full design
  exists — per-turn metrics to `metrics.jsonl`, a per-session audit manifest, a
  monthly aggregator. None of it is implemented. The spec even sequences the
  build (scribe metrics hook → aggregator script → escalation checker).
- **Deferred structural fixes** (`council/_meta/deferred-fixes.md`). Quorum
  rules, specialist caps, kick-back limits — each with a named origin path and a
  trigger condition. The rule is explicit: when you apply one, edit the origin
  path, *don't* add another monitor.

## Style

- No emoji in agent files. No "I'd be happy to" / "As an AI."
- Keep length caps numeric (a word count), never "be brief."
- Match the terse, schema-first voice of the existing seats.
