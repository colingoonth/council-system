# Changelog

## [1.0.0] — packaged for distribution

First public packaging of the Council system as a self-contained, installable
repository.

### Added
- `install.sh` / `uninstall.sh` — idempotent, backup-safe installers that place
  the 54 agents, the `/council` skill, and the council scaffold into `~/.claude`.
- `scripts/lint.py` + `scripts/lint.sh` — a real implementation of the "lint"
  that the `_meta` files have always referenced but never shipped. It validates:
  required frontmatter fields, `name`↔filename match, valid phases, **bidirectional**
  phase consistency against `phases.json`, tier/model validity, and guild integrity.
- `docs/` — full explanatory documentation (overview, architecture, roster,
  lifecycle, contracts, customization, personal-seats map, FAQ, glossary).
- `council/examples/council-self/` — a genuine session (the council deliberating
  its own architecture) included verbatim as the canonical worked example.

### Fixed
- **`phases.json` ↔ frontmatter inconsistency (caught by the new lint).**
  `phases.json` listed `stakeholder-empath` and `finish-vs-tinker-advocate` as
  `domain-check` subscribers, but neither agent declared `domain-check` in its
  frontmatter or body (their self-declared phases are `[critique, arbitration]`
  and `[proposals, arbitration]` respectively). Resolved by trusting each agent's
  self-declared phases and removing the two stray entries from `phases.json`'s
  `domain-check.default_subscribers`. The system now passes its own lint cleanly
  (54 agents, 0 errors, 0 warnings).

  > If you are the original author: apply the same one-line edit to your live
  > `~/.claude/council/_meta/phases.json`, or re-run `./install.sh` to overwrite
  > it from this repo.

### Notes
- About 11 value-keeper seats encode the original author's personal context and
  read memory files that won't exist on another machine. They ship verbatim as a
  working example; `docs/06-customization.md` and `docs/07-personal-seats.md`
  explain exactly how to adapt or remove each one.
- The logging/observability layer (`council/_meta/logging-spec.md`) is a *design*,
  not an implementation — it was deliberately deferred. Implementing it is the
  most natural first contribution; see `CONTRIBUTING.md`.
