# 06 — Making it yours (step by step)

The council ships with the original author's personal context baked into ~11
seats. This doc gets you from "his council" to "your council" in about 15
minutes. The per-seat reference for *what* to change is `docs/07-personal-seats.md`;
this doc is the *how*.

You have two routes. Most people want **Route A**.

---

## Route A — Rename + adapt (recommended)

Keep the full 54-seat system; swap the author's identity and rules for yours.

### Step 1 — Global name swap

Almost every seat routes output "to Colin" or references "Colin's project." This
is cosmetic but you'll want it to read as *you*. From the repo (or your installed
`~/.claude/agents`):

```bash
# Preview first
grep -rl "Colin" agents/ | wc -l

# Swap (macOS / BSD sed)
grep -rl "Colin" agents/ | xargs sed -i '' 's/Colin/YOURNAME/g'
# Linux / GNU sed:  xargs sed -i 's/Colin/YOURNAME/g'
```

Also sweep `skill/SKILL.md` and `council/_meta/` the same way if you like.

> This is safe — "Colin" never appears in frontmatter field *names*, only in
> prose. The lint will still pass.

### Step 2 — Fix the memory paths

The personal value-keepers read files under
`~/.claude/projects/-Users-colin/memory/`. That path won't exist for you. Two
choices:

- **Point them at your own memory/notes**, if you keep Claude memory files. Edit
  each personal seat's `Inputs` section to reference your paths.
- **Inline the rule instead of reading a file.** Often cleaner: replace "read
  `feedback_local_first_ml.md`" with the actual rule text ("Block any paid API on
  the inference path"). Then the seat needs no external file.

`docs/07-personal-seats.md` lists exactly which file(s) each seat reads and what
rule each encodes, so you can do this surgically.

### Step 3 — Rewrite or keep each personal seat

Go down the list in `docs/07-personal-seats.md`. For each seat, decide:

- **Keep & adapt** — the concern applies to you too (e.g. `local-first-auditor`
  if you also avoid paid inference APIs). Rewrite the specifics.
- **Repurpose** — same *machinery*, different rule. `reu-firewall` (protect a
  research window) becomes `deadline-firewall` (protect any hard deadline);
  `careerist` (industry-ML hireability) becomes whatever your north-star is.
- **Delete** — irrelevant to you (see Route B for how to delete cleanly).

### Step 4 — Lint

```bash
bash scripts/lint.sh
```

Must print `✓ clean`. If you deleted seats, see Route B step 4 for the bookkeeping.

### Step 5 — Install & restart

```bash
./install.sh --yes
```

Restart Claude Code. Run a triage on a throwaway question to confirm the
personalized seats now reflect *your* rules:

```
/council Should I use a hosted LLM API or a local model for this feature?
```

If `local-first-auditor` (now yours) flags the hosted API, your customization
took.

---

## Route B — Strip the personal seats

If you'd rather run a lean, fully-generic council, delete the personalized seats.
The 43 universal seats run fine without them. For **each** seat you remove:

1. Delete `agents/<name>.md`.
2. Remove the name from every `default_subscribers` list in
   `council/_meta/phases.json`.
3. Remove it from `council/_meta/guilds.md` (member row, or whole row if it was a
   sponsor — only `voice-keeper` sponsors a personal seat, `bold-ui-sentinel`).
4. Remove its row from `council/_meta/registry.md`.
5. Run the lint with the new expected count:
   ```bash
   python3 scripts/lint.py --expect <54 minus how many you removed>
   ```

The ~11 candidate seats to strip: `careerist`, `voice-keeper`, `reu-firewall`,
`ml-ownership-sentinel`, `load-checker`, `two-pass-enforcer`, `humanize-checker`,
`bold-ui-sentinel`, `local-first-auditor`, `clean-room-marshal`,
`finish-vs-tinker-advocate`. (Some of these are genuinely useful generically —
read `docs/07-personal-seats.md` before deleting.)

> Tip: if `voice-keeper` is removed, also remove its guild member
> `bold-ui-sentinel`, or re-sponsor it under another T1.

---

## Adding your own seats

The flip side of customization: encode *your* values as new value-keeper seats.
Want a seat that enforces "always write tests first," or "never add a dependency
without justifying it," or "protect Fridays"? Copy an existing value-keeper
(they all share the `C-06` schema), rewrite the rule, and register it per
`CONTRIBUTING.md`. The machinery is identical; only the rule text changes.

---

## What you should NOT change (unless you mean to)

- **The mechanical core** — `arbiter`, `scribe`, `proposer`, `devils-advocate`,
  `premortem-runner`, the phase order, the contracts. These are tuned and
  universal. Changing the phase order or contract fields ripples everywhere.
- **The triage bar** in `SKILL.md`. Loosening it is the fastest way to turn a
  precise instrument into expensive noise. If anything, tighten it.
