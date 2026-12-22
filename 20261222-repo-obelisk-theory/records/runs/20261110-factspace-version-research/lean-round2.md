# Lean, round 2: the readings round 1 left out

Factspace-version research, round 2, session 62d1a55c, 2026-11-10. No tracker issue (Will's rules
for this work do not use the tracker). Agent-written by the prover subagent (Alpha Trion role) on
the lead's round-2 instructions. ADDED candidate encodings only: nothing is adopted, nothing is
selected, and nothing here is a question to put back to him. Lean file:
`theory/proofs/lean/Obelisk/VersionReadings2.lean` (namespace `Obelisk.VersionReadings2`), outside
the build root; axioms in `theory/proofs/lean/check/VersionReadings2Axioms.lean`. Reviewed
(`review-round2.md`, pass with changes, none blocking); findings 1 to 8 applied on 2026-11-10,
wording only (header and docstrings in the Lean file, and this note); no statement, proof or
declaration changed.

**Since this work: the cylinder.** Will has since ruled the cylinder an invariant of the model:
"you should encode the cylinder. the cylinder is to be considered an invariant from this point
forward. this is the model." A separate prover is checking which of the witnesses here lie inside
it. Nothing in this note or the Lean file has been edited for that ruling; until that check
reports, read every witness (and its numbers) as not yet checked against it.

## What is his, and what is the agent's

His words, verbatim. Turn 8 (`research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`, line 604,
as quoted in the stale-factspace brief): "definitely cell memory. my hypothesis is that the outside
dynamics will not sort of update their orientation to new order (new facts) until they are excited
or activated with respect to that structural factspace. i know i'm sloppily saying this, but some
agientic cells on the outside cluster and move etc on the basis of stale factspace, and it is only
through persuasion that they are activated to orient around an updated projection of order or
factspace". On what the held version should decide (ledger `dec-20261110-factspace-version-research-it`):
"i dont know this is a research question so lets research it". When a second question on it was
put to him (ledger `dec-20261110-research-and-deliberate-not-ask`): "I TOLD YOU I DO NOT HAVE
ANSWERS YET WE NEED TO RESEARCH AND DELIBERATE". He calls turn 8 a hypothesis.

Everything else is the agent's: the five readings as written, every added rule (each labelled
where it is added), every witness and its numbers, and every theorem. The list of readings is the
lead's (from `lenses.md` and `prior-art.md`). None of the readings is motivated by Canonicle or any
other application; their sources are the lenses (Levin, Deacon, Hoffman) and prior work (bounded
confidence, `prior-art.md` 4a).

## The picture for each reading

The common picture, as in round 1: two cells at one place outside the cone, halfway up, a little
way out from the surface. Factspace has moved on. One cell holds the current version, one an old
one.

**(A) Agent target.** The approved text puts the target on the agent, not the cell: an agent "is
whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a
cell", and "An agent is not one cell and not a cluster of cells" (`theory/CURRENT-POSITION.md`
§2). So here a version names, for each agent, a target pattern: a place for each cell the agent
moves. Two ways to say which version is in play:
- *(A1) the agent holds a version.* Then the two cells' own versions do nothing to their motion.
  If one agent moves both and holds the old version, both head for their places in the old
  pattern, the current cell included. If two different agents move them, they go where their
  agents' versions say. Picture: a shepherd with an old map; every sheep it drives goes where the
  old map says, whatever the sheep themselves know.
- *(A2) the agent reads the version each cell holds.* Then each cell heads for its place in the
  pattern its own version names for that agent; with one agent this is round 1's candidate (1)
  exactly, only now the map belongs to the agent. The agent's "pattern" at a moment is a patchwork
  of versions.
- *Two agents, one cell.* If two agents on different versions both move one cell, they pull it
  toward different places. Nothing in the theory says what the cell then does, and the encoding,
  by its own choice of definition, leaves such a cell unconstrained. The two different runs it
  exhibits show that silence of the definition; they are not a finding about the theory. One
  family of combination rules is offered, labelled as the agent's: a given choice of which agent
  prevails (a family indexed by that choice, not a rule that selects).

**(B) Dormant target (Levin lens).** The old version's target is there but silent. Left alone,
both cells slide straight in, side by side, and nobody watching could tell them apart. Disturb
both (here a disturbance is a given event that switches the cell into "re-form" mode; the push
itself is not modelled) and from then on each heads for the target of the version it holds: they
part, and the stale one settles at its old target.

**(C) Constraint (Deacon lens).** The old version does not point anywhere; it closes off routes.
Version `k` excludes, along each line straight in to the surface, the places closer in than a
floor. Both cells slide straight in, but the one whose version has a floor never goes below it,
and once at the floor it stays there until persuaded: a plateau, the "staircase" of the lens.
Whether the stale or the current cell is the one that stalls depends on which version closes more.
The two witnesses put that in by the floors they choose: they show the encoding can represent
either order, not that the lens predicts either.

**(D) Who can persuade whom (bounded confidence).** This one says nothing about motion. It says a
cell can be persuaded only by a cell whose held version is within a given distance of its own.
With the added rule that a persuaded cell takes the persuader's version: two groups of cells whose
versions are more than that distance apart, with nobody in between, never come to share a version;
groups within the distance can merge. A side effect of the added rule: no version that no cell
holds can ever enter, so once factspace moves past every version the cells started with, every
cell is stale for good.

**(E) Top of a ranking (Hoffman lens; encoded because it was cheap).** The version picks the cell's
next move outright, the best by its own ranking, and need not be about the surface. A stale cell
can then move outward while a current one beside it moves in.

## Lean names

| reading | law | main results |
|---|---|---|
| (A) | `AgentVersions` (A1 record), `agentSrc` (A1), `cellSrc` (A2), `SolelyMovedBy`, `FollowsAgents`; labelled rule `FollowsPrevail`; Core link `toCoreAgents`, `toCoreAgentsCell` | `toCoreAgents_target`, `toCoreAgentsCell_target`, `agent_cohort_converges` (A1), `cellSrc_iff_followsAim` (A2), `conflict_underdetermined`, `FollowsPrevail.toAgents`, `agent_can_raise` |
| (B) | `Engaged`, `FollowsDormant` | `dormant_iff_slide`, `dormant_same_until`, `dormant_part`, `dormant_converges`, `dormant_volume_le_of_undisturbed`, `dormant_can_raise` |
| (C) | `clipDep`, `clipRate`, `clipBy`, `excluded`, `FollowsConstraint` | `clipBy_departure`, `constraint_departure_le`, `constraint_not_enter`, `constraint_floor_holds`, `constraint_open_tendsto`, `constraint_stays`, `constraint_volume_le`, `constraint_stale_stalls`, `constraint_current_stalls` |
| (D) | `Near`, `Confidence` (with the labelled rule `adopt`) | `Confidence.held_from`, `Confidence.all_stale`, `Confidence.gap_persists`, `Confidence.split_never_merges`, `near_can_merge` |
| (E) | `FollowsRankTop` | `rankTop_place_succ`, `rankTop_outward`, `exists_rankTop_run`, `rankTop_can_raise` |

What the main theorems say, with their conditions:

- `agent_cohort_converges` (A1): a cell moved by one agent alone, that agent never persuaded, the
  cell's rates in `[ε, 1]` with `ε > 0`: its departure gap, height gap and signed angular gap to its
  place in the pattern of the agent's start version all tend to 0. The law does not read the cells'
  version record, so this holds whatever version the cell holds.
- `cellSrc_iff_followsAim` (A2): when one agent alone moves every label, (A2) holds iff round 1's
  `FollowsAim` holds with aim map `k l ↦ pat k a l`.
- `conflict_underdetermined`: one cell, two agents (one holding version 1, current; one holding
  version 0), both moving the cell, their targets for it differing; two runs, same start, same
  agents, versions and rate 1/2, both following (A), differ at moment 1; each is the run of the
  labelled rule with a different agent prevailing. Since `FollowsAgents` is by definition silent
  on a cell with two movers, this exhibits a silence of the definition, not a finding about the
  theory.
- `dormant_iff_slide`: with no disturbance at all, (B) is the slide, for every version record and
  every aim map. `dormant_same_until`: two cells at one place with the same rates, neither disturbed
  before moment `N`, share every place up to `N`, whatever versions they hold. `dormant_part`: both
  disturbed at or before `n`, at one place at `n`, same positive rate, their held versions' targets
  at different heights: different places at `n + 1`. `dormant_converges`: disturbed at some moment,
  never persuaded, rates in `[ε, 1]`: converges to the target of its held version.
- `constraint_not_enter`: a cell outside the places closed off by the version it holds at moment
  `n` is outside them at `n + 1`. A cell persuaded at `n`, holding another version at `n + 1`, is
  not covered for that other version.
  `constraint_floor_holds`: floors of every held version at least `φ` at the cell's (fixed) height
  and direction, start departure at least `φ`: departure stays at least `φ`. `constraint_stays`:
  unpersuaded from `m`, exactly at its version's floor (floor at least 0) at `m`: it never moves
  again. `constraint_open_tendsto`: all floors at or below 0, rates in `[ε, 1]`: departure tends to
  0. `constraint_stale_stalls`: two cells at one place, rate 1/2, old floor 1/4, current floor 0;
  the never-persuaded stale cell never goes below departure 1/4, the current cell's departure tends
  to 0. `constraint_current_stalls`: floors swapped, roles swapped. Both prove the lower bound
  1/4, not that the floor is reached (`constraint_stays` gives the stop once at the floor; it is
  not invoked in the witnesses). Which cell stalls is put in by the floors chosen (`wFloor`).
- `Confidence.gap_persists` (under the added adoption rule; the proof uses it, and without it a
  persuaded cell could jump across the gap): at moment `m` every cell holds a version at most `a`
  or at least `b`, with `b − a > δ`: from `m` on, each keeps to its side. `split_never_merges`
  (likewise under the added adoption rule): so a cell below and a cell above never share a version
  again. `held_from`: every version held later was held by some
  cell earlier. `all_stale`: every start version at most `k`, current version beyond `k` at `n`:
  every cell is stale at `n`. `near_can_merge`: two genuine cells (different places), versions 0 and
  1, `δ = 1`, one persuades the other at moment 0, same version at moment 1.
- `rankTop_outward`: under one move map (version 0: one unit farther out; later versions: land on
  the straight-in surface point), a cell holding version 0 has its departure rise by 1 and a cell
  holding a later version lands at departure 0.

## Drawn volume under the three drawings (tent `shadowOf`, sector `Sec`, sweep `sweep`)

Every statement below is for each `D : Drawing`, never the tent alone. Every "can rise" below is
one hand-built one-step witness (round 1's run `wRun`, re-read), not a general law.

- **(A): can rise.** `agent_can_raise D`: round 1's witness run (`wRun`) is a run of (A1) with one
  never-persuaded agent holding version 0 while factspace is at version 1; the drawn volume
  strictly rises from moment 0 to 1. One hand-built, one-step witness, as in round 1; not a general
  law.
- **(B): never rises while undisturbed, can rise after a disturbance.**
  `dormant_volume_le_of_undisturbed D` (inherited from `SlideLaw.FollowsSlide.volume_le`);
  `dormant_can_raise D`: round 1's witness run follows (B) with the moving cell disturbed from
  moment 0, and the volume rises. The dormant phase is never exercised there: the rise is round
  1's aim step. The only content specific to (B) is the contrast: undisturbed, the same cell's
  straight-in step from the same place at the same rate does not raise it
  (`straightIn_step_no_raise`).
- **(C): never rises.** `constraint_volume_le D`: (C) is the slide law at an effective rate, so it
  inherits `FollowsSlide.volume_le`. Departure never rises either (`constraint_departure_le`).
- **(D): no motion of its own.** It is a rule on versions; the drawn volume is whatever the motion
  law joined to it does. Nothing is proved for (D) joined to a motion law.
- **(E): can rise.** `rankTop_can_raise D`: round 1's witness run again, its move map built from
  round 1's aim map, so not an independent (E) phenomenon. What is specific to (E) is that
  departure can rise (`rankTop_outward`), a different quantity.

## What each would let one tell apart

Stale cell versus current cell at the same place, by what one could watch.

| reading | end place | timing | response to a disturbance | stalls | persistent groups | departure can rise |
|---|---|---|---|---|---|---|
| (A1) agent holds the version | set by the **agent's** version, not the cell's: a stale and a current cell moved by one agent head for the same version's pattern; moved by agents on different versions, they part | as the rates | heads back to the agent's pattern (by the law's form: each step aims at it from wherever the cell is; no separate theorem) | no, with rates ≥ ε (`agent_cohort_converges`) | cohorts by agent | toward a pattern place off the surface, yes |
| (A2) agent reads the cell's version | as round 1's (1): set by the cell's version (when the targets differ) | as the rates | as (A1) | no, with rates ≥ ε | not beyond (D) | as (A1) |
| (A) two agents, one cell | **not determined** without a combination rule | — | — | — | — | — |
| (B) dormant | the same until a disturbance; after one, set by the cell's version | the same until a disturbance | **this is where they differ**: after the same disturbance they part | no, with rates ≥ ε | — | as (A) |
| (C) constraint | the same line in; different depth: the one whose version has a positive floor never goes below it (`constraint_stays` gives the stop once at it) | the same until one reaches its floor | none of its own (a disturbance is not modelled here) | **yes**: never below the floor, and a plateau once at it, until persuaded; stale or current, depending on which version closes more (in the witnesses, put in by the floors chosen) | — | **no** |
| (D) who persuades whom | nothing of its own | nothing | nothing | nothing | **yes**: versions more than `δ` apart never merge | nothing |
| (E) top of a ranking | set by the version's move map | — | — | — | — | **yes**, the sign of the departure change can differ |

## What each requires that the theory does not yet have

- **(A1):** agents that hold versions, and a persuasion of agents (`AgentVersions`); which cells
  each agent moves (`moves`); a target pattern given as a place per cell; what a cell moved by two
  agents does (a combination rule); agents that persist across moments with a fixed `moves` (the
  approved text says "Whether agents persist across moments is empirical"; the encoding assumes
  they do).
- **(A2):** `moves`, the per-agent patterns named by versions, and a combination rule. Not agent
  versions or agent persuasion.
- **(B):** a disturbance (given from outside), the rule that it is remembered (the agent's), a
  setpoint carried by a version (the aim map round 1's (1) also needs), and the straight-in slide
  as the undisturbed motion (round 1's law, the agent's choice under W-050).
- **(C):** a floor per version (`floor`), the slide as the push (the agent's choice, matching the
  lens's "the gradient supplies the push"), and the rule that a cell already below its floor does
  not move deeper. General excluded sets are not covered: only those that, along each straight-in
  line, are a band reaching down to the surface.
- **(D):** a "who persuades whom" relation, a distance between versions (index distance here), and
  the adoption rule. With the adoption rule it also needs a **source of new versions**, which the
  encoding lacks: no cell ever comes to hold a version no cell held before (`held_from`,
  `all_stale`).
- **(E):** a move map per version (a ranking's top); the ranking itself is not encoded.

## Conflicts with the approved text

- **(A) and the argument `moves`.** `Core.Agents` was written so that "no field maps an agent to
  a cell or to a set of cells, so an agent is not one cell and not a cluster of cells"
  (`Core.lean`, lines 53-55). `moves : Agent → Set Label` is not a field of any structure; it is a
  plain argument of the laws, and it is exactly the agent-to-cells map Core deliberately leaves
  out. Reading (A) cannot be stated without it, and `toCoreAgents` stays inside `Core.Agents` only
  because `moves` is kept outside. It is read as "moves", not "is"; §2 does say an agent "moves
  cells", so the relation may be implied. Whether such a map is allowed is open, a meaning
  question for Will; the Lean header now says this too.
- **(A1) and turn 8.** In (A1) persuading a cell changes nothing about where it goes; only a change
  in its agent's version does. Turn 8 says cells are persuaded and are then "activated to orient
  around an updated projection". (A1) fits turn 8 only if persuading a cell reaches its agent's
  version, which nothing here encodes. Turn 8's "agientic cells" and §2's "is not itself a cell"
  already pull apart; (A) takes §2's side.
- **(A2), (B) and §2.** Both give a cell a target through the version it holds, the same tension
  round 1's review recorded for candidate (1) (cells carry no target in the approved text). (A2)
  routes it through an agent, which softens it; (B) does not. (B) does match §2's "and back to it
  when disturbed" in shape: the target shows in the return after a disturbance.
- **(C).** A floor is not a target, so it does not meet §2's line about targets head on; but it is
  still something a cell carries through its version, which the approved text does not give cells.
  Nothing is placed inside the cone (W-016): excluded places are all outside it.
- **(D).** The approved text has no persuasion between cells, and persuasion here is not L2
  activation (W-082, W-083). The adoption rule, together with W-016 (nothing can be placed inside
  the cone), means the inner cells of turn 7, which "update with new content", cannot be persuaders
  in this encoding: they are not among the cells. So under (D) with the adoption rule, nothing
  brings a new version to the outside cells. (The symmetry of `Near` means a cell that can persuade
  another can also be persuaded by it; this sits near his turn-9 words on persuasiveness and
  persuadability, but nothing here encodes or tests that.)
- **(E).** No direct conflict found; it allows outward motion, which no approved line rules out.

## What is not settled

- Which reading, if any, is right; whether readings combine (for instance (D) with (A2), or (B) with
  (C)). Nothing here chooses, and the question is his to deliberate with the research in hand.
- In (A): any combination rule beyond the labelled given choice; whether cell persuasion reaches an
  agent's version; agents that come and go or change which cells they move; nested agents.
- In (B): what a disturbance is, and the push it gives; whether a re-formed cell goes dormant again.
- In (C): excluded sets other than floors; the resumption after persuasion is not proved as such
  (only the plateau and the open-route approach).
- In (D): any statement about motion; a source of new versions; distances other than index
  distance; whether persuasion must be mutual.
- In (E): a ranking beyond its top; anything general about when the version makes a cell move out.
- All readings: whether the drawn volume can rise for a lone cell; any general law (each "can rise"
  is one hand-built one-step witness); which clock a moment is; anything about the hull.

## Build and axiom receipt

- Host macOS arm64. `lean --version`: Lean 4.34.0, arm64-apple-darwin24.6.0, commit
  `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`. Repository HEAD
  `ce12dcf22607995785521c5a3f7d67e3da3df00d`; the two Lean files and this note are uncommitted
  (no git writes). Nothing downloaded; no `lake exe cache get`, no `lake update`; no external
  prover; no remote search.
- `cd theory/proofs/lean && lake build Obelisk.VersionReadings2`: `Build completed successfully
  (8946 jobs)`. Rerun after the review changes (header and docstrings only): same outcome; the
  environment scan lists the same 185 constants, and the axiom log is byte-identical. No warning in `Obelisk/VersionReadings2.lean`; the 43 replayed warnings are in
  dependencies (`Cells.lean` 9, `CircleSegment.lean` 5, `Interior.lean` 29: deprecated Mathlib names
  and linter notes).
- `lake env lean check/VersionReadings2Axioms.lean`: 181 `#print axioms` lines (every public
  declaration of the module, from an environment scan, including generated ones such as
  `.eq_1`, `._proof_1`, `.match_1`). Every constant uses at most `propext`, `Classical.choice`,
  `Quot.sound`: 144 depend on some of them (131 on all three, 4 on `propext` and `Quot.sound`, 9
  on `propext` alone) and 37 on none. Four compiler-generated private declarations (`mHeld`'s match
  lemmas) cannot be named by `#print axioms`; the scan at the end of the check file runs
  `collectAxioms` on all 185 constants of the module, private ones included, and reports: axioms
  used (union) `Quot.sound, Classical.choice, propext`; constants with any other axiom: none. No
  `sorryAx`. The source contains no `sorry`, `admit`, `axiom` or `native_decide`.
- SHA-256 (after the review changes): `Obelisk/VersionReadings2.lean`
  `a6a0b31cc540e24ca9c2a7239c6b72c38c8781164db315acafb618947d349f2e` (first run
  `d6802060f48387fc42a7caf0fc751e47669fbcb1db819e96bf920c3f2e33cdaa`);
  `check/VersionReadings2Axioms.lean`
  `662268bdbf72436a80a650dc5946011f2e13ccc268796e5a9fd22a1824ad03d5` (unchanged); build log
  `2a466859f1eaaf370593cd2097127dc75d1f20420659773634d31fea10244df0`; axiom log
  `a19cf5a38bd25c22d41a68fd1d86ce99464926a9b3bf823248809f2559322b77` (unchanged) (both logs kept in the session
  scratchpad under `vr2/`, not in the repository, under the brief's write limits).
- Not done, under the write limits: no step in `theory/proofs/reproduce.sh`, no import from the
  build root `Obelisk.lean`.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.VersionReadings2
lake env lean check/VersionReadings2Axioms.lean   # last three lines: 185 constants, the three axioms, none outside
grep -nE 'sorry|admit|axiom |native_decide' Obelisk/VersionReadings2.lean   # expect nothing
```

A passing build shows the stated theorems follow from the encoded assumptions. It adopts no
definition, selects no reading and ratifies nothing.
