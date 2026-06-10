# Council Logging Spec

Ratified council-self session-01. Implementation deferred (Colin to choose: bash+jq or Python; engineer estimated ~150 LOC either way).

## Where logs land

- Per-session metrics: `~/.claude/council/<slug>/metrics.jsonl`
- Per-session audit manifest: `~/.claude/council/<slug>/audit/session-NN.json`
- Monthly aggregator output: `~/.claude/council/_aggregates/YYYY-MM.md`

## Per-turn metrics (scribe appends to metrics.jsonl)

```jsonl
{"session":"council-self/session-01","phase":"frame","seat":"scribe","model":"sonnet","ts":"2026-06-05T03:50:12Z","input_hash":"<sha256>","output_hash":"<sha256>","duration_ms":7045,"tokens_in":31577,"tokens_out":120,"contract_id":"C-11"}
```

Captured fields:
- session (slug/session-NN)
- phase (frame | background | proposals | ...)
- seat (agent name)
- model (sonnet | opus | haiku)
- ts (ISO timestamp)
- input_hash, output_hash (sha256 of prompt + response)
- duration_ms
- tokens_in, tokens_out
- contract_id (C-01 through C-20+; "n/a" if free-form)

## Per-session audit manifest (scribe writes at record phase)

```json
{
  "session_id": "council-self/session-01",
  "convened_at": "2026-06-05T03:48:00Z",
  "adjourned_at": "2026-06-05T04:16:00Z",
  "agents_git_sha": "<git sha of ~/.claude/agents + ~/.claude/council/_meta at convene>",
  "contracts_version": "<git sha or version tag of contracts.md at convene>",
  "phases_version": "<git sha of phases.json>",
  "skill_version": "<git sha of SKILL.md>",
  "model_ids": {"sonnet": "claude-sonnet-4-6", "opus": "claude-opus-4-7"},
  "temperature": null,
  "seed": null,
  "roster": ["arbiter", "scribe", "devils-advocate", "..."],
  "proposers": [{"id": "A", "approach": "Conservative", "final_confidence": 0.74}, ...],
  "verdict": "UNIFIED_OPTION",
  "kickbacks": 0
}
```

## Aggregator (monthly, surfaces to Colin)

Output format: a markdown table per project + a global "phantom quorum" check.

- Phase-time average per phase
- Agent-utilization: how often each seat fires + abstain rate per seat
- Contract-miss rate: how often an agent's output didn't parse against its declared contract
- Contested-vote seat-presence: which T1s appeared in >70% of contested votes
- Verdict outcome tags (per 2-week retrospective):
  - `held` — verdict still appears correct
  - `reversed` — Colin or follow-up council overrode
  - `unclear` — not enough downstream info

## Success metric (replaces eval-designer's flagged proxies)

Council is working if:
- Reversal rate <30% per quarter
- ≥1 case per quarter where council caught something solo Claude missed

Kill condition: 2 consecutive quarters failing both. At that point, fire a structural-review council.

## What logging does NOT do

- Does not enforce constraints in real time. Logs are observation, not control flow.
- Does not surface to Colin during a council session — only post-hoc.
- Does not auto-trigger deferred fixes. Triggers fire a `propose-structural-review` nudge, not a direct edit.

## Implementation sequence (engineer's recommendation)

1. Scribe gets metrics-append capability (10 LOC, hook into existing C-11 record phase)
2. Standalone monthly aggregator script (~100 LOC python or bash+jq)
3. Cron'd checker reading metrics.jsonl for escalation triggers (~30 LOC)
4. No live enforcement — all retrospective
