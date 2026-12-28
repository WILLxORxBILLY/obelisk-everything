# Review: tracker #24, frozen protocol for the first synthetic test of the declared law (owner quintus-prime)

```text
reviewer: starscream   date: 2026-10-24   branch: claude/flow-protocol-5dca77
commit reviewed: 008352d (PROTOCOL.md v1, brief.md, smoke.py, geo.py) on base e482549
  (main has since moved to 77c60c5, which adds only W-030 to theory/APPROVALS.jsonl; the package
  files are unchanged, so the §2.6 blob ids still hold)
verdict: PASS WITH CHANGES (F1-F3 must be fixed before the protocol is frozen and put to Will;
  F4-F10 should be)
```

## What I checked or reran

- I read W-030 on `claude/obelisk-main-takeover-33ceb4` (now also on main) and compared §0 against it word for word. The quotation is exact.
- I read the update equation and the numerics in `flow.py` before the criteria. That covers `gradient`, `velocity`, `_step_size`, the midpoint step, the landing projection, and the floor clamp. I also read `flow_world.py`, `reading.py`, `window.py` (`assess`, `_raw_change`, `_contradictory_pairing`), `normalize.py`, and the parts of `regions.py` and `polar.py` that the protocol uses: `components`, `essential`, `drawing_rule`, `all_drawings`, `window_split`, `WindowSplit.net`, `RuleVolume`, `sector_rule`.
- Blob ids in §2.6: all nine match `git ls-tree e482549`. The interpreter is `/usr/bin/python3` 3.9.6.
- I reran `geo.py`. Its output matches §9: 0 direction violations, and 34 overlapping-uncovered plus 2 covered pairs per drawing. The four C12 starts are overlapping and uncovered, and p is covered by o under all three drawings.
- Small checks, in seconds (scratchpad `review/`):
  - `r4.py`: `read_drawings_window` with L1 = 0 and positive L2 returns status `contradictory`, not `inoperative` (F1).
  - `r5.py`, `r5b.py`: the reading's `start_gap` from `all_drawings` against `flow.drawn_gap`, for lone cells, the seed-101 start, and a mixed two-group configuration. They agree to ≤ 1.4e-15 in every case, so R5's 1e-12 is executable. The seed-101 tent half-bracket is 2.6e-8, so ε is set by the 2e-6 floor there.
  - `budget.py`: one tent `velocity` call at the seed-101 and seed-104 starts takes 4.3 s, with speeds of about 0.5 and a first dt of about 0.019. A sector lone landing from the far C7 corner (h 0.15, d 2.5) takes 1286 steps and 13.8 s.
  - `still.py`: lone-cell landing times at four generic starts are 0.8 to 4.7 time units under all three drawings. Of the C2 grid's 100 starts, 43 have s > √2, which matches the protocol. `window_split` at 45 × 45, tent, three cells takes 13.7 s per window.
  - `cover.py`, a coverage estimate rather than a criterion outcome: each world cell was evolved *as if alone* (closed form, 2.6 s in total), and I counted windows whose start has a wedge group of two or more unlanded cells. This is an approximation; real attraction lengthens the interacting phase a little. Totals over seeds 101 to 104: tent 16, sector 21, sweep **8** interacting windows. Approximate still windows: tent 68, sector 37, sweep 76 (F3).
- I did not run any world, pair run, tucked run or landing grid of the protocol, so that no criterion's outcome becomes known before the freeze.

## Findings

**F1 (required): R4 fails by construction. Window 4 is declared inoperative but keeps a positive supplied L2, and the State Law core then reports "contradictory", not "inoperative".** §3.3 sets L1 = 0 in window 4 and supplies the default L2 list there; only window 6 is set to `None`. `window.assess` checks for a contradictory pairing before L1: `l1 == 0 and l2 > 0` gives status `contradictory` (`inoperative_with_known_positive_activation`), and `l3` stays `None`. For seed 101 the default `l2[4]` is 0.686, and every value of uniform(0.2, 1.0) is positive. My check:

```text
l1 0, l2 0.6  -> contradictory  (pairing inoperative_with_known_positive_activation)
l1 0, l2 None -> inoperative
l1 0, l2 0.0  -> inoperative
```

As written, R4 fails in every world, so the overall answer is "no" because of a protocol error, not because of the reader. Proposed change: set `l2[4] = None` as well (or 0.0, which the core accepts as inoperative; pick one and say why), and state in §3.3 that an inoperative window carries no positive L2. Optionally, add a separate R4b check: a window with L1 = 0 and positive L2 must read `contradictory`. That turns the core's rule into a planted truth instead of a trap. Recheck the adversarial table row "reader that ignores L1 and L2" after the change.

**F2 (required): C5 is labelled an open prediction for the sector and the sweep, but it follows from the closed forms, and part of it is already known.** The standing check says that if the effect follows from the equations alone, the expected result must be written down first and the estimand reworded.
- #21's own record already says it (RESULTS §4): finite-time landing and the √d pull "are analytic consequences of the equations (the √d pull proved in #20 W2 …): the runs show the software reproduces them, not independent evidence".
- The sweep's one-cell gap is the tent's multiplied by a factor smooth in h (3 − 3t + t²), so its √d pull follows from W2 at once.
- Near the surface the sector always has s = hypot(r, t) ≈ √2·t ≤ √2. Its gap there is the closed form s³Ω(R)/3, so its pull is a local expansion of a closed form too. In flow.py's lone-cell branch, the departure 1e-5 sits well inside the closed-form region.
- Part of the outcome is already known: at h = 0.5 the ratio for 1e-4 → 1e-5 is printed in RESULTS §4 for all three drawings (3.163 against √10 = 3.1623), and the tent asymptote at d = 1e-3 is printed too (0.02978 against 0.02981).

Proposed change: relabel C5 as F for all three drawings. Write the expected values now (ratio √10 = 3.16228 to the stated 0.5 %; the tent pull equals (2/3)√(d/t) to 1 %). Write the sector's expansion, or, if it is not derived, say "F (closed form; expansion not written)". Remove C5 from the list of law-side tests in "Why C1 can fail". Say that the h = 0.5 entries repeat #21.

**F3 (required): the interacting-window coverage rule will probably make the sweep stratum INCOMPLETE, and with it the overall answer.** C1 requires at least 8 interacting windows per drawing, or that stratum is INCOMPLETE, and §5.6 then makes the whole answer "not established". Seeds 101 to 104 start as one three-cell group, but the wedges narrow fast: R = r/(1 − h) drops below about 2 (half-width 60°, the spacing limit for three cells) within one or two windows. My lone-cell approximation gives tent 16, sector 21, **sweep 8** interacting windows over the four seeds. The sweep sits exactly at the threshold, and the true count could fall either side. So the protocol, as frozen, has a coin-flip chance of returning "not established" for a reason unrelated to the law. Proposed change, made before the freeze: either add seeds (for example 105 to 108, checked as single wedge groups at t = 0 in the same positions-only way as §3.1) for every driving drawing, or make the coverage unit the step-level C1 check, where interacting *steps* number in the hundreds. Whichever is chosen, write the expected coverage per drawing, with this approximation as the basis, so that the coverage rule's own risk is visible. Budget: the extra sweep and sector worlds are cheap, since the interacting phase is short; the tent worlds dominate (see F10).

**F4 (should fix): R6 is a property of the law and the drawings, not of the reading, and it is not forced when a covered cell is present.**
- R6 asks whether the non-driving drawings' gaps fall along lone paths. That is a geometric consequence of the one-cell monotonicity, the same content as C2 and C3, not semantic fidelity of the pipeline. §6 counts it under "Semantic fidelity (R1–R6)".
- The strata in §3.4 are computed over "moving cells". A cell covered under the driving drawing has velocity zero, so it does not count as moving. Its coverer can then be counted "lone", and the window "lone-only". But coverage depends on the drawing. Under a non-driving drawing the static cell may not be covered, and that drawing's gap includes the union of the moving region with the static cell's region. Its change is then not the change of a lone closed form, and §5.5's own remark (a lowered tent can stick out below the old tent) shows it can rise.
- "Lone cells stay lone" is correct for the lone-only stratum as defined: every moving cell starts lone, each lone cell's R decreases (dr < 0, dh < 0), and landed cells have wedge 0.

Proposed change: relabel R6 as a law-side criterion (F for tent, sweep and sector s ≤ √2; O for sector s > √2). Compute the §3.4 strata over all unlanded cells, frozen covered cells included, so that a window with a covered cell is "interacting". Note in the R6 reasoning that the sector at s ≤ √2 rests on a one-variable inequality that was evaluated numerically, not proved (research-packet review F6, minimum 9.13 against 3).

**F5 (should fix): C12(b)'s 0.1° has no stated basis, and it is the only criterion that requires the attraction to exist.**
- §5.4 says C12(b) is the one criterion that rejects a flow with no interaction, so a false fail there flips the overall answer to "no".
- The only prior two-cell descents are at (2, 0.6) from 60°, with drifts of 4.3 to 6.4°. The pull at 120° was about 9 times weaker than at 60° (tent −0.0733 against −0.0084), and two of the four C12 starts are at 90°, with wedges that close as the cells descend. No expected drift is written for any C12 start, so 0.1° may be above the true drift at 90°.
- C12(c)'s 0.5 × initial can fail only for a gross attraction bug. That is acceptable as a weak bound, but it should be labelled as such.

Proposed change: set (b) relative to the numerical noise, not to a magnitude, for example "final ≤ initial − 1e-3°". That is 30 000 times the sector's measured 3e-8° plateau noise (#21 F1), and it still rejects zero drift. Report the drift itself as a §5.5 quantity. If a magnitude is wanted, write the expected drift range per start beforehand and the basis for it.

**F6 (should fix): C10's "bit-identical at every step at which member(p, o_t) holds" can fail on a correct implementation at the uncovering step.** A step moves p using the midpoint velocity. If o's half step uncovers p, or if one of the ±1e-6 finite-difference shifts crosses the boundary, p gets a nonzero velocity on a step whose *start* has `member(p, o_t)` true. Proposed change: require p unchanged across every step whose start *and* midpoint configurations both have p covered, with p at least the fd step inside o's region. Separately, report the first step at which p moves and require it to fall within one step of the uncovering time.

**F7 (should fix): C11's 36 "ordered pairs" are 18 geometric cases, each counted twice.** A pair (A at 0°, B at α) is the mirror image, after a rotation by −α, of (B at 0°, A at α). The gap is invariant under rotations and reflections about the axis, so the two are the same case. The real coverage is 17 overlapping-uncovered and 1 covered case per drawing, not 34 and 2. The duplicate tests numerical symmetry, not attraction. Two more points on C11: the −1e-6 tolerance is not tied to a noise estimate (central difference step 1e-4 on quadrature volumes; the sector's gradient noise was about 1e-3 relative in the #21 review), and the sign convention for "toward the other cell" (velocity = −gradient, shorter arc) should be written. Proposed change: use unordered pairs and add angles (for example 10°, 30°, 70°) to reach the intended count, or state 18. Justify the tolerance (for example by rerunning each gradient at fd step 5e-5 and taking the difference as the noise floor). Write the sign convention.

**F8 (should fix): the reading criteria are narrower than §1 and §6 say, and R1 depends on C1.**
- R1's resolved windows are those with |Δgap| > ε. Given C1 (no rise > ε), R1 is equivalent to "the normalization is odd and increasing and raw change = start − end". So an R1 failure in a resolved window *is* a C1 failure, yet §1 says a failed reading-side criterion means the pipeline misreads.
- R2 is the algebraic mirror of R1 (raw change antisymmetric, both maps odd). It rejects constant readers, as the table says, but it is not independent evidence.
- R3 holds by identity: equal inputs give equal outputs.

Proposed change:
- Add an attribution rule: a window failing both C1 and R1 is a law-side or numerical failure, not a reading failure.
- Reword "recovers the planted sign … from records produced by a dynamics" to say what R1–R5 test: the sign convention, status routing for L1 and L2, the declared normalizations and the plumbing, on dynamics-produced gaps.
- Reword "licenses using the law … as a declared driver" in §1. W-030 already permits that use; the test can only show that the implementation is faithful at these settings.
- In "What a yes means", "fresh starts not used in development" should exclude C8 (the #21 table) and C9's (0.8, 0.8).

**F9 (should fix): the freezing rules leave two outcomes undefined, and one string carried into the outputs is now stale.**
- C6 says a drawing failing step adequacy has C7 "reported numerically inadequate, not failed", but §5.6 knows only PASS, FAIL and INCOMPLETE. State which one it is; INCOMPLETE is my suggestion. Also state whether C3 and C5, which use the same runs, follow C7.
- C7(a), "sector ≥ tent ≥ sweep − 1e-3", should be written as two inequalities, each with its own 1e-3. Report how many of the 54 starts land on the rim under all three drawings, since those pass (a) and (b) trivially.
- `flow.LAW_STATUS`, which the driver may not change and which `read_flow_world` writes into every result, says "not ruled by Will". After W-030 that is stale (principle 3). Add a sentence to §2.6 saying the string predates W-030 and that RESULTS must quote W-030's scope as the current status.

**F10 (note): executability and budget.**
- Budget: credible and probably conservative. A three-cell tent gradient costs 4.3 s (8.7 s per midpoint step) at dt ≈ 0.02. The three-cell interaction lasts one to six windows by my approximation, after which the gradients are closed forms. So a tent world probably needs less than the 15 to 45 minutes estimated. The cap (14 core-hours, 6 hours wall) is therefore not tight. The machine is shared with arkenOS, so per-job wall timeouts can still bind under load. That gives INCOMPLETE, which is acceptable because it does not select which results pass.
- Two jobs are not itemized: the step-level C1 checks on the C12 and C10 runs (one gap per recorded step, with brackets, about 1000 steps per pair run), and the brackets for step-level ε. `drawn_gap` gives no bracket, so step-level ε needs `drawing_rule` (about 3 times the cost of `drawn_gap` for tent and sweep). Add both rows to §7.2 and name `drawing_rule` in §4.1.
- `generate_flow_world` discards each interval's `run` status. If a run hit `max_steps = 20000` inside an interval, the configuration would be recorded at t0 + interval while actually being earlier. That is unlikely here (a lone landing is 600 to 1300 steps), but the driver should check that every trajectory's last time per interval equals t0 + interval, or that every cell is landed.
- Adversarial gap: a wiring fault in which a world runs under a different drawing from the one it reports would not be caught by any world-level criterion (C8 tests `one_cell_landing`, not the world). A cheap guard: for one moving window per world, rerun `flow.run` from configuration w with `world.setting` and require bit-identical end positions.
- C2's open part (sector, s > √2) already has 0 violations in 112 (#21) + 171 (smoke) + 6772 (research-packet review) earlier checks. Say so, so that a pass is not presented as a new success.
- C4 is degenerate as built: every lone run starts at azimuth 0 and the lone gradient is radial by construction, so y stays exactly 0. It is fine as plumbing; say so.
- C7(d)'s "landed on the surface" holds by construction (landing projects onto the surface).
- §5.4's row for the no-interaction flow also fails C10 and C11's covered case (a covered cell would get its own lone pull), so C12(b) is not the only criterion that catches it.

Everything else I checked holds as written. The parameter and output names the protocol relies on exist with the stated meaning. `read_drawings_window` returns `start_gap`, `end_gap`, `bracket` and, per normalization, `status`, `raw_change`, `l3`, `v`, `numeric_zero`, and `read_flow_world` adds `planted_sign`. `raw_change` = start − end. `RuleVolume.lower`/`upper` give ε = half-bracket sums. `components(places, margin)`, `window_split(...).net` (end − start), `member`, `pull_size`, `tent_pull_asymptote`, and `generate_flow_world(l2=, inoperative_windows=)` all exist. C9's "same path" claim is correct: for a lone cell the slowing law only rescales time along the same direction field, and the step rule caps distance, not time. The ε rule is reasonable: it adapts to the brackets, uses a floor tied to a measured agreement level, and counts every rise above 0. §6 keeps simulation success, semantic fidelity and empirical validation apart. Subject to F8's wording, nothing claims anything about H1, the drawing, activation or real systems beyond W-030.

## Not checked

- No protocol job was run (worlds, C2/C6/C7/C8 grids, C9 to C12): deliberately, so that no outcome is known before the freeze. The coverage numbers in F3 come from a lone-cell approximation, not the interacting flow.
- I did not check the per-job wall estimates for the C12 tent pairs or the C10 tucked runs directly; I relied on #21's 423 s at 8 probes × 2.2.
- I did not check the sector one-variable inequality, or the W1/F9 monotonicity proofs that R6 and C2/C3's F labels rest on; I took them from the research-packet review.
- I did not check `.claude/agents/quintus-prime.md`, the driver (not yet written), or `records/runs/README.md` conformance beyond the file list.
- The independence of seeds 101 to 104 from development: I took "every seed below 101 is a development seed" on the record's word.
- No Lean is involved; nothing to build.
