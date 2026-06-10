---
name: council
description: Convene the standing council for heavy-project deliberation. Default verdict is SOLO — council only convenes when 2+ defensible approaches exist on a question Colin can't pre-pick. Never auto-triggered.
disable-model-invocation: false
---

# Council

Heavy-project deliberation body. Decides, never executes. You (main Claude) are the gatekeeper. Default to SOLO. Convene the council only when this question is genuinely heavy AND genuinely contested.

Input: `$ARGUMENTS`

## Sub-commands

| Invocation | Meaning |
|---|---|
| `/council <question>` | Triage → if warranted, convene on the question |
| `/council resume <slug>` | Re-convene existing project; scribe digests buffer since last councilling |
| `/council status` | List all projects + state |
| `/council pause <slug>` | Set `status: paused`, exit |
| `/council close <slug>` | Final decision-doc pass + librarian/research-vault handoff per `project_vault` |
| `/council note <slug> <text>` | Append explicitly to that project's session buffer |
| `/council check` | Invoke watcher to evaluate "is council warranted right now?" |

Parse `$ARGUMENTS` to determine which sub-command. If no sub-command keyword, treat as `/council <question>`.

---

## Triage rubric (you, main Claude, run this — no separate gatekeeper agent)

Read Colin's question + recent conversation. Emit a verdict:

```
VERDICT: solo | council
SEATS_TO_SPIN: [proposer×N for "approach A vs approach B"]   # omitted if solo
REASONING:
  - <≤3 bullets, each ≤120 chars>
```

Verdict rules:

- **SOLO** if: single-file change, <2 hour estimate, answerable from one read, an existing skill covers it, a `/plan` file already exists, or there's only one defensible approach.
- **COUNCIL** if: 2+ defensible approaches genuinely exist AND Colin can't pre-pick AND wrong choice has multi-week downstream cost.
- Default to SOLO. Council is expensive (~$2-3/session, 10-15 min wall time).

Present the verdict to Colin verbatim. Wait for `approve`, `cancel`, or `downgrade to solo`. Do not proceed without approval.

---

## Convene flow (only if verdict approved as council)

### Step 1: Project slug

- Default: cwd basename (sanitized to kebab-case).
- Override: `--project <slug>` in $ARGUMENTS.
- If new slug: create `~/.claude/council/<slug>/` from `~/.claude/council/PROJECT_TEMPLATE/`. Ask Colin "main vault or ResearchVault?" once, write answer to `status.json:project_vault`.

### Step 2: Write brief

Write `~/.claude/council/<slug>/brief.md` with the question, scope, success criteria.

Generate a session-summary primer from the current conversation — what Colin and you have been discussing relevant to this question. Pass this primer to scribe as part of the convene payload.

### Step 3: Pre-flight self-select

Spawn ALL T1 agents (except watcher) in parallel with:
- BRIEF (the question + primer)
- The convene payload

Each T1 emits a C-01 response (PARTICIPATE, REASONING, SPECIALISTS_RECOMMENDED). Collect results.

### Step 4: Pre-flight vote

Consolidate all SPECIALISTS_RECOMMENDED into a single ballot. Spawn participating T1s (those who said PARTICIPATE: yes) in parallel with the ballot. Each emits C-02 votes. Tally: specialists with >50% yes are added. Ties → excluded (conservative default).

Write `~/.claude/council/<slug>/roster.md` with: participating T1s, voted-in specialists, dispositions.

### Step 5: Spawn proposers

Based on SEATS_TO_SPIN from triage, spawn 2-3 `proposer` instances with distinct INJECTED_APPROACH and INJECTED_FRAMING for each approach being argued. Proposers exist only for this question.

### Step 6: Run deliberation phases

Execute phases in order from `~/.claude/council/_meta/phases.json`:

1. **Frame** — scribe publishes BRIEF (C-11); reversibility-checker classifies; false-dichotomy-breaker checks framing
2. **Background** — historian, researcher (if voted in), base-rate-keeper, assumption-surfacer
3. **Proposals** — each proposer emits C-03; steelmanner recasts weak versions; scope-guardian watches for drift
4. **Critique** — devils-advocate emits C-04 per proposal; premortem-runner emits C-05; aggregate LOOKUP_REQUESTS → fire evidence-fetcher (if voted in) → emit C-08; specialists in critique-relevant phases interject
5. **Response** — proposers emit C-03 update; bayesian-updater tracks confidence shifts; synthesizer looks for common ground
6. **Domain-check** — engineer + voted-in specialists + value-keepers self-elect via interject-or-pass; each emits C-06 or C-07; non-participating seats pass cheaply
7. **Arbitration** — arbiter reads full transcript, emits C-10; cost-of-deliberation-tracker, reversibility-checker, plan-gate interject; if arbiter kicks back, return to Critique once (max 1 kickback)
8. **Record** — scribe writes decision doc + appends decisions.log + truncates session-buffer.md

At each phase boundary: present a one-line summary to Colin ("Phase N complete: <key result>"). Pause for Colin's explicit `continue` if a value-keeper raised `SEVERITY: blocking`.

### Step 7: Adjourn

Show Colin the decision doc path. Ask: `pause` / `close` / `continue with follow-up question`.

- `pause`: set `status: paused`, exit
- `close`: fire `/librarian-documentation` OR `/research-doc` based on `status.json:project_vault`, then set `status: closed`
- `continue`: spawn proposers for the follow-up; reuse the roster

---

## Resume flow (`/council resume <slug>`)

1. Read `~/.claude/council/<slug>/status.json`
2. Read `~/.claude/council/<slug>/decisions.log` and last `sessions/session-NN.md`
3. Generate a "where we left off" summary from the prior decision + any content in `session-buffer.md`
4. Confirm with Colin before proceeding
5. Run convene flow from step 2 onward, with the new question

---

## Status flow (`/council status`)

List all directories under `~/.claude/council/` (excluding `_meta/` and `PROJECT_TEMPLATE/`). For each: read status.json and the last decisions.log line. Present as a table.

---

## Note flow (`/council note <slug> <text>`)

Append the text to `~/.claude/council/<slug>/session-buffer.md` with a timestamp. This is the manual analog to main Claude's silent buffer-appending.

---

## Check flow (`/council check`)

Spawn the `watcher` agent with the current conversation context + active project's session-buffer (if any). If watcher returns `RECOMMEND: nudge`, present the SUGGESTED_QUESTION to Colin and ask if he wants to convene. If `RECOMMEND: pass`, silently report "no convene needed."

---

## Cost expectations

- Triage: free (you run it)
- Pre-flight (self-select + vote): ~$0.50
- Deliberation phases: ~$1.50-2.00
- Total per session: ~$2-3 (API equivalent). On $200 Max, negligible.

## Hard rules

- You do NOT run the council without Colin's explicit approval of the triage verdict.
- You do NOT bypass any phase. If a phase has no relevant subscribers for the question, it still runs but completes immediately ("no contributions, phase complete").
- You do NOT let the council write project code. If the deliberation drifts toward execution, plan-gate fires and you halt.
- You do NOT speak FOR the council to Colin. Pass through scribe/arbiter outputs verbatim.

## On the meta-test first session

The first time `/council` is invoked, the deliberation will likely be on the council's own design (Colin's plan). Treat it like any other heavy question — run triage, get approval, convene if warranted. The meta-recursion is intentional; it stress-tests every phase under real conditions.
