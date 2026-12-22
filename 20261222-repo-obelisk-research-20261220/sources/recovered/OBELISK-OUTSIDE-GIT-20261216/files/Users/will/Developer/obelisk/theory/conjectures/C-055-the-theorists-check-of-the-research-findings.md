# C-055 The theorist's check of the research findings: what is newly proved, by the record it sharpens

```text
id: C-055
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/CheckLoopSwitch.lean, Obelisk/CheckRoundTrip.lean, Obelisk/CheckStoreMemoryMedium.lean, Obelisk/CheckBalancedLoops.lean, Obelisk/CheckWavesInsideCone.lean]
assumptions: [those of the records each item sharpens (C-040 to C-052); where an item needs a law of change that no record has, it is stated as "if this law is added"; every response, rate and constant named is an example]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #171). `proved` means the statements below are Lean theorems under the stated assumptions. The proofs are the nested research session's (tracker #163): five files checked there by a theorist agent and reviewed twice, taken into the proof tree here unchanged and built here. No law is chosen and nothing is adopted. Independently reviewed at `bd037ca3` (pass with changes, findings 92 to 100 in `records/runs/20261111-formal-edition/review.md`; the copies were confirmed faithful to their sources); the corrections were rechecked and found closed at `a3b04de8`.

## Where it comes from

A research session explored every method in two texts Will pasted and derived about twenty-five candidate sharpenings of the records, none checked (tracker #163). C-051 proved nine of them. That session then ran its own theorist's check of all of them: 47 statements, of which 27 were true as stated, 18 true only after correction, and 2 rest on published theorems not proved here. Its results page, with every verdict, is pinned at `records/runs/20261112-theorist-check-intake/input/RESULTS.md`. This record states what is new in Lean beyond C-040 to C-054. Where C-051 already has a result, it is not repeated.

## Statement

**The loop (sharpens C-044, C-051).**

1. **Size past the switch, for many places.** For a state that is positive at every place and close enough to the switch, with a round trip that has a positive leading pattern (a pattern positive at every place that the round trip returns multiplied by a positive number), and two-sided bounds on the response's ratio near zero: the state is held between two multiples of the leading pattern, and it grows in proportion to the distance past the switch when the response bends at second order, and as its square root when the response is straight to second order and bends at third. No symmetry, connectedness or single largest value is needed for the order of growth. (`lit_between`, `lit_order_one`, `lit_order_two`)
2. **The ceiling below the switch, place by place.** Below the switch the driven state is, at every place, at most the state of the loop with a straight-line response, which exists and is unique. This is stronger than C-051 item 2's weighted total. At one place, for the saturating response γy/(1 + y), the ratio of the true state to the ceiling is exact. (`below_switch_bound`, `lin_exists`, `lin_unique`, `rat_ratio`)
3. **The switch is sharp but not sudden.** At one place, for every response in C-044's class, the size of the lit state tends to zero as the switch is approached from above: it never jumps. (`onset_continuous`)
4. **At most one lit state, among non-negative states, when every place is coupled to the rest.** (`at_most_one_lit`, `rows_lit_of_irreducible`)
5. **One response is the textbook magnet.** The hyperbolic tangent, with positive gain, on non-negative states with non-negative couplings and drive, is in C-044's class; its lit state obeys the square-root law with explicit bounds. It is one member of the class, not the class. (`response_tanh`, `tanh_state_bounds`)
6. **If a law of change is added** (the loop records have none): relaxing toward the answer, the rate of recovery from a small disturbance at silence is exactly the distance below the switch; at a lit state it is, to first order in the distance above, a multiple of that distance, one for one response and two for another; with a drive it stays above zero. (`rate_at_silence`, `rat_rate_lit`, `tanh_rate_lit`, `rate_driven_ge`)
7. **Every value of the overlap round trip compares, not only the largest.** If a surface sends back less at every patch, every characteristic value of the round trip, in order, is no larger. C-044 item 7 compared only the largest. (`eigenvalues_mono`, `Mρ_eigenvalues_mono`)
8. **What never comes back, exactly.** A pattern of sending returns as nothing exactly when it cancels at every patch that sends anything back. (`loopM_kills_iff`)
9. **One block per direction needs a condition on patches.** For places below A, each landing only where its strip meets a patch, the round trip splits into one block per direction when no patch contains surface points of two directions. That is a condition on how patches are cut. C-041 proves only that casts in different directions share no point of the surface. (`OwnDirection`, `cast_cross_zero`, `ownDirection_of_sectors`)
10. **A self-sustained state is read as driven, or at most as exactly at the switch; never as above it.** At one place, at a lit state the local gain is at most one, and it can equal one. So the caution in C-044 and C-051 holds in this form for the whole class, and its strict form is false. (`lit_local_gain_le`, `g8_counterexample`)
11. **Shared supply, in Lean for two cases.** Identical uncoupled places have equal resting states under every shared drive; places with no round trip at all move the same way under any non-decreasing responses. (`shared_drive_equal`, `shared_drive_comonotone`)

**The store, the memory family, the medium (sharpens C-045, C-049, C-042).**

12. **The memory family, in general.** (Largely C-051 item 7 again; new here are the single "exactly when" and the counterexample at negative gain.) With positive constants and non-negative gain, resting states other than silence exist exactly when the gain exceeds one and a stated inequality holds; at equality there is exactly one, at finite size; beyond it exactly two, in closed form. Without non-negative gain there is a resting state at negative hardness and sending, so the condition is needed. (`nonsilent_exists_iff`, `fold_unique`, `two_rests_exactly`, `negative_gain_rest`)
13. **Signs that go with stability, for the whole family.** Under C-049's two-speed law, at every ratio of the two speeds: at the upper state the rate matrix has positive determinant and negative trace; at the lower state negative determinant; at silence the four slopes are those of a stable state. The entries of that matrix are written out in the module, with the slopes of the two rates proved separately; the module does not derive the matrix as the derivative of the system as one statement. That these signs give stability to small disturbances, or a saddle, is the standard linearisation theorem, cited and not proved here. (`upper_stable_lower_saddle`, `nonsilent_det_sign`, `silence_det_trace`)
14. **With no loss, only the total received matters; with loss, order matters.** For the continuous law with light that varies in time, the final hardness depends only on the total received. If a stepped law is added (none is on file), order does not matter but how the total is split across steps does; with loss, under that same added stepped law, an exact two-step example shows order matters. (`noLoss_only_total`, `steppedNoLoss_perm`, `steppedNoLoss_split_matters`, `steppedLoss_order_matters`)
15. **The store's test in stepped form.** If that stepped law is added, C-051 item 6's identity has a stepped form, with a range of step that is sufficient for the factor to be a speed of return (not shown necessary). (`stepped_identity`, `plainIter_tendsto`)
16. **The medium's two headings are a two-state chain**, and their totals carry no information about order at the second level: the signed area between any two times is zero. (`headingTot_step`, `headingPath_area_zero`)

**Balanced laws and loops (sharpens C-046, C-050, C-051).**

17. **Loop products agree exactly when the law is balanced.** On any finite set of places connected in the direction of flow, with non-negative rates, a law is balanced against a positive pattern exactly when, round every closed walk, the product of rates one way equals the product the other way; and then every link carries a rate both ways, and the pattern is unique up to a multiple. C-050 item 3 had one direction and the triangle. (`kolmogorov_iff`, `balanced_two_way`, `balanced_pattern_unique`)
18. **A quantity that never rises, without assuming balance.** For any law with non-negative rates, a positive settled pattern and positive amounts, the relative entropy to the settled pattern never rises in one step at or inside the boundary step. It can stay constant away from the settled pattern: that follows from this item together with item 19's ring, which only permutes the amounts, and is not a separate theorem. (`relEnt_flowStep_le`, `relEnt_flowRun_antitone`)
19. **Every period of three or more.** A one-way ring of n places, n at least three, at the boundary step, started with everything at one place, returns after exactly n steps and not before; it is balanced against no positive pattern. C-050 had period three. (`onewayRing_period`, `onewayRing_not_before`, `onewayRing_not_balanced`)
20. **When the weighted one-step table is positive.** For a balanced law, when each place keeps at least half of what it holds, the table of C-051 item 9 is positive semi-definite; on the ring of four with all rates one, exactly then. Symmetry at a single later lag is not enough for balance, even strictly inside the step condition. (`weight_psd`, `ring_psd_iff`, `lag_symm_not_balanced`)
21. **Upkeep.** With rates positive both ways, a quantity taken from another field's accounting is never negative and is zero exactly when the law is balanced against the state. It gives no meaning to any held item. (`entProd_nonneg`, `entProd_eq_zero_iff_current`)
22. **Change of units.** Loop products round a closed walk are all multiplied by the same factor under a change of each place's unit of amount, so their equality is unchanged. (`loop_unit_iff`)

**Waves, the inside, the cone (sharpens C-043, C-047, C-040, C-041).**

23. **The lattice rule on the records' worked grid.** On the triangular grid of the records' worked example, the unit-square rule on every square inside the grid holds exactly when the field is a down profile plus an across profile there. A region with a hole fails. C-043 had the whole grid and a quadrant. (`slice_rule_iff_split`, `slice_explicit`, `ring_counterexample`)
24. **The exact test for a split field is "no interaction term"**, not low rank; and on a triangular grid the test for the settled pattern of the collecting law is that every unit-square minor inside the region vanishes. (`split_iff_no_interaction`, `rank_le_two_not_split`, `slice_minors_iff_log_split`)
25. **Readings over several moments, in rank form.** Under a known linear law, the first moments, as many as the inside has parts, decide whenever any number does. With an unchanging inside and too few places, no number of moments suffices. (`first_dim_moments_iff`, `static_not_determined`)
26. **Recovering weights at known positions** is possible exactly when the table from places to inside points has full rank; a mirror-symmetric pair of inside points fails for every profile when the reading places lie in the mirror plane. (`weights_determined_iff_rank`, `mirror_pair_fails`)
27. **The stores' total can be read from the ledger**: from the starting total, the places' amounts, the supply and every loss. (`stores_total`)

## Why it matters for tests

- Items 1 to 3 say what a record just past the switch should look like: a state that starts from nothing and grows by a power set by the response, proportional to one leading pattern.
- Item 10 sharpens the caution on reading a steady record: a straight-line fit of a self-sustained state can never read above the switch.
- Item 17 gives a test for balance that needs only the rates: products round loops.
- Item 18 gives a quantity that any first-order law of this kind must not raise, balanced or not.
- Item 23 narrows where the wave split can be tested: on a region without holes cut from the cast's grid. (*Added 2026-11-12*: C-069 carries item 23 to the lattice of places and proves what it leaves over: the patterns a surface cannot see, with the two arms told apart, are exactly the span of the unit squares.)

## Proof status and limits

- Lean: five modules outside the core build, copied from the research session's files with only a provenance note added and their axiom printouts moved to `check/`; built here with lake. Build receipt and the SHA-256 of each source file: `records/runs/20261112-theorist-check-intake/RESULTS.md`.
- Items 6, 13, 15 and parts of 14 need a law of change or a stepped law that no record has. They are stated as "if this law is added". None is chosen.
- Not proved, as the hand-over's section 4 lists it: the exact many-place constants and rates near the switch (on paper and by numerics), and the size of lit states that are zero at some places; the multiple of one half for slowing in a third case (numerics only) and the "only when" half of when the ceiling is close (on paper); attraction from large disturbances in the memory family, and the step from item 13's signs to stability (a cited theorem); proved nowhere, on paper or in Lean: the steepest-descent form, equality of traffic along links with the transport distance, and the existence of continuous-time solutions (assumed where used); that the ratio condition of C-051 item 8 is necessary (on paper only, with a regularity assumption on the rate, and false without it); the lattice rule on the unbounded region, round the axis, or for the walk's law with boundaries; shared supply for unequal responses with self-returns, and a driven law with period two; that almost every choice of reading places works, and uniqueness of a continuous inside; the last topological step for the one loop round the axis; and the joining of C-046, C-042 and C-047 by one response function, which was not checked.
- The hand-over's two independent reviews found no compiling proof of a wrong statement and no vacuous hypothesis; their 17 findings were applied there. Those reviews were of the research session's files; this record's wording is this session's.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* one of the five modules, `CheckLoopSwitch`, is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`); the other four stay outside it. So "five modules outside the core build" above now holds for four; being in the root adopts nothing. Nothing proved here changes.

## Known law

Item 17 is Kolmogorov's criterion (1936, read in the original for C-046). Item 18 is the standard fall of relative entropy for a chain with a stationary pattern. Item 7 is the monotonicity of characteristic values under a positive semi-definite change (Weyl). Items 1 and 3 are the standard account of growth out of a switch point. Item 12 is the standard fold. No source was opened for this record; the research session's sweeps, read through summaries, are in its own folders.
