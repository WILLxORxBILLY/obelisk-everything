# j4-lean-ready: statements ready for formal proof (agent-written, 2026-11-11)

Package folder:
`/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/j4-lean-ready/`

**Everything Lean in this folder is NOT COMPILED.** No `lake` or `lean` was run (brief rule 1).
Nothing was written in the repository. Every `.lean` file in `drafts/` says so in its header and
every unproved step is a `sorry` with the proof sketch above it. A draft's type-correctness against
the repository and against Mathlib is therefore [INFERENCE] throughout; what IS checked is that
each drafted statement, read as mathematics with exactly the hypotheses written, is true on random
or exhaustive instances (`check_drafts.py`, 41 checks, all PASS in the final run).

Files:

| file | what |
|---|---|
| `drafts/J4_01_Meridian.lean` | cast geometry in the meridian half-plane; 3D distance to the surface |
| `drafts/J4_02_Directions.lean` | R14: strips of different directions meet only at A; cells: disjoint |
| `drafts/J4_03_CastBridge.lean` | R13 for the cast, on `RightAngleLaw` + `WedgeLorentz` |
| `drafts/J4_04_LatticeWave.lean` | S4: the lattice rule, mirror, strip form, d'Alembert core, F2, F5 |
| `drafts/J4_05_EnergyReading.lean` | S5 / W12 on vectors from A (neutral names; see collision) |
| `drafts/J4_06_Medium.lean` | S6: the two-cast walk, removal, the confound; p10 Theorems 1, 2 |
| `drafts/J4_07_SurfaceLedger.lean` | S2 ledger, R1 ceilings, T3, T4, R2, N5/N7, p07, p13 |
| `drafts/J4_08_Loop.lean` | S7 / T2: monotonicity, no-switch half, passive bound, exact lattice |
| `drafts/J4_09_Readings.lean` | p11 C2c (apex unread), p16 R12-b (diamond in the cone) |
| `drafts/J4_10_Standalone.lean` | proved physics lemmas that do not sit on the model's definitions |
| `catalogue.tsv` | every PROVED-and-confirmed wave-1 statement (150 rows) with its decision |
| `check_drafts.py` → `check_drafts.out` | numerical truth check of the drafted statements |
| `check_drafts_run1.out` | first run: one FAIL, explained under "Proofs and computations" |
| `count_catalogue.py` → `count_catalogue.out` | counts of the catalogue and of the drafts |

Command for both scripts: `cd <folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>.py`.

## Verdicts

The claims below are this package's own claims about formalisability. "Statable" means a Lean
signature can be written on top of existing repository definitions or Mathlib without new axioms;
because nothing was compiled, that part is [INFERENCE] in every row; the label given is the one
for the statement's truth.

| id | claim | verdict | label | one line |
|---|---|---|---|---|
| J1 | Wave 1 holds 150 PROVED-and-confirmed statements (with checkers' corrections applied) that are candidates for Lean | HOLDS | [COMPUTED] | `count_catalogue.out`: 89 drafted, 4 already in Lean, 41 statable but not drafted, 15 not ready, 1 excluded (p09 M2 rests on a numerically checked monotonicity, so it is not fully proved). |
| J2 | The cast geometry (S3a-g, R3's feeding region, N4(a) distance step, N4(c) homothety) is statable in Mathlib alone and bridges to `RightAngleLaw` | HOLDS UNDER STATED CONDITIONS | [COMPUTED] | Conditions: the agent's readings (R-down), (R-across), (R-wedge), (R-mirror); no rule on casts landing on nothing (every statement carries the landing hypothesis). |
| J3 | R14 is statable on `Place`/`toPoint`/`coneSurface`, and for cells (height < 1, approved) the strips of different directions are disjoint | HOLDS UNDER STATED CONDITIONS | [COMPUTED] | Needs one lemma not in the repository: `dirVec` is injective on angles (sketched). Corrected scope from p02/verify: places above A are outside `Place`. |
| J4 | R13 for the cast is the composition of two existing theorems | HOLDS | [PROVED] | `dist_arms_equal` + `arm_eq_departure` + `place_sep_sq`; given in `J4_03` (proof sketched step by step). |
| J5 | S4's lattice statements are ready; the continuum d'Alembert is ready in its rectangle-rule core | HOLDS | [COMPUTED] | The mirror form is drafted only in p03/verify's corrected form (field separated on both sides); the strip form in p17/verify's corrected form (whole strip). |
| J6 | S5/W12 are statable on `fromA`, `depthA`, `sep`, `OutBelow`, `downPt`, `acrossPt` without the removed angle test | HOLDS UNDER STATED CONDITIONS | [COMPUTED] | Condition: neutral names and no meaning attached; S5 collides with the ledger's "measures from A kept without meaning" (p17), so the drafts call the form `mink`, never energy. |
| J7 | The two-cast walk (S6(b)) and removal (S6(a)) are statable as a deterministic recursion; p10's "smearing never raises work" is a Jensen statement | HOLDS | [COMPUTED] | Reproduces the brief's 0.729 / 0.2059 / 0.0013 exactly from the drafted recursion. |
| J8 | S2's ledger, R1's corrected ceilings and R1e's "threshold out of reach" need no spectral theory | HOLDS | [PROVED] | R1e(iii) reduces to a quadratic-form inequality by AM-GM and column sums (proof below); R1c/R1d reduce to one comparison lemma. |
| J9 | S7c's no-switch half and T2(i), T2(ii) need no Perron-Frobenius | HOLDS UNDER STATED CONDITIONS | [PROVED] | Condition: a positive left vector is given as a hypothesis (no-switch); T2(i) is stated for quadratic forms and the sup of the form on the sphere. Strictness and simplicity still need Perron-Frobenius. |
| J10 | The exact uniform lattice of p06 (G T = (N+1) I, eigenvectors, ratio 1/(4cos²(π/(2N+2)))) is ready | HOLDS | [COMPUTED] | 0.251074 at N = 23, the session's 0.251. |
| J11 | Fifteen PROVED statements are NOT ready: they need theories Mathlib lacks or this package could not confirm | HOLDS | [MEMORY] | Bessel J0/I0/I1, Sturm comparison, Poincaré-Bendixson, Perron-Frobenius, elliptic unique continuation and corner theorems, distributional Fourier support, PDE with a latch, the Gelfand sub/supersolution argument, product-Poisson laws. Whether Mathlib has each is recalled, not checked. |
| J12 | No drafted statement needs the cylinder, the angle test, L3, activation, or a rule about landing on nothing | HOLDS | [INFERENCE] | By inspection of the ten drafts: no use of `cylinder`, `law_iff_cylinder`, `pair`, `Opp`, `lform_eq_neg_lpair`; landing is always a hypothesis. |

## Exact statements

### The ordered list (what the rest depends on comes first)

Each entry: the draft, the wave-1 statements it carries (catalogue rows), the existing modules it
would import, and the existing agent-added readings it would inherit. "Layer 0" = Mathlib only.

1. **`J4_01_Meridian` (layer 0; section 8 imports `Obelisk.RightAngleLaw`).**
   Statements: `dep`, `surf`, `LawReg`, `strip`; `down_hits`, `across_hits`, `landings_on_surf`
   (S3a/b); `arms_ratio`, `arms_equal_iff_45` (S3c, counterfactual slope k only); `wedge_hit`,
   `wedge_height_mem`, `wedge_lights_strip`, `wedge_len_ge` (S3d: a direction `-(a,b)`, a, b ≥ 0,
   hits at `t = d/(a+b)`, height `h - d b/(a+b) ∈ [1-r, h]`, every height of the strip is hit, length
   ≥ d/√2); `mem_strip_iff`, `receivers_area` (area `t(1-t)`), `receivers_weighted` (S3e, p17
   P-R3); `refl_eq` (`refl v = (-v₂, -v₁)`), `refl_down`, `refl_across`, `arms_incidence` (S3g,
   p07 P07-12, p13 S2-d); `reflected_reaches_iff`, `own_light_only_at_foot` (`a = b`, height
   `h - d/2`), `arm_partners` (S3f repaired); `dil`, `dil_dep` (p05 N4(c)); `surface_far`
   (p05 N4(a) distance step: `‖p.1 - q.1‖² + (p.2 - q.2)² ≥ d²/2` for every `q ∈ coneSurface`).
   Inherits: (R-down), (R-across), (R-land) = `RightAngleLaw.coneSurface` reading, (R-wedge),
   (R-mirror); W1 is a statement, not a ruling. Depends on nothing else here.

2. **`J4_02_Directions` (imports `Obelisk.RightAngleLaw`, hence `Expressionspace`, `MoveKinds`,
   `Interior`, `Geometry`).** `castStrip P` = the surface points `((1-t)•dirVec θ, t)` with
   `1 - r ≤ t ≤ h`; `castStrip_subset`, `landings_mem`, `dirVec_injective` (new lemma, sketched),
   `smul_dir_eq`, `strips_meet_only_at_apex` (R14 corrected), `apex_mem_castStrip_iff` (A is in a
   strip iff the place is at height 1), `cells_disjoint` (two `IsCell` places in different
   directions have disjoint strips). Inherits: `toPoint`/`dirVec` (Interior §5 encoding), `Place`
   (approved encoding, height ∈ [0,1]), `IsCell` (height < 1, approved S49/W-020), `coneSurface`,
   `Law` (ADDED). Depends on 1 (the strip).

3. **`J4_03_CastBridge` (imports `Obelisk.WedgeLorentz`, `Obelisk.RightAngleLaw`).**
   `acrossArm_of_acrossMeets`; `cast_sep_sq`, `cast_sep_sq'` (`sep² = d(d + 2D)` with `d` the
   common arm length as a `dist`); `sep_sq_iff` (holds iff `|D| ≤ ‖x‖`). Inherits `Law`,
   `downPt`, `acrossPt` (ADDED candidate encoding); `depthA`, `sep` (ADDED, "kept as quantities
   only: no meaning and no constraint", ledger `dec-20261110-measures-from-a-kept-no-meaning`).
   Does not use `lform_eq_neg_lpair` (the one WedgeLorentz statement resting on the removed angle
   test, W-091). Depends on 1.

4. **`J4_04_LatticeWave` (layer 0).** `Rule`, `rule_of_sep`, `rule_iff` (S4.4a,b), `mirror_form`
   (S4.4c corrected), `strip_form` (S4.4d; p17/verify's correction: the whole strip, not two
   points), `leapfrog`, `rectangle_rule` (S4.2 core), `mirror`, `mirror_invol`, `mirror_lawReg`,
   `mirror_eta` (S4.6), `timelike_leaves_meridian` (S4.5 corrected), `G_rot_eq_eta` (F2),
   `telegraph_core` (F5). Inherits the agent's choice "down and across are the null directions of
   η = 2 dr dh" and the separate choice of the law φ_rh = 0. A bridge to
   `LinkedPlaces.SliceIx` is described but not coded: `PlaceLattice.lean` is untracked
   (uncommitted, p17 X4). Depends on 1 only for the reading of the strip.

5. **`J4_05_EnergyReading` (imports `Obelisk.WedgeLorentz`, `Obelisk.RightAngleLaw`).**
   `mink k = k.2² - ‖k.1‖²`, `contrib E n = (E • n, E)`; `mink_contrib`, `mink_two` (S5.1b),
   `mink_sum`, `mink_sum_nonneg`, `mink_sum_pos_iff` (S5.1c, W12.1), `reverse_cs`, `superadditive`
   (S5.1d), `equal_mink_transfer` (S5.1e), `place_spacelike`, `landing_depths`,
   `landing_depths_sq`, `landings_null` (S5.3, W12.5), `sum_in_cone_iff` (p17 P-S5),
   `interior_two_contribs` (W12.2), `balanced_on_axis` (W12.4), `one_direction`, `antipodal`
   (W12.6). Uses `Interior.fromA` only as the coordinate change `(p.1, 1 - p.2)`. Inherits
   `depthA`, `sep`, `OutBelow` and the six S5.2 choices of p03. **Collision kept visible:** the
   ledger keeps measures from A without meaning; S5 gives them one (p17). The drafts therefore
   use neutral names and their docstrings say no meaning is attached. Depends on 3 (landing
   depths are the R13 quantities).

6. **`J4_06_Medium` (layer 0).** `Amt`, `init`, `step`, `walk`, `tot`; `walk_support` (Lemma 1),
   `walk_ends_zero`, `walk_mass` (Prop 5(i)), `cast_points` (Cor 1: `pD (1-a)^t`, `pX (1-a)^t`
   after t+1 steps), `imbalance` (Prop 5(ii)), `heading_totals_conserved_iff` (Prop 5(iii)
   corrected: iff `a = 0` or even split), `jensen_doubly_stochastic` (p10 Thm 1),
   `step_convex_le` (p10 Thm 2, p04 Prop 5(iv)), `walkRem`, `walkRem_eq` (Prop 4), `confound`
   (Prop 6), `mean_index` (Prop 2 mean), `registers_iff` (p10 Prop 5), `fourier_step_trace_det`
   (p11 C3 core). Inherits S6(b) with the "no switch before the first step" convention and S6(a);
   neither adopted. Strips past the base (the open case) are not treated. Depends on 1 (strip
   index = landing height).

7. **`J4_07_SurfaceLedger` (layer 2; Mathlib only).** `Ledger` (places, patches, K, Kh, e, R, A,
   Φ, P, Dx, Ds), `ledger` (S2 identity), `losses_nonneg`; `ceiling_linear` (R1a/b),
   `ceiling_uniform` (R1c corrected; R1d); `bargainG`, `bargain_eq_ledger` (R1e(ii)),
   `bargain_quadratic_le` (R1e(iii) corrected); `coop_return_lt` (T3), `pressure_sign_iff` (T4
   corrected); `patch_root`, `patch_root_mono` (R2); `hardening_unique_rest`, `softening_needs`
   (p13 R2-c); `arrival_le`, `admissible_shrinks` (p05 N5/N7 corrected); `surplus_eq_taken_in`,
   `constant_return_time`, `m1_solution`, `confound_K1`, `fold_window` (p07). Inherits the S2
   split ρ (form 3c, the other assistant's), the medium/interior booking (p01's), the bargain of
   section 3, and every build law (agent constructions). The kernel `K` is where 1 (strip) and 6
   (medium, `k_x = e^{-γd}`) enter; the statements hold for any `K`.

8. **`J4_08_Loop` (layer 2; Mathlib only).** `loopM`, `loopM_quad`, `loopM_mono`, `topValue`,
   `topValue_mono` (T2(i) non-strict); `no_switch` (S7c, no-switch half); `switch_on` (S7c
   switching half, statement and sketch); `passive_bound`, `green_colsum` (T2(ii)); `cover_count`,
   `gridG`, `tridiag`, `gridG_mul_tridiag`, `tridiag_eig`, `ratio_first_two` (p06 P2);
   `response_along`, `noise_cov` (p15 C6). Inherits the loop form (thread-E), the ρ split and the
   weightings. Depends on 1 (strips give `Ks`) and 2 (block structure by direction).

9. **`J4_09_Readings` (imports `Obelisk.Interior`).** `places`, `reading`, `apex_unread`,
   `pair_read`, `recover`, `readers_card` (p11 C2c, C2d count); `diamond_in_cone` (p16 R12-b,
   geometric half, using `Interior.Reach`, `reach_trans`, `Geometry.cone`, `apexPt`);
   `lightcone_product` (p16 R12-c(ii)). Inherits the sharp-cast lattice reading, `Reach` (ADDED,
   L07), and R12's reading of "came before" as the causal order of A's past light cone (S5).
   Uses the approved domain "The cell domain is height < 1" (`theory/CURRENT-POSITION.md` line
   27, [APPROVED], quoted correctly per p11/verify). Depends on 1, 2 and (for R12) 5.

10. **`J4_10_Standalone` (layer 0; Mathlib only; not on the model's definitions).**
    `semenov_tangent`, `semenov_two_roots`, `two_zeros_iff`, `zeldovich`, `nagumo_algebra`,
    `burning_state_iff`, `stall_integral`, `salnikov_jac`, `front_min`, `front_param`,
    `narrowing`, `semenov_levels`, `mean_build_eq`, `modelC_det`, `gradient_no_cycle` (p14 A2
    corrected: restricted to one period, since uniqueness is not assumed), `fick_dissipation`,
    `detailed_balance_steady`, `qEA_ge_m2`, `six_point_Q`, `slice_ratio` (frustum reading),
    `mm_r3`, `prb_flux`. Inherits nothing from the repository.

### Corrected statements used (the checker's version stands)

Where a checker corrected a wave-1 statement, the draft carries the corrected one. The ones that
change a signature: R1c (losses ≥ P̄ whenever E ≥ E₁, not Loss ≥ δE); R1e(iii) (the medium budget
`Σ_s K x s ≤ 1` is a hypothesis); T3 (the cooperative return is a new model, not the bargain's
small-I form); T4 (Φ > 0 is a hypothesis); S4.4(c) (the field is separated on both sides);
p17 P-S4 (the strip form, not two points); S4.5 (the no-go is about forms; confinement is the
law's); R14 (scope: `Place`, height ≤ 1); p04 Prop 5(iii) (iff `a = 0` or even split); p05 N5
(the envelope `dbar`, not the iso-return departure); p13 R2-c (r continuous); p14 A2 (no
"every run settles"; the conclusion is on one period); p06 S7c (non-symmetric loop operator:
the no-switch half uses a left vector, the switching half a right vector, uniqueness needs
irreducibility).

## Proofs and computations

**Proofs.** Every drafted statement's mathematical proof is the wave-1 package's proof as
re-derived by its checker (each draft cites its row; `catalogue.tsv` gives the package and the
checker's outcome). The proof sketch in each draft is keyed to that written proof. Three proofs
are new in this package, because the Lean form avoids a theory the wave-1 proof used:

- **R1e(iii) without spectral theory (`bargain_quadratic_le`).** [PROVED] Let `G x y = Σ_s K x s Φ_s
  K y s` with `K, Φ ≥ 0`, `Σ_s K x s ≤ 1`, `Φ_s k̃_s ≤ c`, `k̃_s = Σ_y K y s`. Column sums:
  `Σ_y G x y = Σ_s K x s Φ_s k̃_s ≤ c Σ_s K x s ≤ c`. For any `u`, `u_x G_xy u_y ≤ G_xy (u_x² + u_y²)/2`
  (G ≥ 0, AM-GM). Summing over x, y and using `G` symmetric: `uᵀ G u ≤ Σ_x u_x² Σ_y G x y ≤ c |u|²`.
  So `c I - G` is positive semi-definite; the bargain's runaway condition `λ_max(G) > c` cannot
  hold. ∎ (p01 P7 proved the same through "spectral radius ≤ largest column sum".)
- **S7c no-switch half without Perron-Frobenius (`no_switch`).** [PROVED] Hypotheses: `M ≥ 0`;
  `v > 0` with `Σ_x v_x M_xy = λ v_y`; `g(0) = 0`; `g(y) < β y` for `y > 0`; `β λ ≤ 1`. Suppose
  `e ≥ 0`, `e ≠ 0`, `e = g(Me)`. Pick `x₀` with `e_{x₀} > 0`; then `(Me)_{x₀} ≠ 0` (else
  `e_{x₀} = g(0) = 0`), so `(Me)_{x₀} > 0`. Then `Σ v e = Σ_x v_x g((Me)_x) < β Σ_x v_x (Me)_x`
  (strict at `x₀`, `≤` elsewhere since `g(y) ≤ βy` for `y ≥ 0`) `= β λ Σ v e ≤ Σ v e`, a
  contradiction. ∎ The positive left vector is a hypothesis; for an irreducible non-negative M
  Perron-Frobenius supplies it, which is the step left to Mathlib.
- **T2(i) as a quadratic-form statement (`loopM_quad`, `loopM_mono`).** [PROVED]
  `uᵀ M_ρ u = Σ_t w_t ρ_t (Σ_x Ks x t u_x)²`, which is termwise non-decreasing in `ρ_t` when
  `w ≥ 0`; the supremum of the form on the unit sphere is then monotone. ∎ (p06 used
  Courant-Fischer for every characteristic value; the top value alone needs only this.)
- **S3d without trigonometry (`wedge_*`).** [PROVED] Along `x - t(a,b)` the sum `r + h` falls at
  rate `a + b > 0`, so the hit is at `t = d/(a+b)`, height `h - d·b/(a+b)`; as `b/(a+b)` runs over
  `[0, 1]` the height runs over `[h - d, h] = [1 - r, h]`; the witness `a = η - (1-r)`, `b = h - η`
  hits `η`. Length `t √(a²+b²) ≥ d/√2` because `(a+b)² ≤ 2(a²+b²)`. ∎
- **The 3D distance step (`surface_far`).** [PROVED] For `q` on the slanted surface,
  `‖q.1‖ = 1 - q.2`. With `u = ‖p.1‖ - ‖q.1‖`, `v = p.2 - q.2`: `‖p.1 - q.1‖ ≥ |u|` and
  `u + v = ‖p.1‖ - (1 - p.2) = d`. So `‖p.1 - q.1‖² + v² ≥ u² + v² ≥ (u + v)²/2 = d²/2`. ∎

**Computations.** `check_drafts.py` → `check_drafts.out` [COMPUTED]: 41 checks of the drafted
statements as written (random instances with fixed seed 20261111, exhaustive small lattices,
quadrature for the integrals, finite differences for the derivative statements); all PASS. Worst
residuals are rounding (≤ 1.4e-14) except the 3D distance check, whose smallest margin
`eucSq - d²/2` over 50 000 random pairs was +5.2e-5 (positive, as the statement requires). The
check reproduces the brief's cast-point shares 0.729 / 0.2059 / 0.0013 from the drafted `walk`
recursion, and p06's 0.251074 at N = 23 from `ratio_first_two`.

Disclosure: the first run (`check_drafts_run1.out`) had one FAIL, on `no_switch`. That check
iterated `e ← g(Me)` 4000 times and asked the result to be below 1e-3; with `βλ` drawn up to 1 the
iteration converges too slowly near `βλ = 1`. It tested convergence speed, which the theorem does
not claim. The replacement checks the theorem's own mechanism, `v·g(Me) < v·e` for every non-zero
`e ≥ 0` (300 matrices × 50 vectors), and passes. The theorem's statement was not changed.

`count_catalogue.py` → `count_catalogue.out` [COMPUTED]: 150 catalogue rows; 89 DRAFTED, 4
ALREADY-IN-LEAN, 41 READY-NOT-DRAFTED, 15 NOT-READY, 1 EXCLUDED; the ten drafts hold 134
theorem/lemma signatures and 34 definitions, with 113 occurrences of `sorry` (a few in comments).
Drafted declarations with a real proof term rather than `sorry` (e.g. `mirror_form := by ring`,
`dil_dep`, `arm_partners`, `modelC_det`) are untested tactic scripts, not checked proofs.

## Testable hypotheses

1. **Every drafted signature is type-correct and provable as stated.** Measured: in a scratch
   worktree (not the main checkout), place each draft under `theory/proofs/lean/Obelisk/`, build
   it with `lake build`, and replace each `sorry` by a proof. Predicted: every file builds with
   at most local renamings of Mathlib lemmas; no hypothesis has to be strengthened; `#print axioms`
   shows only `propext`, `Classical.choice`, `Quot.sound`. Refuted by: a statement that needs an
   added hypothesis or is false (check_drafts would then have missed a case), or a needed axiom.
   Synthetic world: not applicable; this is a formal test, cheapest first on `J4_04` and `J4_09`.
2. **The import order is a true dependency order.** Measured: the import graph of the ten drafts
   once built. Predicted: layer 0 files (01 sections 1-7, 04, 06, 10) import Mathlib only; 02, 03,
   05, 09 import only `RightAngleLaw`, `WedgeLorentz`, `Interior`; 07, 08 need no repository module.
   Refuted by a draft needing a module this file does not name.
3. **No collision with settled points.** Measured: a text search of the built modules for
   `cylinder`, `pair`, `Opp`, `lform_eq_neg_lpair`, `activation`. Predicted: none, except in
   comments that cite W-092/W-091. Refuted by any use in a statement.
4. **The not-ready list is really blocked by missing theory.** Measured: search Mathlib (current
   pinned version of the repository) for Perron-Frobenius, Sturm comparison, Poincaré-Bendixson,
   Bessel functions, unique continuation. Predicted: absent or partial for each (this is
   [MEMORY]). Refuted by a present theorem; then the row moves to READY.

## What rests on what

- On the owner's words: S3 and everything geometric rest on W1 ([OWNER] "there is only the law
  that the points in expressionspace are cones which must cast a 90 degree angle straight down and
  straight across to reach two points on the cone"), a statement, not a ruling. S2's ledger rests
  on W20 ([OWNER] "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is
  work that then changes the interior structure"). The open question of landing on "nothing"
  ([OWNER] "i don't yet want to impose any rule on whether the cast from expressionspace onto the
  cone can't land on "nothing"") is respected: every draft carries the landing condition as a
  hypothesis or works on the whole line `r + h = 1`.
- On approved text: the cell domain height < 1 (`theory/CURRENT-POSITION.md` line 27) is used in
  `cells_disjoint` and `apex_unread`; the cone's fixed shape (`Geometry.coneRadius h = 1 - h`) in
  all of them.
- On existing Lean (read only, not built here): `RightAngleLaw` (outside the build root; its
  build is recorded in `records/runs/20261110-inventory/right-angle-RESULTS.md` per p02, not
  re-checked by me), `WedgeLorentz` (outside the build root; build status not checked by me),
  `Interior`, `Geometry` (in the build root). `PlaceLattice`, `LatticeDynamics`, `DriftDiffusion`
  are untracked and are not imported by any draft.
- On wave 1: every statement rests on its package's proof as re-derived by that package's
  checker; where the checker corrected it, the corrected form is the one drafted (list above).
- Order of dependence: 1 → {2, 3, 4, 6}; 3 → 5; {1, 6} → 7 (through the kernel); {1, 2} → 8;
  {1, 2, 5} → 9; 10 stands alone.

## Not done

- No Lean was compiled or run (brief rule 1). Type-correctness, Mathlib lemma names
  (`Real.Angle` cosine/sine injectivity, `ConvexOn.map_sum_le`, `inner_eq_one_iff_of_norm_one`,
  `Real.Gamma_one_half_eq`, and others named in sketches) and the tactic scripts are unverified.
- 41 statable statements were not drafted (listed as READY-NOT-DRAFTED in `catalogue.tsv`),
  mostly trivial algebra (S4.7, S4.1(c)), probability on finite sets (p15 P2, P3; p16 R12-c(i)),
  or heavier but standard work (p04 Prop 1 closed form and the variance; p03 boosts for S5.1(a)
  and W12.3; p08 T7-d with `Matrix.exp`; p14 A5 on finite Markov chains).
- Strictness in T2(i), positivity and simplicity of the first pattern, and the full S7c
  existence-uniqueness proof wait on Perron-Frobenius; the switching half is a statement with a
  sketch only.
- The 15 NOT-READY rows (Bessel, Sturm, Poincaré-Bendixson, elliptic PDE, distributions, the
  latch PDE, Gelfand, product-Poisson) are not stated in Lean at all.
- I did not open any published source; nothing here rests on one beyond what the wave-1
  packages and their checkers opened.
- The numerical checks test truth on instances, not proofs; a statement true on all sampled
  instances can still need a hypothesis that the sampling never stressed (for instance `a` at
  exactly 0 or 1, or degenerate kernels with a whole column zero; the latter is handled in
  `bargain_eq_ledger` explicitly).
