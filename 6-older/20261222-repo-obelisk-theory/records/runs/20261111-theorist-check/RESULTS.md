# Results: the theorist's check of the candidate sharpenings (tracker #163)

Agent-written 2026-11-11 by the worker session on branch `claude/activation-l2-answer-0de6a4`. Nothing here is adopted. A Lean proof here verifies only the stated proof under the stated assumptions; it is not approval of a claim, and every law it concerns is an agent-written candidate. No record, approval, ledger entry or tracker entry was changed. Nothing is committed, and nothing under `theory/` was written.

**What was checked.** The candidate statements in `../20261111-structure-methods/FINDINGS.md` sections 2 and 3, about twenty-five in all, each derived by a literature sweep and none checked by a theorist. Five checks by the `alpha-trion` agent, one per group of records: `T1` to `T5` in this folder, each with a Lean file in `lean/` and an exact-arithmetic script.

**How the Lean was run.** Files in `lean/` are compiled by `leancheck.sh` against the library already built in the main checkout, which is read and not written. They sit outside the theory tree. This session re-ran all five after the checks reported:

| File | Theorems and lemmas | Axiom reports | Errors | Gaps (`sorry`, `admit`, `native_decide`, `axiom`) | Axioms named |
|---|---|---|---|---|---|
| `T1_LoopSwitch.lean` | 41 | 34 | 0 | 0 | the three standard ones only |
| `T2_RoundTrip.lean` | 54 | 52 | 0 | 0 | the three standard ones only |
| `T3_StoreMemoryMedium.lean` | 55 | 70 | 0 | 0 | the three standard ones only |
| `T4_BalancedLoops.lean` | 68 | 68 | 0 | 0 | the three standard ones only |
| `T5_WavesInsideCone.lean` | 37 | 37 | 0 | 0 | the three standard ones only |

The axiom reports cover the new theorems and the record theorems they rely on. The checks read the lead's branch `claude/session-e13cf057-20261111` at `c2a9ea2e` and, after it moved, `5b543b94`; the reviewers read it at `d5b01b11`. The Lean modules relied on are the same at all three, apart from one comment line in `WholeSystem.lean`. One point of provenance is left open: in the main checkout the source of `RecordSharpenings.lean` is 54 seconds newer than its built file, and it could not be rebuilt from here (no `lake`). Every declaration used from it exists in the source as read, so the risk is small, not zero.

**Overlap with the lead's branch.** While these ran, the lead's session proved nine of the candidates in Lean as C-051 (`RecordSharpenings.lean`), and added C-050, C-052. The checks cite those and do not re-prove them, except for some one-place cross-checks in T1 that were written before the note arrived and agree with C-051. What follows says, for each candidate, what is new here.

**Words used.** As in the findings. *Balanced*: at the settled state as much passes each way along every link. *Driven*: not balanced. *Round trip*: from places to the surface and back. *Switch*: gain times the largest value of the round trip equal to one. *Lit state*: a non-zero resting state of the loop.

## 1. Verdicts

TRUE: true as stated. CORRECTED: true after the correction given. FALSE: false, with a counterexample. CITED: rests on a published theorem not proved here.

### The loop's switch (C-044). Report: `T1-the-loops-switch.md`

| Candidate | Verdict | In Lean here | On paper only |
|---|---|---|---|
| One response gives the mean-field magnet | CORRECTED: holds for positive gain, on non-negative states with non-negative couplings and drive; one special case of the class | `response_tanh`, `response_rat` | |
| Size just past the switch, one place | TRUE, with constants: in proportion to the distance past the switch when the response bends at second order; as its square root when straight to second order and bent at third | exact forms and two-sided bounds, including `tanh_state_bounds` (C-051 has three responses already) | the general constants |
| Size just past the switch, many places | CORRECTED: for the state that is positive at every place, the order of growth needs only a positive leading pattern (no symmetry, no connectedness, no single largest value) and two-sided bounds on how the response bends near zero. Without connectedness there are also lit states that are zero at some places; these theorems do not cover them. Only the exact constant needs a single largest value | `lit_between`, `lit_order_one`, `lit_order_two` | the exact constant (matched numerically on three places, and by the reviewer on a table that is not symmetric); its error terms need one more order of smoothness than the report first assumed |
| Upper limit below the switch | TRUE, and place by place, which is stronger than C-051's weighted total | `below_switch_bound`, `lin_exists`, `lin_unique` | |
| How loose that limit is | CORRECTED: at one place the ratio of the true state to the limit is exact; the limit is close exactly when the drive is small compared with the square of the distance from the switch. The findings' example was not a small drive | `rat_ratio` (the exact ratio and both bounds) | the "only when" half (confirmed numerically by the reviewer) |
| Slowing near the switch | CORRECTED, and only under an added law of change (the records have none): below the switch, for a response with a slope at zero, the rate is exactly the distance from it; above, a multiple of that distance set by the response (one and two in the two cases in Lean; a half in a third case, by numerics only); with a drive the rate stays above zero | `rate_at_silence`, `rat_rate_lit`, `tanh_rate_lit`, `rate_lit_nonneg`, `rate_driven_ge` | the many-place rates (the report's formula for them had a slip, corrected after review; one numerical case agrees) |
| Sharp at every finite size | TRUE. New: at one place, the size of the lit state goes to zero at the switch for every response in the class, so it never jumps | `onset_continuous` (with the record's `switch_on_iff`, `no_switch`) | many places: the same follows from the two-sided bounds of the row above, under their hypotheses |
| No hysteresis from the loop alone | CORRECTED: at most one lit state at each setting when every place is coupled to the rest; "stable" needs an added law | `at_most_one_lit`, `rows_lit_of_irreducible` | |

### The round trip's structure (C-044, C-041). Report: `T2-the-round-trips-structure.md`

| Candidate | Verdict | In Lean here | On paper only |
|---|---|---|---|
| The round trip is a table of inner products | TRUE for the record's overlap encoding, with non-negative weights | the factorisation and non-negative values (C-051 item 3 has the first part) | |
| Every value in order when a surface sends back less | TRUE. The record says only the largest value is compared. The library had no such theorem, so the step was proved here | `eigenvalues_mono`, `Mρ_eigenvalues_mono` | |
| The switch computed on the patch side | TRUE; the largest values agree when both index sets are non-empty | eigenvector transfer both ways; characteristic polynomials; the rank bound | "number of non-zero values equals rank" |
| What never comes back | TRUE, and exact: a sending pattern returns as nothing exactly when it cancels at every patch that sends anything back | `loopM_kills_iff` | |
| One block per direction | CORRECTED: needs a hypothesis nobody had stated, that no patch of the surface contains points of two directions | `OwnDirection` and the block results; two bridges to the cast; comparison with C-052 | |
| Rank as a lower limit on channels | TRUE as linear algebra only | `rank_through_channels` | |
| Shared outside supply makes uncoupled places move together | TRUE as a caution (one example is enough for a caution): identical uncoupled places have equal resting states at every shared drive; places with no round trip at all move the same way for any non-decreasing responses (through an added per-place step). Not shown for unequal responses with self-returns. Resting states only; no law of change | `shared_drive_equal`, `shared_drive_exists`, `shared_drive_comonotone` | |
| A self-sustaining state looks driven to a straight-line fit | CORRECTED: the strict form is FALSE. The local gain is at most one, and can equal one | `slope_le_secant`, `lit_local_gain_le`, `g8_counterexample`, `answer_local_gain` | the many-place version |

### The store, the memory example, the medium (C-045, C-049, C-042). Report: `T3-store-memory-medium.md`

| Candidate | Verdict | In Lean here | On paper only |
|---|---|---|---|
| (One minus rest level) times speed of return equals the loss | TRUE with steady arrivals; a stepped form is given with the range of step for which it is a speed of return | on the record's `plainRate` | |
| No loss: final hardness depends only on the total | TRUE for the continuous law with light varying in time (an extension; the record's light is fixed) | solves the law; every solution has that form | |
| The same in a stepped law | CORRECTED, if this stepped law is added (none is on file): order does not matter; how the total is split across steps does, by an exact amount | product form; permutation invariance; the example 3/4 against 1 | |
| With loss, order matters | TRUE (the stepped example again under an added stepped law) | an exact two-step example | the continuous case (complete; checked by the reviewer) |
| The memory example is a fold | CORRECTED in wording only: the statement needs either non-negative gain or the states kept to non-negative hardness and sending. The counterexample without either is a rest at negative hardness and negative sending; on non-negative states a negative gain gives only silence, so nothing changes there. Lit states exist exactly when the gain exceeds one and a stated inequality holds; at equality one state appears at finite size; beyond, exactly two | existence, the fold point, the two closed forms, for the general family (C-049 and C-051 have parts) | |
| Stability in the memory family | TRUE under the added two-speed law, at every speed ratio: the upper state is stable and the lower a saddle to small disturbances; silence is stable to small disturbances at every gain | the signs of the determinant and trace at the two lit states; the four partial slopes at silence | that those signs give stability or a saddle (the standard linearisation theorem, cited; at silence a direct bound, because the answer has a corner there); attraction from large disturbances is not proved |
| A leaking store and the simplest excitation kernel | CORRECTED: same form; the hardening store differs in two exact ways | continuous and discrete convolution forms; the two differences | |
| The medium's walk as a two-state heading chain | TRUE | the two-by-two table for heading totals | |
| Heading totals carry no order information at the second level | TRUE | zero signed area between any two times (an added definition) | all higher levels |
| Three estimates of the switching chance | CORRECTED: two are exact identities in the module; the third is a statistical fit needing a model of noise; one of the two says nothing at an even split | cites `imbalance`, `cast_point_share` | |

### Balanced laws and loops (C-046, C-050). Report: `T4-balanced-laws-and-loops.md`

| Candidate | Verdict | In Lean here | On paper only |
|---|---|---|---|
| Loop products agree exactly when the law is balanced (general converse) | TRUE on any finite set connected in the direction of flow, with non-negative rates. That every link carries a rate both ways follows and need not be assumed | `kolmogorov_iff`, `balanced_two_way`, `balanced_pattern_unique` | |
| Loop products do not change under a change of units | CORRECTED: the re-expression that keeps what passes along each link multiplies each rate by its sending place's factor; the per-link ratio changes by the ratio of the two factors. Each loop product is multiplied by the same factor, so their equality and their ratio are unchanged. The re-expressed law carries the unit in front of the change and is not of the record's form unless the units are all equal | `netFlow_unit`, `loop_unit`, `loop_unit_iff` | |
| A field can make curvature | CORRECTED. The reason given in the findings ("uses the difference, so its loops cancel") is FALSE: a rate can depend only on the difference and be balanced against nothing. Exact condition for one family; exact condition on triangles for rates depending on the difference | `fieldRate_balanced_iff`, `triangle_field_iff`, `cubic_not_balanced`, `triangle_diff_iff`; the counterexample's arithmetic (4 against 3) is `lead_counterexample_triangle`, and that it is balanced against no positive pattern is C-051's `diffRate1_balanced_eq_zero` (C-051 item 8 also has the sufficiency) | necessity of the ratio condition for all differences, given that the rate is measurable or bounded on an interval. Without that regularity it is false (the reviewer's counterexample) |
| Balance as symmetry of the weighted one-step table | CORRECTED: which side the weighting goes on depends on the index convention; a non-zero step is needed | `balanced_iff_weight_symm`, `two_wrong_side` (C-051 item 9 has the main statement) | |
| Symmetry at a single later lag is not enough | TRUE, even strictly inside the step condition | `lag_symm_not_balanced`, `oneway_boundary_three` | |
| When the weighted table is positive semi-definite | CORRECTED: when each place keeps at least half of what it holds; on the ring of four with all rates one, exactly then | `weight_psd`, `ring_psd_iff`, `ring_not_psd_049` | |
| A decreasing quantity | TRUE in a broader scope than stated (no balance needed), as "never rises" only. Relative entropy to the settled pattern never rises, in continuous time (given a positive solution, which is assumed and not constructed) and in one step at or inside the boundary step, for any law with non-negative rates, a positive settled pattern and positive amounts. It can stay constant away from the settled pattern: at the boundary step a law that only permutes the amounts keeps it fixed for ever | `relEnt_antitoneOn`, `relEnt_flowStep_le`, `relEnt_flowRun_antitone`, `weightedSq_dist_fall` | |
| The steepest-descent form | CITED: a published theorem for continuous time; not unique; not proved here | | |
| Upkeep at a positive rate | CORRECTED: needs rates positive both ways. An added quantity from another field's accounting is non-negative and is zero exactly when the law is balanced against the state | `entProd_nonneg`, `entProd_eq_zero_iff_current`, `tri_entProd_pos` | |
| Traffic along links is at least the transport distance | TRUE in the dual form | `traffic_dual`, `flowRun_traffic` | |
| A driven law can cycle with any period at the boundary step | TRUE for every period of three or more: a one-way ring of n places, n at least three, started with everything at one place, returns after exactly n steps and not before. With two places the one-way ring is the balanced swap | `onewayRing_*` | |

### Waves, the inside, the cone (C-043, C-047, C-040, C-041). Report: `T5-waves-inside-cone.md`

| Candidate | Verdict | In Lean here | On paper only |
|---|---|---|---|
| Lattice rule, rectangle increment and split agree on the whole grid | TRUE in the form the findings already carry after their own review; the other first-level signature feature does not vanish. The wording "signature feature" comes from the sweep; its source was not opened in this check | `lattice_three_way`, `sum_field_rule_and_product` | |
| The same on the records' worked grid of places | NEW, TRUE: on the triangular grid of the records' worked example (`sliceGrid N`: one upright half-plane, stopped at separation 1 from the axis by choice, "not an edge of the space" in the record's words), the rule on every unit square inside it holds exactly when the field splits there. A region with a hole fails. Not proved on the unbounded region, round the axis, or for the walk's law with boundaries | `slice_rule_iff_split`, `slice_explicit`, `ring_counterexample` | |
| A split field's table has rank at most two | CORRECTED: that is only necessary; the exact statement is "no interaction term" | `split_iff_no_interaction`, `rank_le_two_not_split` | |
| The settled pattern is a rank-one table in each direction | CORRECTED: true on a rectangle; the grid of places is a triangle, where the test is that every unit-square minor inside the region vanishes | `collect_rank_one`, `slice_minors_iff_log_split` | |
| Readings over several moments determine the inside | TRUE under a known linear law, in rank form; the first moments, as many as the inside has parts, decide whenever any number does. With an unchanging inside and too few places, no number of moments suffices. No record supplies such a law | `first_dim_moments_iff`, `stack_injective_iff_rank`, `static_not_determined` (C-051 item 10 has the basic facts) | |
| What the ledger shows | TRUE as corrected: the stores' total follows from the starting total, the places' amounts, supply and every loss | `stores_total` | whether the split among patches is readable (an example only) |
| Recovery of weights at known positions | TRUE exactly when the table from places to inside points has full rank; a mirror-symmetric pair fails for every profile | `weights_determined_iff_rank`, `mirror_pair_fails`, `two_point_example` | |
| "Almost every choice of places works"; uniqueness for a continuous inside | CITED or unproved: rest on properties of the profile not established here | | |
| One loop round the axis | TRUE: the region of cells is a circle of directions times a convex region | the product description, no cell on the axis, convexity, the retraction formulas | that the description by direction and distance is a continuous two-way correspondence, that the retraction is continuous, and the shape of the circle (complete on paper for the cell region as the Lean defines it; checked by the reviewer) |
| The lattice rule is not a curvature condition | TRUE | `loop_sum_zero`, `product_violates_rule` | |

## 2. Statements in the findings that are false or need correcting

In `../20261111-structure-methods/FINDINGS.md` (that file is left as written; this list governs where they differ):

1. **"The collecting law uses the difference of the field between the two ends, so its loops cancel."** False as a reason (T4; C-051 item 8). What suffices is a condition on the ratio of the rate one way to the rate back.
2. **"Places in different directions share no patch of the surface"** (In short 7). Stronger than proved. The cast record proves they share no surface point. Whether they share a patch depends on how patches are cut (T2).
3. **"…splits into one block per direction if each place's cast lands only on its own strip."** The wrong condition. The right one is that no patch contains points of two directions (T2).
4. **"A saturated, self-sustaining state … would look driven from outside."** Too strong. It reads as driven, or at most as exactly at the switch; never above it (T2).
5. **The loose-bound example "at a small drive".** That drive was a hundred times the relevant scale. The limit is close only when the drive is small compared with the square of the distance from the switch (T1).
6. **The many-place size law "when the round trip is connected with a single largest value".** Only the exact constant needs that; the order of growth of the state that is positive at every place needs only a positive leading pattern and two-sided bounds on how the response bends near zero (T1).
7. **The slowing-down factor above the switch** is not one in general (T1).
8. **"A rank-one table in each direction"**, and the test built on it: on the triangular grid of the records' worked example the test is the minor condition (T5).
9. **"Determined in exact arithmetic"** for two profiles: a sketch resting on cited results, not a result (T5).
10. **"Three estimates of the switching chance"**: two exact identities and one statistical fit (T3).
11. **The memory example** should say the gain is non-negative or the states are non-negative (on non-negative states nothing else changes); "the silent state is stable at every gain" means stable to small disturbances, under an added law (T3).
12. **The change-of-units sentence** should name the re-expression, and say that the re-expressed law is not of the record's form unless the units are equal; **"where every link carries a rate both ways"** follows from balance and need not be assumed; **"connected"** must mean in the direction of flow (T4).
13. **"Positive definite only for small enough steps"** should read: positive semi-definite when each place keeps at least half of what it holds (T4).
14. **"Upkeep at a positive rate"** needs rates positive both ways, and is another field's accounting only (T4).
15. **The traffic prediction** holds in its dual form (T4).

In `../20261111-placement-methods/FINDINGS.md`: judgment 3's convergence "in continuous time" is not proved anywhere in the records (T4). Its "any period" for driven laws at the boundary step now has a candidate proof for every period of three or more.

## 3. Points about the records themselves, for the lead and the theorist

None was acted on. Each is a proposal.

- **A credit to the cast record that it does not earn.** C-044 item 8's prose and its independence test, and C-052 item 5's sentence "C-041 gives the first half of that condition, that casts in different directions land on no common patch" (branch at `d5b01b11`), credit C-041 with a fact about patches. C-041 item 5 proves only that strips, which are sets of surface points, in different directions are disjoint. Whether two directions share a patch depends on how patches are drawn. The hypothesis needed is that each patch lies within one direction, or within one sector, which then is what "direction" means (T2 `OwnDirection`, `cast_cross_zero`, `ownDirection_of_sectors`). C-052 does state the hypothesis, as `RespectsDirections`; only its credit to C-041 is wrong. C-044's theorem `strict_fails_across` is unaffected.
- **Two cautions are worded for the whole class and hold only for their examples.** C-044's caution bullet and C-051's caution on reading a self-sustained state say it "is read as driven from outside". For the whole class the true statement is: read as driven, or at most as exactly at the switch; never as above it (T2 `lit_local_gain_le`, `g8_counterexample`).
- **C-044's limits line** "Only the largest value is compared in item 7, not every value in order" is overtaken by a candidate proof here, outside the theory tree, that every value compares.
- **C-050's** "periods other than three for driven laws" can be narrowed: every period of three or more has a candidate proof here. A driven law with period two exists (the ring of four) and is not in Lean.
- **C-046's** assumption line says "symmetric links" while its corrected test sentences speak of one-way driven laws; they hold under C-050's assumptions.
- **C-043's** open line ("the wave law on the cone's own region with its boundaries") is narrowed, not closed: the rule holds exactly when the field splits, on the records' worked slice grid. Not proved on the unbounded region, round the axis, or for the walk's law with boundaries.
- **C-049** could take the general existence condition, the fold point, and the sign conditions for stability to small disturbances at every speed ratio (the step from signs to stability is the cited linearisation theorem).
- **C-051** marks the shared-supply caution "not in Lean"; a candidate proof of two cases is here.

## 4. What was not proved

- The exact many-place constants and rates near the switch (paper and numerics), and the size of lit states that are zero at some places.
- The half multiple for slowing (numerics only); the "only when" half of the looseness criterion (paper).
- Attraction from large disturbances in the general memory family; the step from the sign conditions to stability (cited theorem).
- Proved nowhere, on paper or in Lean: the steepest-descent form; equality of traffic with the transport distance; existence of continuous-time solutions (assumed where used).
- Necessity of the ratio condition for all differences: on paper only, and only with a regularity assumption on the rate; false without it.
- The lattice rule on the unbounded region, round the axis, or for the walk's law with boundaries.
- Shared supply for unequal responses with self-returns; a driven law with period two.
- "Almost every choice of places works", and uniqueness of a continuous inside.
- The last topological step for the loop round the axis in Lean.
- The joining of C-046, C-042 and C-047 by one response function was not checked.
- No statement here concerns activation, the third reading, the room around the cone, the density line or the "approached but never reached" hypothesis. The added quantity in the upkeep row is another field's accounting and gives none of them a meaning. Where a result needs a law of change, it is stated as "if this law is added"; no law is chosen.

## 5. Review

Two independent reviews by the `starscream` agent, of the files frozen by SHA-256 (the hashes are at the top of each review): `review-1.md` (T1 and T2) and `review-2.md` (T3, T4, T5). Both verdicts: pass with changes; 7 findings and 10 findings. Neither found a compiling proof of a wrong statement, a vacuous hypothesis, or a breach of the limits. Each re-ran the Lean (exit 0, no gaps, the three standard axioms only) and tested with files of its own: a non-vacuity instance of the many-place bound, exact checks of the counterexample response, and two scratch proofs (negative gain on non-negative states gives only silence; the two-place swap at the boundary step is a permutation).

All 17 findings are applied in this page; none changed a verdict from true to false. What changed:

- Narrowed to what the Lean gives: the many-place size (the everywhere-positive state, with bend bounds); continuity at the switch (one place); the looseness criterion and the slowing multiples (which halves are Lean, paper or numerics); shared supply (two cases); the decreasing quantity (never rises; can stay constant); any period (three or more); stability (signs in Lean, the step to stability cited).
- Reworded: "the cone's own grid" is the records' worked slice grid, so C-043's open line is narrowed and not closed; the memory example's correction matters only off non-negative states; the change of units carries two caveats; the paper-only column no longer lists things proved nowhere; necessity of the ratio condition needs regularity and is false without it.
- Section 3: the first bullet now says exactly what C-044 and C-052 get wrong (a credit to C-041) and what they do not; a bullet on the two cautions was added.
- In `T1-the-loops-switch.md`: a slip in the many-place rate formula (−pε, not −ε + pε) and a missing smoothness condition on two error terms, both marked where corrected.

Not reviewed: the cited theorems; whether the built library files match their sources byte for byte; the theorist's check scripts line by line (reviewer 1 wrote its own; reviewer 2 ran them).
