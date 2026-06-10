# 09 — Glossary

Every term the system uses, in one place.

**Agent / seat.** A single Claude Code subagent defined by one `.md` file in
`agents/`. "Seat" is the council-specific word — it emphasizes that the agent
occupies a fixed role with a fixed output contract.

**Arbiter.** The seat that reads the full transcript at the end and declares the
verdict. Cannot propose or critique; enters once, at arbitration, and decides.

**Background (phase 2).** Where the historian, base-rate-keeper, and
assumption-surfacer establish context before proposals are made.

**Base rate.** The reference-class outcome distribution — "how often do attempts
structurally like this actually succeed?" The `base-rate-keeper` supplies it to
fight inside-view over-confidence.

**Brief.** The scribe's restatement of the question + context digest +
constraints + success criteria. Emitted as contract `C-11` at the frame phase;
stored in `brief.md`.

**Contract.** A fixed text output schema a seat must emit, labeled `C-01`…`C-14`
in `council/_meta/contracts.md`. Contracts are how one phase's output feeds the
next.

**Convene.** To actually start a council session after triage approves it.

**decisions.log.** Append-only, one-line-per-session ledger of verdicts. The
skim view of a project's history.

**Deliberation.** The eight ordered phases (frame → record) that constitute the
actual debate, as opposed to pre-flight (who sits) and watch (outside council).

**Devil's advocate.** The seat that attacks every proposal on present grounds.
Distinct from the premortem-runner (which attacks from an imagined future).

**Dissent.** A losing position recorded in `dissents.md` because it's worth
reopening if the assumptions that defeated it change.

**Domain-check (phase 6).** Where specialists and value-keepers interject *only
if* their domain is relevant; everyone else passes in one line.

**Frame (phase 1).** The opening phase: restate the question, classify
reversibility, check the framing isn't a false dichotomy.

**Gate / gatekeeper.** Main Claude running the triage rubric. The gate decides
SOLO vs COUNCIL. The default is always SOLO.

**Guild.** A group of T3 specialists owned by one T1 sponsor. A T1 may only
nominate specialists from its own guild during pre-flight. Map in `guilds.md`.

**Kick-back.** The arbiter's verdict to send the question back to an earlier
phase for more debate. Max one per session.

**One-way / two-way door.** A decision that's hard vs cheap to reverse. The
`reversibility-checker` classifies every decision and recommends caution
weighting accordingly.

**Phase.** A stage of the session. Eleven exist: `watch` (outside),
`pre-flight-self-select`, `pre-flight-vote`, then the eight deliberation phases
(`frame`, `background`, `proposals`, `critique`, `response`, `domain-check`,
`arbitration`, `record`). Defined in `phases.json`.

**Pre-flight.** The two phases before deliberation that decide *who sits*:
self-select (each T1 says participate y/n + nominates specialists) and vote
(participating T1s vote specialists in/out).

**Premortem.** The exercise of assuming the project already failed and reasoning
backward to why. The `premortem-runner` emits a six-months-out failure obituary
(`C-05`).

**Project / slug.** One long-lived deliberation thread, stored under
`~/.claude/council/<slug>/`. A slug is its kebab-case identifier (usually the cwd
basename).

**Proposer.** A *template* seat spun fresh per question with an injected approach
to argue. Multiple proposers (2–3) run per session, one per competing approach.
They don't persist between sessions.

**Roster.** The list of seats that actually sat for a given session, with their
vote dispositions. Append-only in `roster.md`.

**Scribe.** The memory seat. Writes the brief at frame, tracks structure during,
and writes the decision doc + dissents at record. The only seat (besides the
arbiter's verdict) that produces durable files.

**Self-select.** A T1 deciding, in pre-flight, whether the question is in its
wheelhouse (`PARTICIPATE: yes/no`).

**Session.** One run of the deliberation for a project, recorded as
`sessions/session-NN.md`.

**Session-buffer.** Transient scratch file (`session-buffer.md`) where main
Claude appends council-relevant context between sessions. The scribe digests and
truncates it at the next convene.

**SEVERITY: blocking.** The highest value-keeper escalation. The arbiter must
address every blocking concern before it can declare a winner; otherwise its only
legal move is a kick-back.

**Specialist.** A T3 seat with deep domain knowledge, summoned only when voted in.

**Sponsor.** The single T1 that owns a T3 specialist's guild. The specialist's
`sponsor:` frontmatter field names it.

**Steelman.** Recasting the *weakest* version of an argument in its *strongest*
form. The `steelmanner` does this when the devil's advocate flags a strawman.

**Tier (T1 / T2 / T3).** The three classes of seat. T1 = core machinery +
value-keepers (self-select & vote); T2 = process/perspective seats (phase-bound);
T3 = domain specialists (vote-gated, guild-organized).

**Triage.** The gate's rubric for SOLO vs COUNCIL, run by main Claude on every
`/council <question>`.

**Value-keeper.** A seat whose job is to flag proposals that violate a documented
rule or preference (emits the `C-06` schema). Most personalized seats are
value-keepers.

**Verdict.** Either the gate's SOLO/COUNCIL decision (triage) or the arbiter's
chosen/tied/kick-back decision (arbitration), depending on context.

**Watcher.** An outside-council observer that fires on triggers and *suggests*
convening to main Claude. Never convenes anything; never talks to the user
directly.
