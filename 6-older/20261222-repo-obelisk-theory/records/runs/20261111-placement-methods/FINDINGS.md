# Findings: methods that place observed things from data

> **Tracker #162** (filed afterwards by the bookkeeping session `e13cf057`, 2026-11-11; note agent-written). Where this file says the tracker is pending or that no issue exists, read #162.

Agent-written 2026-11-11 by the worker session on branch `claude/activation-l2-answer-0de6a4`. Tracker: pending (no issue exists; the lead is asked to file it). Nothing here is adopted, no method is recommended, and nothing about another field is evidence about the theory.

It rests on two source sweeps by the `skyfire` agent, searched through Will's Emergent Mind API (`sweep-spectral.md`, 24 queries; `sweep-geometry.md`, 24 queries), and on this session's reading of one Lean definition.

**Review.** Independent review by the `starscream` agent in `review.md`: pass with changes, 13 findings, against the version with SHA-256 `a7d56285…`. All 13 are applied here. The corrected text was not rechecked. The reviewer opened no source; it checked this page against the sweeps and the Lean source, and worked its own exact examples. *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* Rechecked 2026-11-13 (tracker #211): the review's new RECHECK section has 1 open (low; the fetch-summary disclosures, now added as a dated note in section 6).

**How far the sources can be trusted.** The API indexes arXiv only, so the founding papers on eigenvector and diffusion coordinates are cited through later papers that restate them. About 25 papers were opened, through a tool that returns a summary of the page (some long pages only to their first 100,000 characters); about 38 were read at abstract depth only. Locators and quotations were not checked against raw text. In the geometry sweep, author names came from the agent's memory. Two of that sweep's page summaries added reasoning of their own (a check on one paper, an inference on another), which the sweep flags. The sweeps read the conjecture records at commit `c366e558` of `claude/session-e13cf057-20261111`; the wording of C-044, C-046 and C-047 has changed since the brief's `49b1d6c8`. The statements below about currents round loops and about levels rest on abstracts and on another session's unreviewed notes. "Sweep's judgment" marks the agent's reasoning, not a source's.

"Activation" in this literature means cells or units firing. It is not Will's activation, and nothing below is to be read as it.

**Words used below.** A *balanced* law: at the settled state as much passes each way along every link. A *driven* law: not balanced, so at the settled state something circulates. A *first-order linear* law: the change in each amount is in proportion to the amounts now. *Damped rotation*: a pattern that turns round a loop while it fades. An *embedding*: a way of giving each thing coordinates computed from data. C-046 is the conjecture record on expression at fixed places; C-044 is the record on the loop between places and the surface; C-047 is the record on what places outside can learn of the inside.

## In short

1. **None of these methods can, by itself, place anything in the cone.** Each recovers a geometry only up to a family of changes that leave its output equally valid. What the cone needs fixed is what they leave free or set by convention: which way is up, where the direction round the axis starts, the unit of height, and any angle. Which point is the top may be suggested by the data, up to a sign or a tie; its position (its level, or where it sits relative to a centre the method imposes) is left free or set by convention.
2. **No established method was found that tests for a fixed top point or a fixed opening angle.** Where a cone angle appears, it is given in advance or fitted freely. The search was arXiv only, so this is "not found", not "does not exist".
3. **The bridge to what is already proved is real, and conditional.** For a balanced law that is linear in the amounts, the eigenvector coordinates of the law's own operator are its slowest-fading patterns (in continuous time, or for a small enough step). C-046's collecting and easing laws are of that kind (read in the Lean source; linear because the field is held fixed). The bridge holds when the operator is the law's own links and rates. Built from a similarity graph of readings, the same arithmetic describes the analyst's graph.
4. **Four consequences for C-046** (the sweep's judgments; two checked by the reviewer with exact examples, two corrected by it; in continuous time, or under C-046's step condition): a field that only eases passage leaves no trace in the settled pattern but changes how disturbances fade; the settled pattern alone cannot tell a balanced law from a driven one; every such law settles to one pattern, balanced or driven, so cycles that persist would reject the whole kind; and the exact mark of a driven law is a lasting net current round a loop.
5. **The loop record's leading pattern is not a spectral coordinate.** It plays the part that, for a random walk, is played by the constant pattern that spectral embeddings discard. But the loop's round trip is not a random walk, so its leading pattern is not constant and carries content (sweep's judgment).
6. **Tests for tree-likeness, hierarchy and curvature describe how far apart things are in the records, not a cone**, and levels read from a directed graph fix differences of level, never the level of the top (sweep's judgment; the part on levels rests on abstracts and another session's unreviewed notes).
7. **A story of motion laid over intensities at fixed places cannot be recovered from those intensities** without strong assumptions (shown for the classes of model the two papers study).

## 1. What each family gives and what it leaves free

| Family | What comes out | What is left free or set by convention | Source in the sweeps |
|---|---|---|---|
| Eigenvector coordinates of a similarity graph or a diffusion (Laplacian eigenmaps, diffusion maps, kinetic maps) | coordinates in which distance is a diffusion or kinetic distance of the chosen operator | each coordinate's sign; the basis within a repeated eigenvalue; scale; the origin, which the method sets at a weighted centre (sweep's judgment); on an evenly spread ring, the direction round it only up to rotation and reflection (sweep's judgment); results depend on sampling density unless corrected, and on the similarity chosen | `sweep-spectral.md` 1, 3 |
| Embeddings into a curved space (hyperbolic, Lorentzian; from the physics session's notes, extended) | points up to rigid motion of that space | the centre: that the root sits at the origin is a choice made by the fit, not found by the data | `sweep-geometry.md` 4 |
| Representations scored by inner products | points up to any invertible linear map | lengths and angles, so any 45° property means nothing there (sweep's inference from the identifiability result) | `sweep-geometry.md` 1c |
| Learned metrics and fields over coordinates | a metric carried with the coordinates; a fitted field | the coordinates themselves are arbitrary; only the carried metric is meaningful; in gaps between data the geometry is the fit's own smoothing | `sweep-geometry.md` 1a, 1b |
| Levels from a directed graph | differences of level along links | one constant per connected piece, so the top's level is not fixed; the unit is one link (sweep's judgment, from abstracts and another session's unreviewed notes) | `sweep-geometry.md` 2e |
| Tests of tree-likeness and curvature | a property of distances in the records | no distinguished point (sweep's judgment); weak baselines and known false positives; one curvature estimate converges only for a special class of random graphs | `sweep-geometry.md` 2a to 2d |

The count of eigenvalues before a gap does not give the number of independent directions: a later coordinate can be a repeat of an earlier one at a finer scale (`sweep-spectral.md` 3).

## 2. The bridge to what is already proved

**What is established** (`sweep-spectral.md` 2).

- For a process that is balanced and has a gap in its spectrum, the leading eigenvectors after the first are exactly the patterns that take longest to fade. Under the same conditions, diffusion and kinetic coordinates are those eigenvectors, each scaled by how long it lasts. Those coordinates are eigenvectors on the side of ratios to the settled pattern; the corresponding patterns of amounts are the settled pattern times them.
- That the groups those eigenvectors separate are the long-lived groupings is proved only in limits (small noise; nearly separate blocks). Without a gap there is no theorem.

**How it meets C-046.**

- C-046's collecting and easing laws are linear in the amounts: in `DriftDiffusion.lean` the net flow at a place is the sum over links of rate times amount, with rates that do not depend on the amounts (`netFlow`, `flowStep`; read in the source by this session at `13bbce4b`, not built). They are linear because the field is held fixed. `Balanced` there is exactly pairwise balance. The in-place law of that module is of a different form, and no such mapping applies to it.
- C-046 item 6: its uniqueness is the statement that the first eigenvalue is simple; its convergence, under the step condition, is the statement that every other pattern fades. The first eigenvector is the settled pattern, constant only when written as a ratio to that pattern.
- The spectral coordinates are the next eigenvectors. C-046 proves nothing about them. In continuous time, or with a step small enough that each place sends out at most half of what it holds per step, a disturbance fades as a sum of real, non-oscillating terms, slowest first, and the slowest are the spectral coordinates. With C-046's larger permitted step, a pattern can alternate in sign while it fades, and the slowest pattern can be the most rapidly alternating one (reviewer's exact example: four places on a ring, every rate 1, step 0.49). This is a consequence of linear algebra, not a result in the record, and not in Lean.

**The sweep's judgments on C-046** (its own reasoning; no source states them for this case).

1. A field that only eases passage (item 5) leaves the settled pattern even but changes the slower patterns and their timescales: invisible at rest, visible in how disturbances fade. Checked by the reviewer: three places in a line, with the eases changed from (1, 1) to (1, 2), keep an even settled state while the slowest pattern changes.
2. The settled pattern alone cannot separate a balanced law from a driven one. Checked by the reviewer: three places in a triangle with a circulating bias have the even pattern settled, yet the law is not balanced. So item 4's relation between the field and the settled gradient is necessary for balance and is not evidence of it.
3. (As corrected by the reviewer.) In continuous time, and for the discrete step whenever each place sends out less than it holds in one step (the condition C-046's convergence theorem uses), every finite, connected law of this kind, with non-negative rates and the total kept, converges to one settled pattern, balanced or driven. With a larger step a run can diverge. At the boundary step a law can cycle for ever: with period two if balanced, and with any period, for example a rotation round a loop, if driven.
4. (As corrected by the reviewer.) What singles out a driven law exactly is a lasting net current round a loop at the settled state. Damped rotation while fading proves a law is driven, but its absence does not show balance: a driven law can fade with a real spectrum (reviewer's exact example: three places with rates each way between the first and second and between the second and third, and one way from the third to the first).
5. A decomposition at several scales is a ranking of the law's patterns by how long they last, with groupings that coarsen as the time scale grows, when the operator is the law's own. For a similarity graph the same arithmetic ranks the analyst's graph.

**How it meets C-044** (sweep's judgment). It does not, as an embedding. The record's results use only the largest value of the round trip and where its pattern lives. Nothing was found bearing on its threshold.

**How it meets C-047** (sweep's judgment). Related only. That fewer readings than unknowns leave the inside undetermined is the same counting fact as in any linear recovery. A spectral method also cannot tell an arrangement from its mirror image.

**Where the bridge stops.**

- The estimators in this literature are written for the state of one moving system, or for a cloud of sampled points. For fixed places the matching object is the law for the amounts held at the places, and estimating its operator needs series of amounts at fixed places.
- The convergence theorems assume points sampled at random from a smooth space. A designed lattice is not random, and the cone has an edge and a top (sweep's judgment).
- Anything driven loses the guarantee of a real spectrum and the simple distance picture.

## 3. What would have to be checked before a learned coordinate is read as one of the theory's

At least these (the sweeps' judgment; `sweep-spectral.md` 5, `sweep-geometry.md` 6, merged). Passing all of them would still not establish coordinates. The approved text binds here: "Reliable extraction alone does not establish coordinates. A constructed geometric example does not validate a method for assigning coordinates to observations." (`theory/CURRENT-POSITION.md`, section 8).

1. **Which operator.** Built from the theory's own links and rates, or from similarity of readings. Only the first carries the bridge.
2. **A rule for sign, origin and scale, stated before looking.** It cannot come from the method.
3. **The zero of the direction round the axis**, set from outside the data.
4. **The point read as A is located by the data**, not by centring, normalising or a loss that pins it.
5. **The unit of height** fixed by something other than one link or a normalisation.
6. **How tightly the representation is pinned down.** If only up to a general linear map, no length or angle may be read from it.
7. **Insensitivity to how densely things were recorded**, and to the similarity chosen, with that choice frozen before outcomes.
8. **Stability** across methods and across disjoint halves of the records, with a gap large enough to control it.
9. **No repeated directions**, and the number of dimensions found without being imposed.
10. **Prediction on records held out of the fit.**

## 4. Predictions that could fail

Twenty are written out so that an application could run them: nine in `sweep-spectral.md` section 4 and eleven in `sweep-geometry.md` section 5. None was run, and no data was fetched. Those that bear most directly on the records:

| What it tests | Prediction | It fails if |
|---|---|---|
| A coordinate is a true fading pattern of a law | its implied timescale is the same whatever the lag at which records are compared | the timescale drifts with the lag |
| The law is balanced | the lagged covariance of the amounts is symmetric and the slow eigenvalues are real | it is asymmetric beyond sampling error, or a complex pair appears. Real slow eigenvalues are necessary, not sufficient. For amounts at fixed places this also needs a model of their noise, not yet derived |
| Spectrally found groups are long-lived | the measured time to leave each group matches its eigenvalue and far exceeds the time to settle inside it | exit times do not separate from internal times |
| Coordinates reflect arrangement, not how often things were recorded | coordinates agree across the density corrections | they rotate materially between them |
| Angles can be read from a representation | two independently built representations align by rotation, reflection and uniform scale as well as by a general linear map | only a general linear map aligns them |
| Motion adds anything over fixed places | adding a transport term does not improve held-out prediction of intensities at fixed places | it does. In the class of model one paper studies, a symmetric starting pattern makes the two impossible to tell apart |
| Levels | link directions are more aligned than in a shuffled baseline, held-out directions are predicted, and records stating the declared top sit among the highest levels | any of the three fails. A pass fixes differences only |

One of the eleven is the geometry sweep's own construction, not an established method: in a representation that passes the alignment test, a cone with its top pinned at the declared place of A and a 45° half-angle is compared with a cone fitted freely. It tests a slope in the theory's own coordinates and uses no pairing or angle between points taken from A. The approved text says "The meaning of the 45° angles remains open." (`theory/CURRENT-POSITION.md`, section 2, line 102), and a constructed example does not validate a method.

## 5. What this does not establish

- That any of these methods places anything correctly, or that the cone can be recovered from data.
- Anything about activation, the third reading, the room around the cone, the density line or the "approached but never reached" hypothesis.
- No law of change is chosen. The judgments in section 2 are about what C-046's family implies and how it could be told from a driven one.
- Nothing is built on a pairing or an angle taken from A. Distances in these embeddings are quantities of a chosen operator and mean nothing until tested.

## 6. Limits and conduct

- **Not covered:** diffusion wavelets (the API returned no source, so nothing of substance is said about them); the founding papers on eigenvector coordinates (not in the index); the classical theorems on long-lived groupings; the classical theorem behind judgment 3; classical bounds on distortion; neural fields with a distance constraint; tests of treeness from phylogenetics.
- **API use:** 48 queries by the two sweeps (they ran at the same time) and one test query by this session. The script printed 8,105 of 10,000 remaining after the last call. Each sweep saw the other's calls; the totals are consistent with no other user. (An earlier message of this session to Will suggested another session was drawing on the account. That was unsupported.)
- *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* The geometry sweep also reports that the fetch summary for 2410.22729 added a check of its own (a Gaussian version of the counterexample), not relied on, and that the summary for 2012.10559 offered an inference about curvature and scale, marked as an inference (`sweep-geometry.md` line 216).
- **The key** was copied from the file the physics session saved, on Will's selection "Use the saved key (Recommended)" in a dialog this session put to him (a selection, not typed words; the option's text said the key would be read from that file, copied to this session's scratch folder, never printed and kept out of the repository). It is in this session's scratch folder only. It was never printed and is in no record. The brief written afterwards tells agents never to copy it; the copy this session made is a departure from that wording. Whether the copy is deleted is for the lead and Will; a deletion needs his word.
- **Conduct on the web:** no PDFs were fetched or cached and nothing was refused. One possible lapse: in the spectral sweep the gap between reading a site's robots file and the first page request was not timed and may have been under the 15 seconds asked. One paper was opened from a number the agent recalled, after the API queries missed it.
- Nothing was run on data. No Lean was built. Nothing is committed.

## 7. For the lead

- No tracker issue exists for this work. His words starting it were typed or clicked in this session and cannot be checked from the repository; none is in the ledger. Typed: "have we pursued these research paths?" and "make sure as always you are using emergent mind api". Clicked: the reply button "Yes, sweep it", which sent those words, in answer to this session's question "Run a source sweep on these methods for placing things in the cone?".
- The judgments in section 2 bear on how C-046's test sentence is worded. They are the sweep's reasoning as corrected by the reviewer, and want a check by the theorist before anything is changed.
- A second, larger piece of work is under way: `records/runs/20261111-structure-methods/` (every method in two texts he pasted, which he directed be explored thoroughly).
