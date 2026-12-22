# Review: tracker #21, tent default, sweep and reach, flow module, viewer (owner ratchet)

```text
reviewer: starscream   date: 2026-10-23   branch: claude/flow-tent-default-4ec11e
commits reviewed: 3632de6, 45c5d56, 9ffaded on main 1a773e1 (main has since moved to d4fc0a6; the
  deletions `git diff main` shows are main's newer records, not this branch's)
verdict: PASS WITH CHANGES (F1 and F2 must be fixed before merge; F3-F6 should be)
```

## What I reran

- `python3 records/runs/20261023-flow-tent-default/run_tests.py`: `Ran 37 tests in 13.775s OK (skipped=2)`.
- `report.py A B E H I`: identical to `report-output-ABDEHI.txt` line for line (apart from timings).
- `PYTHON=python3 node --test tests/flow.test.mjs`: 5 pass, 0 fail.
- The long rerun the owner started (`tests-long-rerun-output.txt`) finished during the review: `Ran 1 test in 633.018s OK`.
- I checked the derivations by hand. Tent section = union over λ ≤ min(1, z/h, (1−z)/t) of disc(λp, a−λt). Sweep is the same with μ ≤ min(1, (1−z)/t). Union of discs with affine centre and radius = hull of the end discs. The window half-width is arccos(μt/μr) = arccos(1/R) at every height, and it equals the sector fan's tangent azimuth. Heredity holds for all three drawings. Additivity over wedge groups holds. The finite difference over the union of i's group in both shifted configurations is correct, because the cells other than i form the same groups in both configurations, so the groups not touching i cancel. The closed-form θ primitives (tangent line, small arc) are correct.
- I wrote an independent volume code (scratchpad `indep.py`). It takes the radial function of the union of discs as the maximum over μ (dense grid plus golden refinement), integrates θ by the midpoint rule over the windows and z by Simpson with height breakpoints. I ran it on six configurations the tests do not cover: three overlapping cells; a cell at h = 0 with a neighbour; two near-surface cells (departure 0.001); two near-apex-level cells (h 0.95, 0.98); two cells on one azimuth at different heights; four mixed cells. At refined settings, package (z_sub 24, order 12, probes 32) and independent code (64 panels, 5760 θ) agree to ≤ 1e-6 in every case. So the geometry is right; the defaults are not (F3).
- Asymmetric two-cell pairs (2 × 3 starts × 3 angles, probes 32): the azimuthal pull was toward the neighbour or zero (covered cell) in every case under all three drawings, never away. The sector N-cell gradient is stable under changes of fd step and quadrature to about 1e-3.

## Findings

**F1 (error): activation enters the law by default, against PLAN §4 and the standing fact.** PLAN §4 (branch claude/research-packet-905ad9) says activation enters the flow "only if Will accepts it as a declared assumption put to him (for example as a speed factor), never as a default, since how activation would enter a law of motion is unspecified". CLAUDE.md: activation's relation to shape is unspecified, so assume neither effect nor independence. As built, `FlowCell.from_cell` takes `cell.activation` as the speed factor whenever one is present, and no setting turns this off. `generate_flow_world` seeds activations uniform(0.5, 1.0) by default, so in report K the interacting pair c1–c3 moves on paths shaped by unequal activations. #20's packet itself notes that unequal activations change paths. I found no approval in `theory/APPROVALS.jsonl`. RESULTS §1 states "activation a speed factor only" as a design fact.
Change: make activation's entry an explicit, off-by-default parameter of `FlowSetting`, for example `activation="ignored" | "speed_factor"`, with the speed-factor option labelled "an assumption not accepted by Will (PLAN §4)". Make the flow world's default ignore activation and still carry activation on the records. Do the same in `flow.js`. Say this in RESULTS §1 and §6.

**F2 (error): `essential` drops both of two near-identical cells, so a real region reads as gap 0.** Each cell is "covered" by the other within the membership tolerance, and only exact equality is guarded. Two cells (1.2, 0, 0.5) and (1.2 + ε, 0, 0.5):

```text
eps 1e-13: tent 0 cells kept, gap 0.0 (true 0.173454); sector 0.0 (0.15917); sweep 0.0 (0.303544)
eps 1e-11: tent 0.0; sector 0.15917 (correct); sweep 0.0
eps 1e-9 : all correct
```

The bug reaches `drawing_rule`, `drawn_gap`, `all_drawings`, `reach` and so `read_drawings_window`. A deliberately bad input (a duplicated record with rounding noise) passes silently with a wrong State Law reading.
Change: when coverage is mutual, keep exactly one cell (for example drop i only if covered by some j that is not itself covered by i, or keep the lower index). Add a regression test with ε = 1e-12.

**F3 (should fix): the θ probe misses crossings at the default `PROBES = 8`, and the error estimate cannot see it.** On default settings, against the converged value (package with probes 32, which matches my independent code):

```text
near apex level, sweep : default 0.4706893  (estimate 1.4e-6)  converged 0.4707464-0.4707470   error 5.7e-5
same azimuth, tent     : default 0.2997714  (estimate 5.1e-6)  converged 0.2997955            error 2.4e-5
four mixed, tent       : default 0.5909624  (estimate 7.0e-6)  converged 0.5909903            error 2.8e-5
```

Raising z_sub or z_order does not move the near-apex value; raising probes alone does. The half-pieces estimate varies only z, so it reports the bracket as up to 40 times too tight, and that bracket is what `read_drawings_window` reports. In the flow, differences at step 1e-4 amplify the miss into gradient errors up to 1.3e-2 absolute, 7–10% of a component. Examples: three overlapping, tent, cell 1 h-component 0.18234 against 0.16936; near apex, sweep, x-component 0.13581 against 0.12369. No sign flipped in anything I tried. The equal-height two-cell cases that carry RESULTS §4's sign conclusions are unaffected (largest change 7e-6 over the 36-case grid). RESULTS §6 mentions only the z-kink error of about 2e-5.
Change: raise the default probes (32 converged here) or add a probe-doubling term to the error estimate. State in the docstring and RESULTS §6 that the θ miss is real at the default, and give its size. Add a three-cell, unequal-height test against an independent value.

**F4 (should fix): the record cites an output that is not in the commit.** RESULTS §3 and §5 F1 point to `tests-long-rerun-output.txt`. At commit 9ffaded that file was untracked, and its rerun was still running (started 20:39, commit 20:40). The F1 fix was reported before it was shown to pass. It passes now: `Ran 1 test in 633.018s OK`.
Change: commit the file and quote its summary line in §3.

**F5 (should fix): two wordings read as more settled than they are.**
1. `flow.py` docstring: "Will has not ruled on it (PLAN §2 item 2): it may drive synthetic worlds and tests as a declared law". In PLAN §2 item 2 that sentence is what a "yes" would mean, so here it reads as a grant. Reword it, for example "it is used here to drive synthetic worlds and tests under the #21 brief; whether it may, is PLAN §2 item 2, open".
2. The speed law defaults to `"gradient"` in `FlowSetting`, `flow.js` and `flow.html` ("gradient (lands in finite time)", pre-selected), with no "default, not selected" label. PLAN §2 item 3 is open. Label the speed-law default the way the tent is labelled.

**F6 (should fix; for the lead to integrate, shared semantics): `worlds/reading.py` now holds two candidate lists.** `read_drawings_window` reports tent, sector and sweep as candidates (`DRAWING_STATUS`), while `CANDIDATES`/`RULES` in the same module stay ("shadow", "sector") / ("hull", "shadow", "sector"). The new ImportError fallback copies `drawing.RULE_STATUS` strings by hand, which can drift. `package/viewer/README.md` still says "shadow and sector are the two candidates computed here" a line after adding the sweep.
Change: one source for the candidate list and statuses (regions or drawing), the fallback importing it rather than copying it, and the README sentence updated. The lead decides whether the sweep is listed as TC-020's "Minkowski" candidate.

**F7 (note): edge inputs.** A cell exactly at apex level, which is a valid expression position (`Place(0.5, 0, 1.0)`), raises `ZeroDivisionError` in tent and sweep sections and in the flow, while the sector returns 0.0271. A start above `H_MAX` = 0.999 is clipped silently on the first step (0.9995 → 0.999).
Change: raise a clear ValueError, or handle t = 0. Declare the clip.

**F8 (note): scope and small numbers in RESULTS §4.**
1. "Neighbours attract around the axis" rests on equal-height, equal-distance pairs. My asymmetric check supports it more widely, but the record should say what was tested.
2. Finite-time landing (the √d pull, proved in #20 W2), no landing under gradient × departure (d′ ∝ −d^{3/2}), and "activation 0.5 doubles the landing time exactly" (dt scales with 1/speed) follow from the equations. The runs reproduce analytic consequences. Present them that way, not as independent evidence that survived.
3. "Every finite landing is 0.002–0.014 higher": sector (0.6, 0.7) is 0.573 against 0.572 (+0.001).
4. The reach-grid two-cell tent value (0.96728 against sections 0.97433, 0.7%) is in the output but not in RESULTS.
5. The flow world (report K) has one interacting pair (c1, c3); c2's wedge is apart. Change §6's "three or more cells beyond the one flow world" to "no three-cell interaction outside the long test".

**F9 (note): there is no `brief.md` in the run folder** (records/runs/README.md assigns it to the lead).

## Labelling

The tent is labelled "default selection for testing; not a ruling" in `regions.py`, `flow.py`, `reading.py`, `flow_world.py`, `report.py`, `flow.js`, `flow-view.js`, `flow.html`, `index.html`, `app.js` and the README. Every number is reported under tent, sector and sweep. `LAW_STATUS` is on every result object, the viewer banner and the report header. Nothing claims adoption. The exceptions are F1, F5 and F6.

## Not checked

- The viewer in a browser, `npm run build`, and the Cells-tab sweep envelope (`app.js` beyond reading the diff).
- `flow.js` beyond the parity test.
- Report sections C, D, F, G, J, K (I compared the committed outputs with the sources but did not rerun them).
- The sector N-cell volume (`polar.sector_rule`, pre-existing) beyond additivity and gradient stability.
- `reach`/`window_split` against an independent code.
- The full `run_tests.py all` comparison against main.
- `test_overlapping_world` (long).
- No Lean is involved.
