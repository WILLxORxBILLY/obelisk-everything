# Inventory: Obelisk's run records, research reviews, design and software

Agent-written, 2026-11-08. Inventory only: nothing here is approved, rejected or folded into our model.

Billy's ruling (2026-11-08, verbatim): "you should treat our model here as the absolute reference. you should treat the zip file and its contents as prior work that can be leveraged to move our model further along in certain places, and you should be wise about what does or doesn't travel across the two models"

`OB/` is the extracted zip; run folders are under `OB/records/runs/`. "Will" in Obelisk is Billy.

**One frame before the details.** Obelisk places its cells *outside* the cone ("nothing can be placed inside the cone", W-016) and calls the cone surface the ideal. Our model places *facts inside* and *expressions (standards) outside*. Obelisk's opposition rule (a cell "carves" the interior points it opposes) maps exactly onto our standing: an Obelisk cell at depth D and direction θ acts like our expression at depth D and direction θ + 180°, and "opposed" equals our "beyond the standard" (s < 0). I checked the sign agreement on 2,000 random pairs with my own script, not with Obelisk code (`OB/research/threads/geometry.md` gives their side; our side is THE-SPACE Definition 4.3). So **Obelisk's cells travel to our outside, as expressions, not to our facts.** 

## 1. The empirical record

Nearly everything was run in made-up worlds driven by the "shrink fastest" rule. Only the ratification-essay line touched real text. `OB/STATUS.md` §2 is Obelisk's own summary.

### The synthetic law (W-030)
- Will, 2026-10-24, "okay agreed" to "each cell moves to shrink its drawn region fastest" as a declared rule **for test worlds only**: not a claim about real systems, silent on H1 and activation, drawing unselected (scope quoted in `20261027-flow-test-v5/RESULTS.md`). Velocity is minus the gradient of the gap, the extra room the drawn region adds around the cone.
- Read through the frame, it moves standards toward the surface (where, by our Theorem 5.1, every fact falls within them). Our law moves facts and activation, not standards. **Relation: absent on our side.**

### Flow tests: does the software move cells correctly? (77 of 77)
- `20261024-flow-test`: "no" by its own rule, from a precision defect and a tucked cell moving early. **Superseded.**
- `20261025-flow-test-rerun`: after the fix, "yes", 77 of 77 criteria pass under tent, sector and sweep. All starts were repeats, so not prediction. **Evidence of software fidelity only.**
- `20261027-flow-test-v5`: identical bit for bit. **Evidence, same scope.**

### Identifiability: can motion tell the drawing rules apart?
- `20261025-ident-test`: stopped at its noise-free check by a margin bug. **Superseded.**
- `20261025-ident-test-v4` (reproduced bit for bit by `20261027-ident-test-v5`): error at telling tent, sector and sweep apart from one lone cell. Chance is 66.7%.

| blur (share of cone height) | timed, one window | timed, five windows | untimed, one window |
|---|---|---|---|
| 0.01 | 1.9% | 0.42% | 19.7% |
| 0.03 | 19.8% | 5.6% | 46.0% |
| 0.1 | 48.0% | 34.7% | 60.0% |

  Will then set the bar for any real test: positions to a hundredth, three hundredths only with five looks (W-032, "Ok"). **Evidence, synthetic, an upper estimate of what data allow.**
- `20261027-rule-floor`: the floor that more looks did not remove is mostly the decision rule's lean toward the sweep, not the data's limit. Pooling independent starts cuts the error at blur 0.03, 100 looks, from 13.2% to about 8%. Not refuted on its preregistered criteria.
- Synthetic design pilots (evidence of limits): `20261027-squeeze-tolerance` (a shared squeeze can fake another drawing), `20261027-anchors` (anchors remove it), `20261027-own-target-pilot` (a self-targeting writer passes every check), `20261027-pairwise-reader` (no simulated reader reached a hundredth), and eight more of the same kind from 27-28 October.

### Geometry packets (proofs, not tests of the world)
- `20261023-where-cells-go` (a lone cell heads to the surface, leaning down) and `20261026-attraction-map` (two cells never push apart, proved).
- `20261026-activation-speed`: a common activation x only rescales time, gap(t; x) = gap(x·t; 1) (proved). This is our "activation is the clock" (PROOF-DYNAMICS §0). **Relation: same.**
- `20261029-predictions`: the theory alone predicts almost nothing; anything with bite needs a motion rule the theory lacks.

### Rival dynamics, 29 October (`20261029-rival-dynamics`)
- Four made-up motions (our rule, its reverse, bounded confidence at ε 0.3 and 0.7, a null drift) under three drawings, with shuffled time as a known-false control.
- INCOMPLETE by its frozen definition (one start hit a CPU limit); every check passed.
- All four headlines read "the drawings differ observably at this precision". The reading-at-a-tenth headline rests only on reversed-rule worlds pinned at the software's 0.999 height cap. Without them it reads "not settled".
- Preregistered predictions: 16 borne out, 16 not, 4 not scoreable (`STATUS.md` §2.4). No drawing favoured. Dynamics were never compared with each other for a verdict. **Evidence about the drawings, within made-up rules.**

### Real text: the ratification essays
- `20261027-corpus-count`: 136 documents counted by metadata only. Eight writer-clause runs reach four dated essays, all Hamilton or Madison. No opponent of the Constitution has four on one clause. **The collection is too thin for the many-writer test.**
- `20261028-direction-check-run`: one cheap Claude reader, 921 calls, no money. Sign-only question: do a writer's placements mostly move inward and downward? 60 essay-to-essay steps; 19 moved beyond the essay's own uncertainty; 13 of the 19 moved "the other way". 13 is the bar, so the verdict is **AGAINST at the bar**, by the thinnest margin. Caveats: one reader, mostly Hamilton, near a coin toss; Federalist 69 gives 4 of the 13.
- `20261028-second-reader-run`: the mid-size reader failed its known-answers quiz on 1 of 12 anchors. It read no essay (14 of 1,078 calls). Will: "1, fine. go" (W-047).
- `20261029-real-text-close/LESSON.md`: the failure routes to **the instrument** (too coarse by ten times for W-032; never qualified; a language reader cannot repeat itself exactly), then the mapping. It reaches no hypothesis. Will closed the line ("Ok. Go.", W-049).

### What "Hold" (W-058) stopped
- Will, 2026-10-29, "Hold" to "scope the real-text step now ... or hold?". It stopped the head's plan to design a further real-text test from the rival loop's precision findings. No real-world test of Obelisk motion has run since.

The empirical audit (§2) also cites earlier Federal Reserve text runs outside this zip; not inspected here.

## 2. The research-review verdicts (arkenOS, 2026-11-04)

- **Theory audit** (`theory-audit.md`). Sound conditional geometry and reading calculus; no law of dynamics, no validated instrument, no normalization-free progress number. Weakest points:
  - generating motion by descent on the gap, then measuring gap reduction, checks only itself;
  - the product V = L2 × L3 can reverse its ranking between two allowed normalizations (proved with an exact counterexample);
  - "state is sufficient" and "well-formed windows" can become escape hatches;
  - fixed-ray proofs do not carry over to free cells.
- **Empirical audit** (`empirical-audit.md`). The best evidence is the honest negatives; the positives are few and ordinal. Weakest point: the unearned step from repeatable verbal orders to numerical geometry. Asks whether numerical geometry is needed at all.
- **Formal foundations deep pass** (`obelisk-formal-foundations-deep.md`). A reference-relative geometry plus a calculus of admissible observations, supplying interfaces for a generative model but no generative model; the reading ignores intermediate history, so it cannot explain trajectories. Its open questions include which state is sufficient, when activation can be aggregated, and what would earn an attractor or asymptote claim.
- **Founder intent review** (`obelisk-founder-intent-review.md` on `-deep.md`). Accepts the reconstruction: Obelisk aims to explain how activation becomes constructive, wasted or destructive work, and text is one application. Corrections:
  - the shift of L2 from compliance to activation is a real gain, because only the later reading can express vigorous opposition to A;
  - the "renewal" gap is two gaps, a missing mechanism and a scalar that cannot tell maintenance from inactivity;
  - "renewal" is the agents' word, not Billy's.
- **Method integration** (`obelisk-method-integration.md`). The strongest foothold is the exact Lorentz/Klein/de Sitter correspondence: the Euclidean pairing equals the Lorentz pairing after a reflection, and "replacing E by β without the reflection would change the cuts". Other points:
  - choose a drawing by stated axioms, or report a sign only where all drawings agree;
  - Shapley activation needs a declared game, since cancellation is not apathy.

## 3. Conjectures that touch dynamics (`OB/theory/conjectures/`; all open)

C-002, C-005 and C-007 are pointer records. Their text is in `OB/origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/EXTENSIONS.md` (E1, E4, E6). C-011 points to CURRENT-POSITION line 263.

| ID | Claim | Relation to our law and light-cone reading |
|---|---|---|
| C-002 (E1) | An agent's reference may be a repeating cycle it returns to after a disturbance. | **Compatible.** Our cells are fixed-point attractors; our cycle is a trigger-driven excursion that rests, self-sustained only above critical tension (§13). |
| C-005 (E4) | A smooth (Lipschitz) gap rate means a positive gap never reaches zero: H1, via Grönwall. | **Absent on our side** (no gap). Our nearest result is geometric: levels approach the surface and never meet it (Theorem 3.2c). |
| C-007 (E6) | Circulation is a nonzero winding of the agent's mean direction, global, output, local, input or the reverse. | **Same idea, compatible.** We fix one direction, outer → input → inner → output, about −269° per event. Data: the direction was not supported (undirected beat directed). |
| C-011 | Internal motion, directional circulation and endogenous cycles are strong unproved implications. | **Compatible.** Our directed drive K and tension-driven waves are one concrete candidate. |
| C-035 | Markov on state, not configuration; configuration plus trace narrows the gap; the remainder is unnamed state. | **Same.** Our cells' activation, recovery and tension T are state beyond position; history-built tension went with surge length (+0.56, exploratory). |
| C-036 | Quiet means maintained configuration ("loops all the way down"); no unforced relaxation to the cone; inactivity is not fit. | **Same** as stay put when quiet. Fit differs: Obelisk's is nearness to the surface, ours is standing under a standard. |
| C-037 | A cell's steady state is a loop, its phase part of the state; factions are Kuramoto-locked clusters; charge is a latent coupling catalyst; Koopman modes, not quantum. | **Phase-as-state and Koopman: same.** Mechanism differs: our cells are excitable units that rest, clustered by symmetric cohesion, not locking oscillators. Charge resembles our tension T. |
| C-038 | A pulsating envelope of nested cycles; regime shifts preceded by rising variance and autocorrelation (Scheffer 2009); asymmetric equilibria more fragile (first test negative). | **Early warning: same prediction** as our §13 (not supported in our exploratory test). **Conflicts** with our "no intrinsic period" below criticality. |
| C-039 | A Gaussian time-average gives a "pragmatic surface"; change read on it is window-invariant. | **Absent on our side.** C-039 itself proposes it as a diagnostic only. |

## 4. Testing apparatus: PROGRAM-DESIGN §5 and §6 against our gates and contract

Ours: the Gates A to D in `event-study/ml_pipeline/PIPELINE.md`, `ml_pipeline/CONTRACT-EVENT-STUDY-DRAFT.md`, `guard.py`, `canary.py`.

**Obelisk has, we lack:**
- **The evidence ladder** (§5.1): formal, software, synthetic recovery, known cases, reliability, blind prediction, replication; a hypothesis needs an instrument at rung 4. Our channel mapping was never qualified.
- **Instrument qualification** (§5.4): known order, discriminant contrasts, edit tests, a surface-feature rival, test-retest, cross-family agreement.
- **The A-swap control** (§5.3): rerun under a second axiom; readings that do not change are not relative to A.
- **Freeze** (§5.5): hashes of protocol, inputs, code and axiom; predictions with predicted, refuting and inconclusive regions. Our guard freezes only the test set.
- **Severity checks** (§5.6): known-false controls such as shuffled dates or the opposite dynamic, which must fail; a matched no-change control; a one-line severity statement.
- **Robustness across admissible choices and four kinds of replication** (§5.7, §5.8); **belief-dynamics worlds** (§5.12) as both recovery tests and rival laws.
- **A four-way verdict** (§5.11): Corroborated, Refuted, Inconclusive, or Invalid (a failed validity check speaks only about the instrument).
- **Failure routing** (§6.2): record, instrument, mapping, open choice, auxiliary, hypothesis, core. A core change needs replication across instruments.
- **D/H/Q material roles**, Q being a registered future interval.
- An independent reviewer on every run; call and CPU caps; stop rules.

**We have, Obelisk lacks:**
- **A generative law tested on real series.** Obelisk's only law is synthetic by ruling (W-030) and its one real test was sign-only.
- **Billy's explicit approval** at each phase gate.
- **A leakage-safe split** with a single-use holdout (`guard.py`) and a planted-leak canary.
- **Named strongest simple rivals** (persistence, average response, no response), metric as a ratio to no response, and an **ablation of our own mechanism** (the undirected law). Obelisk never compared dynamics for a verdict.
- A declared episode rule over a sourced 586-row chronology, with EDA first.
- **A Gate D report** that splits supported (countermovement lag, 5 of 5 holdout) from not supported (direction, decay).

## 5. The software

**License.** Code is MIT ("Copyright (c) 2026 canonicledaddy and contributors"; keep the notice). Original theory text and diagrams are CC BY 4.0 (credit, link, mark changes). `theory/sources/` is private and unlicensed (`OB/LICENSE.md`).

**Package** (`OB/package/src/obelisk/`, Python 3.12+, standard library at its base):
- `window.py` applies the State Law to one window, routing Absent, Inoperative, Unsigned and contradictory windows; `normalize.py` holds two named normalizations.
- `geometry.py` covers cone volume, departure, the pairing B, opposition and gap. `cells.py` and `polar.py` hold labelled cells and routes.
- `regions.py`, `flow.py` and `drawing.py` hold the drawings (tent, sector, sweep; hull and shadow) and the W-030 flow.
- `meg.py` is an L2 instrument: maximum-entropy goal-directedness (MacDermott et al. 2024) on a finite MDP, signed, clipped to [0, 1].
- `worlds/`: test worlds, the reading chain, rival dynamics and scoring.
- Tests: 238 passed, 1 known failure (`20261030-head-handover/HANDOVER.md` §5).

**Viewer** (`OB/package/viewer/`; Vite and three.js 0.184 via npm, needs Node, not installed here). It draws cells, references, opposition, the envelope and scaffolding over ordered windows; `flow.html` draws lone-cell paths and the landing map. Its JS ports (`cells.js`, `flow.js`) are tested against the Python.

**Reuse for us** (observations, not picks):
- **Geometry correspondence.** `studies/geometry-correspondence/` and `research/threads/geometry.md` give exact Klein/de Sitter identities that match our Theorems 4.2 and 4.4. Their naive-swap counterexample could serve as a test case for `py/test_space.py`.
- **MEG (`meg.py`).** An activation instrument, but it measures goal-directedness, not salience including opposition (W-082).
- **Rival worlds and scoring** (`worlds/rivals.py`, `rival_scoring.py`). A bounded-confidence rival and a shuffled-time control fit our pipeline's severity gaps.
- **The State Law outcomes** (Absent, Inoperative, Unsigned, contradictory): a data-quality vocabulary we lack.
- **Not reusable as is:** the drawings and W-030 flow (they act on cells outside the cone, our standards), and the viewer (an npm build; our pages are single files loading three.js 0.152.2 from a CDN).

## 6. Billy's own words

From `OB/records/WILLS-WORDS.md` (Claude Code sessions only, through 2026-10-30 00:35 UTC). Time is UTC.

1. 2026-10-22 08:36:47: "no, nothing can be placed inside the cone. and we're ditching the fixity of the height when measuring the departure ray. also, expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units. activation is what L2 is measuring." (parts are W-016, W-017)
2. 2026-10-22 08:44:56: "the central question: what, actually, occupies the state space? and how should it be schematically mapped such that it becomes measurable and networked within the obelisk framework?"
3. 2026-10-22 09:08:37: "wait tell me the consequences no more 45 degree cone duality?"
4. 2026-10-22 09:14:41: "So what is the point of the cone if the distance from its surface doesn't matter"
5. 2026-10-22 09:19:16: "We can still measure distance from the surface even if that isn't the reference point"
6. 2026-10-22 09:47:34: "When did we say the envelope has to contain every single cell?"
7. 2026-10-22 09:49:57: "I say we just focus on measuring L2 because L3 is even more unmeasurable without L2"
8. 2026-10-22 10:25:08: "Tell me why distance from A isn't just the simple measurement for cell coordinates"
9. 2026-10-22 17:31:10: "L2 is a degree. the spatial mapping of the cells is idk, separate but related, to L3?"
10. 2026-10-23 04:44:53: "I don't know, are there cells that are more material than the cell you're referencing here?"
11. 2026-10-23 05:26:12: "I never said the cells are placed there after, we're just forced to measure them post hoc because we don't have a dynamics algorithm or anything"
12. 2026-10-23 06:36:59: "Find out where the cells go. Remember that there are exams and coordinate in addition to the dynamics and drawing. Do a breakthrough. We're really getting close here"
13. 2026-10-26 20:31:35: "Keep the tent as the working default; let a test on real motion decide the drawing." (W-031)
14. 2026-10-29 02:12:26: "idk.... i feel like we're far removed from the core of the whole project. OODA loop and come back to me with what you think are the highest value next steps"

From `theory/APPROVALS.jsonl`, 2026-10-30, where WILLS-WORDS stops:

15. W-082: "what i quite literally mean is how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system, recognized as being a guiding reference for co-actors withing the same system ... low activation = something like apathy towards the A"
16. W-083: "remember we're not necessarily talking about social systems here. nothing in the theory requires human domain"
17. W-080, on the "Three cones in one cone" session (about 2026-10-08; three cones in one at scale 2√3 − 3, entailment cones, holonomy; kept at `theory/sources/three-cones-202610/`): "it should be in the obelisk research library or whatever. there's legitimate provenance and findings and highly relevant stuff in there"

From Discord, quoted in the conjecture files (not in WILLS-WORDS or APPROVALS), 2026-10-19:

18. C-036: "people still go to work and go through the motions and run their progrommatic loops. it's really loops all the way down."
19. C-038: "you'd see basically a pulsating envelope that is in some sort of equillibrium until it's very evidently not and then disorder happens and the statespace gets rearranged and then the new supersupercycle begins."
