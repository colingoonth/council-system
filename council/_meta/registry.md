# Council Agent Registry

Authoritative index of all 54 council agents. Generated from agent file frontmatter.

## T1 — 13 seats

| Agent | Model | Phases | Sponsor | Guild |
|---|---|---|---|---|
| arbiter | opus | pre-flight-self-select, pre-flight-vote, arbitration | null | — |
| scribe | sonnet | pre-flight-self-select, frame, record | null | — |
| devils-advocate | opus | pre-flight-self-select, pre-flight-vote, critique | null | confidence-calibrator |
| proposer (template) | opus | proposals, response | null | — |
| watcher | sonnet | watch | null | — |
| engineer | opus | pre-flight-self-select, pre-flight-vote, domain-check | null | ml-engineer, data-engineer, performance-engineer, devops-thinker, distributed-systems, api-designer, frontend-architect, numerical-stability, security-reviewer, threat-modeler |
| careerist | opus | pre-flight-self-select, pre-flight-vote, domain-check, arbitration | null | — |
| voice-keeper | sonnet | pre-flight-self-select, pre-flight-vote, proposals, domain-check, arbitration | null | bold-ui-sentinel |
| historian | opus | pre-flight-self-select, pre-flight-vote, background | null | interpretability-thinker |
| scope-guardian | sonnet | pre-flight-self-select, pre-flight-vote, proposals, critique, arbitration | null | — |
| plan-gate | sonnet | pre-flight-self-select, pre-flight-vote, proposals, arbitration | null | — |
| base-rate-keeper | opus | pre-flight-self-select, pre-flight-vote, background, critique, arbitration | null | statistics-reviewer, baseline-checker, dataset-auditor |
| premortem-runner | opus | pre-flight-self-select, pre-flight-vote, critique, response | null | reproducibility-reviewer, ablation-designer, eval-designer |

## T2 — 22 seats

| Agent | Model | Phases | Sponsor |
|---|---|---|---|
| moderator | sonnet | proposals, critique, response | null |
| steelmanner | opus | proposals | null |
| assumption-surfacer | opus | background, proposals | null |
| synthesizer | opus | response | null |
| false-dichotomy-breaker | opus | frame, proposals | null |
| bayesian-updater | sonnet | response, arbitration | null |
| reversibility-checker | sonnet | frame, arbitration | null |
| cost-of-deliberation-tracker | sonnet | arbitration | null |
| motivated-reasoning-spotter | opus | response, arbitration | null |
| stakeholder-empath | opus | critique, arbitration | null |
| product-thinker | opus | frame, domain-check | null |
| user-advocate | opus | proposals, domain-check | null |
| humanize-checker | sonnet | domain-check | null |
| root-cause-warden | opus | proposals, arbitration | null |
| ml-ownership-sentinel | sonnet | domain-check | null |
| local-first-auditor | sonnet | proposals, domain-check | null |
| clean-room-marshal | sonnet | background, proposals | null |
| reu-firewall | sonnet | domain-check | null |
| finish-vs-tinker-advocate | opus | proposals, arbitration | null |
| two-pass-enforcer | sonnet | arbitration | null |
| load-checker | sonnet | domain-check | null |
| evidence-fetcher | sonnet | critique, domain-check | null |

## T3 — 19 seats (specialist guilds)

| Agent | Model | Phases | Sponsor |
|---|---|---|---|
| ml-engineer | opus | domain-check | engineer |
| data-engineer | sonnet | domain-check | engineer |
| performance-engineer | sonnet | domain-check, critique | engineer |
| devops-thinker | sonnet | domain-check | engineer |
| distributed-systems | opus | domain-check, critique | engineer |
| api-designer | opus | domain-check | engineer |
| frontend-architect | sonnet | domain-check | engineer |
| numerical-stability | opus | domain-check, critique | engineer |
| security-reviewer | opus | domain-check | engineer |
| threat-modeler | opus | domain-check | engineer |
| eval-designer | opus | domain-check, critique | premortem-runner |
| ablation-designer | opus | domain-check | premortem-runner |
| reproducibility-reviewer | sonnet | domain-check | premortem-runner |
| statistics-reviewer | opus | critique, domain-check | base-rate-keeper |
| baseline-checker | sonnet | domain-check | base-rate-keeper |
| dataset-auditor | sonnet | domain-check | base-rate-keeper |
| interpretability-thinker | opus | domain-check | historian |
| confidence-calibrator | sonnet | proposals, critique | devils-advocate |
| bold-ui-sentinel | sonnet | domain-check | voice-keeper |

## Reused (existing, not new — kept for reference)

| Agent | Use in council |
|---|---|
| researcher | Background phase, upfront context (existing, used as if voted in) |
| designer | Not part of council (build phase, separate) |
| tester | Not part of council (UX evaluation, separate) |
| librarian-documentation | `/council close` handoff (main vault projects) |
| research-vault | `/council close` handoff (REU / research projects) |

## Totals

- 13 T1 + 22 T2 + 19 T3 = **54 council agents written**
- 11 T1s in pre-flight (watcher excluded), 13 T1s total
- 19 T3 specialists each have exactly one T1 sponsor
- All agents live at `~/.claude/agents/<name>.md`
