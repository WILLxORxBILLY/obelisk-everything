# VERIFY: p17-record-reconciliation ("Against the existing record")

Agent-written by the independent checker, 2026-11-11. I did not write the package and I am not its
owner. Nothing here is the owner's words except where quoted. The repository was only read (no
writes, no git changes, no `lake`). Everything I wrote is in this `verify/` folder.

## What I did

1. Read `BRIEF.md` in full, `RESULT.md` in full, `extract.py`, `checks.py` and their outputs.
2. **Re-ran both package scripts** with their outputs redirected into `verify/rerun/`
   (`cd verify/rerun; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python -I ../../checks.py`, same for `extract.py`).
   `checks_out.txt` is byte-identical to the package's. `approvals_tail20.txt` is identical.
   `decisions_1109_1111.txt` and `unrecorded_words.txt` now DIFFER: the ledger has grown from 240 to
   269 lines since the package ran (29 new, uncommitted rows, lines 241 to 269; the committed file at
   HEAD has 238 lines). Lines 1 to 240 are unchanged, so every ledger line number the package cites
   still points at the same row.
3. Wrote **my own script** `verify/indep.py` (output `verify/indep_out.txt`; command
   `cd verify; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python -I indep.py`),
   using different methods: exact rational arithmetic for the cast geometry and R13; 3-D ray tracing
   with the cone's 3-D normal for mirror return; symbolic dependence of the lattice rule on surface
   data; random 3-D Lorentz vectors for S5; Monte Carlo for the feeding region; frustum formulas for
   R7; explicit time-stepping of the master equation for S8, plus a cycle test; power iteration and
   a fixed-point solve for the loop threshold; a normalised phrase search for the owner's words.
4. Opened every cited line of `theory/CURRENT-POSITION.md` (27 lines), every cited ledger row
   (15 rows), every cited approval (W-020, 027, 050, 054, 055, 077, 082, 083, 087, 089 to 094), and
   the statements and docstrings of every cited Lean declaration (75 names across 13 modules, plus
   `Interior.pair`, `Interior.fromA`, `WeekFacts.lpair`, `TwoPartState.sepSq`), the build root, git
   tracking, `REGISTER.md` R-13, TC-036, and `threadC.md` lines 95 to 116.

## Results by claim

Outcome key: confirmed / confirmed with correction / not confirmed / could not check. "Mapping" means
the package's quotes, rulings, Lean citations and "would touch" pointers; "verdict" means its
HOLDS/FAILS verdict on the claim.

### Cross-cutting claims

- **X1. Quotes from the approved text.** All 27 cited CP lines say what is quoted (lines 15, 27, 33,
  35, 49, 51, 57, 61, 65, 67, 71, 81, 102, 108, 110, 112, 120, 193, 195, 197, 199, 229, 239, 241, 259,
  263, 275). **Confirmed.**
- **X2. Ledger and approvals quotes.** Rows 141, 153, 157, 183, 187, 188, 189, 190, 195, 196, 201,
  202, 203, 208, 240 contain exactly the quoted words (row 141's expletive is elided and the package
  says so). The approvals quoted (W-082, W-089, W-091, W-092 and its scope, W-094, etc.) match.
  W1 and W3 are quoted inside W-092 (row 138) and W-093 (row 139). **Confirmed.**
- **X3. Lean citations.** All 75 cited declarations exist under the cited module names (the one
  pattern `doorShut_*` matches `doorShut_innards_const`, `doorShut_field_const`, `doorShut_state`).
  The paraphrases match the statements read, with one imprecision: `FieldReadings.exists_hidden`
  needs more inside points than places (`m < card ι`); the package's "a finite set of places always
  has a blind spot for signed weights" should read "...has a blind spot whenever the inside has more
  weighted points than there are places". Other checks: `law_iff` is "Law p iff p in cylinder and on
  or outside"; `law_bound` is arm length <= height; `falloffGen` uses `1/(1+s^2)` with `sepSq` the
  Euclidean straight-line distance (so "through space" is right); `Accretes` docstring is quoted
  correctly; the removed pairing is `Interior.pair (fromA q) (fromA p) = <x_q, x_p> + (1-h_q)(1-h_p)`
  as stated; `WedgeLorentz` header and its TC-036 note (only `lform_eq_neg_lpair` rests on the angle
  test) are as stated; `ConeField` note lists `expressionspace_cannot_tell` among the 27 resting on
  the angle test. **Confirmed with correction** (the `exists_hidden` condition).
- **X4. Module status.** In build root: `Interior` only. Tracked but not in root: ConeField,
  InsideToOutside, InteriorDynamics, PersuasionCoupling, FactSaturation, PixelNodes, TwoPartState,
  RightAngleLaw, WedgeLorentz. Untracked: DriftDiffusion, PlaceLattice, LatticeDynamics,
  FieldReadings (and DriftDiffusionConvergence). **Confirmed.**
- **X5. "Most of the owner's words are not yet in the record."** True when the package ran (ledger
  240 lines). **Now out of date.** My normalised search (V0 in `indep_out.txt`) finds, in rows added
  after the package ran (all uncommitted): W12 at line 257, W13 at line 256, W19 at line 264, W20 at
  line 266, W21 at line 267. Still not found anywhere in ledger, approvals or CP: W6, W7, W8, W9, W11,
  W15, W16, W17, W18. **Confirmed with correction**: "As of 2026-11-11 later in the day, W12, W13,
  W19, W20, W21 are recorded as statements (not rulings) in uncommitted ledger rows 256 to 267; W6,
  W7, W8, W9, W11, W15, W16, W17, W18 are in no ledger row, approval or CP line. So the claims still
  resting on unrecorded words are S1 (W6), S2 and R2 (W17), R3 (W18), R10 (W11), R14 (W7), R9 (W9);
  S1's W19, S2's W20 and R6's W21 are now ledger statements." The per-claim "W20 (brief; not in the
  ledger)", "W21 (brief; not in the ledger)" and "W13 (brief; not in the ledger)" lines need the same
  update.

### The spine

- **S1** (two fields meet only at the surface). Mapping checked: CP 65, 27, 102; ledger 157 ("the
  edges never really meet"), 188, 189; `kernelGen` is defined at every point `p` and `falloffGen`
  uses straight-line distance, so existing encodings do let the inside act on an outside place
  directly; `InsideToOutside` §5 has the quoted caveat about "edges". Verdict HOLDS UNDER STATED
  CONDITIONS is an honest inference. **Confirmed** (W19 now in ledger, see X5).
- **S2** (conservation at the surface). Quotes of CP 193, 195, 259, 15 and ledger 183, 203, 240,
  W-094 correct; `one_direction_allows_motion` docstring says exactly the one-direction point;
  `total_flowStep` is "the total is kept, for any rates". Collisions (density line, L3 hold, no pick)
  correctly flagged. **Confirmed** (W20 now in ledger).
- **S3** (cast geometry). Re-derived: down arm lands at (r, 1-r), needs 0 <= 1-r <= h, i.e. r <= 1
  outside the cone; across arm lands at (1-h, h), needs h <= 1; both lengths r+h-1; a surface point
  at height t is lit by places with r >= 1-t, h >= t. Exact rational check on 2 420 places: 0
  violations (V1). Mirror return re-derived and checked by **3-D ray tracing** (V2): the reflected
  down-light leaves horizontally outward, the reflected across-light leaves straight up; a place's own
  two reflected rays miss it by exactly d (0.25, 0.50, 0.15 for d = 0.25, 0.50, 0.15); the only
  surface points whose reflected light reaches the place are its two cast points. So (g) holds.
  One fairness note on the verdict "FAILS AS STATED": the brief's sentence "A place gets back from
  exactly the strip it lights" is not itself a mirror claim; it fails only when read together with
  the mirror sentence, as the package says in its own (g). Under a d'Alembert reading (see S4 below)
  the strip is exactly a place's domain of dependence, which gives one precise reading under which
  the brief's sentence holds. **Confirmed** (repair correct; verdict wording acceptable with that
  note).
- **S4** (cast rule = wave equation solution). The lattice identity holds (residual 0 for
  phi = f(i)+g(j)); the two metrics give opposite causal characters (surface tangent -1 under dr dh,
  0 under dr^2 - dh^2; arms 0 versus -1 and +1), and dr dh is dr^2 - dh^2 turned 45 degrees: all
  confirmed. **Error found** in the package's restatement: "The value at a place depends on data at
  its two cast points only." My symbolic run of the lattice rule from surface data (V3; data on the
  surface diagonal and the next one out, as the rule needs) shows the place (8,6) with M = 10 depends
  on 7 data points with weights alternating -1, +1 across the whole strip between its cast points,
  not on the two cast points alone; and for phi = f + g the formula
  phi(P) = phi(down) + phi(across) - phi(M-j, M-i) needs a third point that lies inside the cone, not
  on the surface. This is d'Alembert's formula: endpoint values plus the transverse data summed over
  the interval. **Confirmed with correction**: "On the surface the rule needs values and a transverse
  rate (Cauchy data, the surface not being light-like in this reading); the value at a place is fixed
  by the surface data on the whole strip between its two cast points (half the sum of the values at
  the two ends plus the transverse data summed along the strip), not by the two cast points alone."
  The correction strengthens the brief's S3 picture (the place's strip is its domain of dependence).
- **S5** (energy reading). m^2 = 2 D1 D2 (1 - cos phi) re-derived and checked on 10 000 random 3-D
  pairs (max error 1.7e-15, V4); the sum lies in the drawn cone iff D1 + D2 <= 1 (re-derived).
  The collision with ledger 202 (measures from A kept without meaning) is a fair inference, labelled
  as such; W-091's removed pairing is indeed the Euclidean one, not S5's Lorentzian form. The
  "energy-momentum is a gradient of the action" reconciliation is labelled [MEMORY], correctly.
  **Confirmed.**
- **S6** (medium). Mapping checked (CP 275, 61; ledger 141, 190, 196, 240; `DriftDiffusion` readings
  are balanced, so a directed absorbing walk is indeed not among them). Labelling flaw: the verdict
  table labels S6 "COMPUTED (other package)", but no S6 number was computed by this package (it says
  so in the text). By rule 5 and 6 that label should be [INFERENCE] with "numbers not reproduced".
  **Confirmed with correction** (label only).
- **S7** (loop threshold). lambda_max = 14.6739 on 78 places reproduced by power iteration on exact
  overlap entries (V9); the threshold k rho lambda = 1 confirmed by a different method (the fixed
  point (I - k rho M)^-1 is positive at 0.5, 0.8, 0.99 and fails at 1.01). Beyond the package: the
  brief's "276 cells" is the N = 23 grid (23*24/2 = 276), and the unweighted second/first ratio there
  is **0.251, matching the brief's first number**; an r-weighted symmetrisation gives 0.218, not the
  brief's 0.595, so the second weighting remains unidentified. Mapping to `WeakLoop`/`lock_in` is
  inference, labelled so. **Confirmed.**
- **S8** (held far from equilibrium). Re-derived detailed balance for rates exp(beta(Phi_j-Phi_i)/2)
  and reproduced by time-stepping (shares 0.0445 to 0.2558, current 8e-16; open chain currents -1.0
  on every link, absorbed 1.0000) (V8). `drift_settled_log_gradient` and `collect_run_tendsto` say
  what is claimed. **Correction**: the repair's (iii) "away from equilibrium needs a steady supply and
  a sink" and hypothesis 4's "whatever the static field" are too strong. They hold for the record's
  readings (a) and (b), whose rates are balanced by construction, and for any dynamics on a chain.
  A closed lattice with a cycle and a directed (non-balanced) bias settles with a steady current and
  no supply or sink: my 4-cycle with rates 2 one way and 1 the other has stationary state uniform and
  current 0.25 on every link (V8). The two-cast walk of S6(b) is directed, so this case is not
  idle. **Confirmed with correction**: "(ii) A static field acting through balanced rates (a scalar
  potential) gives an equilibrium that is not uniform. (iii) Away from equilibrium needs either a
  supply with a sink (S2's absorption can be the sink) or a drive that is not balanced around closed
  loops (for example a directed rule like the two-cast walk on a lattice with cycles)." The
  collisions (apathy reading, second agent definition, R-13 noted in `REGISTER.md` line 42) are
  correct.

### What follows

- **R1** (ceiling). Spectral bound re-derived; numbers reproduced (V9 and rerun). **Confirmed.**
- **R2** (soft and hard surface). `Accretes` and its ratchet theorem quoted correctly; calling R2 an
  `Accretes` update is inference (rho as a function of the weights), labelled so. **Confirmed.**
- **R3** (narrow end). Feeding-region area t(1-t) and r-weighted (1-(1-t)^2)(1-t)/2 confirmed by
  Monte Carlo with 2 million samples (V5); maximum of the weighted one at t = 1 - 1/sqrt3 = 0.4226
  re-derived (derivative (2 - 6t + 3t^2)/2). Holds for the region where both arms land (r <= 1), as
  the package states. **Confirmed.**
- **R4** (loop closes). Quotes (CP 35, 102, 259, 15; ledger 189, 203) and Lean (`FollowsCoupled`,
  `A_untouched`, `cone_untouched`) checked. **Confirmed.**
- **R5** (work vs stirring). `TwoPart`, `excited_without_updating`, `sum_hides_excitation` are as
  described; verdict NOT SETTLED is honest. **Confirmed.**
- **R6** (combustion). CP 197 and 199 quoted correctly; `stored_charge`, `recovery`, `lock_in` as
  described; uses "barrier". W21 now in the ledger (X5). **Confirmed.**
- **R7** (where a burn can run). 2 sqrt2/(1-h) re-derived and checked with frustum formulas (V7).
  "Dies as it climbs" correctly marked as needing an added law. **Confirmed.**
- **R8** (preheating). `dormancy_needs_memory`, `stored_charge` as described. **Confirmed.**
- **R9** (far out must emit harder). Conditional statement correct; CP 110 quoted correctly.
  **Confirmed.**
- **R10** (charge and discharge). CP 263, 199 and the D1/D4 witnesses as described. **Confirmed.**
- **R11** (apex and rim). Papers not opened by the package (said so); verdict NOT SETTLED honest.
  `exists_hidden` needs its condition (X3). I did not open the papers either. **Confirmed with
  correction** (the `exists_hidden` condition).
- **R12** (order-only test). CP 33, 239, 241 quoted correctly; `precedes_iff_reach` exists.
  **Correction**: condition (5), "its '45° test' would give the 45° sides an empirical meaning",
  misattributes. In `threadC.md` the order-only procedure (P1, lines 98 to 102) fixes c = 1 (45°) in
  advance; "THE 45° TEST" belongs to procedure P2 (line 109, membership coordinates in a frozen
  encoder). Corrected: "P1 fixes the 45° sides in advance (c = 1), which presumes a meaning for them
  that line 102 keeps open; the 45° test that could give them an empirical meaning is P2's, not P1's."
  **Confirmed with correction.**
- **R13** (bridge). Exact rational check, 0 violations (V10); `place_sep_sq` and
  `sep_sq_eq_departure` state exactly this. **Confirmed.**
- **R14** (sharing on the same strip). Re-derived: two half-planes meet only on the axis; the only
  surface point there is A (V11); line 51 tension and `PersuasionCoupling`'s arbitrary reach checked.
  **Confirmed.**

## Rules 6, 7, 8

- **Rule 6.** The package adds a label `[LEAN-READ]` not among the seven. It is defined openly and is
  weaker than `[PROVED]`, so nothing is overstated, but it is a deviation from "exactly one of".
  `[MEMORY]` is used where it should be (S5 reconciliation, S8(v), R6). The one dishonest-looking
  label is S6's "COMPUTED (other package)" (above). Verdict labels "PROVED + COMPUTED" for S3, S4, S5,
  S8 rest on proofs that are in the file; the S4 proof is right but the restated claim around it had
  the dependence error above.
- **Rule 7.** No "people", "humans", "voters", "coalitions" or presumed subjects; no "a place has an
  inside"; "object" appears only inside a quote of CP line 259. Kept.
- **Rule 8.** No definition of activation proposed; "activation energy" not used ("barrier" is);
  cone shape untouched; "cylinder" appears only in citing the no-cylinder ruling and in warning that
  r <= 1 must not be read as an edge; the angle test and L3 are only flagged as collisions; the
  residual space and density lines are left alone; landing on nothing is enumerated, not ruled.
  Kept.
- No wording for the approved text is proposed (as instructed). Kept.

## Not done by this checker

- No Lean build (forbidden); Lean statements were read, not checked by a prover.
- The papers behind R11 and the sources behind S8 were not opened (the package did not rest on them).
- The brief's 0.595 ratio and the S6 percentages were not reproduced (outside the package's claims).
- `theory/formalization/RULES.md` was not read, so a collision recorded only there would be missed
  by both the package and me.
