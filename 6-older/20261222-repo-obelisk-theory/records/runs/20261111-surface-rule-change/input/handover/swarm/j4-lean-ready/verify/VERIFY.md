# VERIFY: j4-lean-ready (statements ready for formal proof)

Verifier-written, 2026-11-11. I did not write this package and I am not its owner. I read the
brief (section 0 binds me), `../RESULT.md`, all ten drafts in `../drafts/`, `../catalogue.tsv`,
`../check_drafts.py`, `../count_catalogue.py`. I also read, read-only, the repository Lean the
drafts name (`Geometry`, `Interior` §5 and `Reach`, `RightAngleLaw` in full, `WedgeLorentz` header
and §0, §4, `MoveKinds` §IsCell, `Expressionspace.InWall`, `ConeDynamics.Cell.gap`), the lakefile
and manifest, `theory/CURRENT-POSITION.md` lines 25-27, the ledger row
`dec-20261110-measures-from-a-kept-no-meaning`, and the wave-1 VERIFY files whose corrections the
drafts claim to carry (p01, p02, p03, p04, p06, p09, p13, p14, p16, p17), plus the verdict tables
of p02 and p16. No `lake`, no `lean`, nothing written outside this folder; `git status` of the
repository shows no file of this package.

Files here:
- `rerun_check_drafts.out`, `rerun_count.out`: the owner's two scripts re-run; `diff` against the
  owner's outputs is empty for both. [COMPUTED]
- `indep.py` → `indep.out` (final run, 27 PASS, 0 FAIL) and `indep_run1.out` (first run, one FAIL
  that was my own grid artefact, explained below). Written from the draft statements, not from
  `check_drafts.py`. Methods differ: Monte Carlo of single walkers instead of the deterministic
  recursion; direct eigen-decomposition of the 276 x 276 place-level matrix instead of the closed
  formula; polynomial root counting and sign-change counting instead of analysis; scipy quadrature;
  optimisation over the surface instead of random pairs; finite-difference ODE residuals; an
  independent re-parse of the catalogue and drafts.
  Command: `cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python indep.py`.
- Mathlib checks: `grep` over the repository's pinned Mathlib sources
  (`theory/proofs/lean/.lake/packages/mathlib/Mathlib`, manifest rev
  `5ed2965256430c3649e86755f9576b54eca72435`, inputRev `v4.34.0`), read only. The commands are in
  the text below; their output was read in this session, not saved to a file (so these are
  labelled "grep, this session").

## Outcomes

| claim | outcome | one line |
|---|---|---|
| J1 catalogue counts | confirmed with correction | 150 rows; 89 / 4 / 41 / 15 / 1 and 134 theorems, 34 defs, 113 `sorry` tokens reproduce by my own parse (111 are proof lines, 2 sit in comments). One ALREADY-IN-LEAN row (p17 P-S8) points at `DriftDiffusion.lean`, which is untracked (uncommitted). Exhaustiveness checked only by sampling (p01, p02, p16). |
| J2 cast geometry (J4_01) | confirmed | Every statement re-derived by hand; all true with the hypotheses written. `surface_far` is tight (my optimiser reaches margin 0 at the foot). Two compile-level slips noted (header says section 7, the 3D part is section 8; its `import` sits mid-file). |
| J3 R14 on `Place` (J4_02) | confirmed with correction | All seven statements true; the repository names used exist. Correction: `castStrip` keeps only `0 ≤ t`, i.e. it truncates a far place's strip at the base. That is one of the readings p06/verify asks to enumerate, and the draft does not say so. No theorem depends on it. |
| J4 R13 for the cast (J4_03) | confirmed | The three cited theorems exist with the needed signatures (`dist_arms_equal`, `arm_eq_departure`, `place_sep_sq`); `acrossArm` indeed uses only `h.2`; `sep_sq_iff` is true. |
| J5 S4 lattice and continuum (J4_04) | confirmed | All statements true; mirror form and strip form are the checkers' corrected forms. The script for `mirror_lawReg` is likely wrong (`linarith [h.1, h.2.1]` does not see the other conjuncts) [INFERENCE]; the statement is true. |
| J6 S5 / W12 on repository objects (J4_05) | confirmed | Seventeen statements re-derived; all true as written. Neutral names and the collision with the ledger row are stated correctly; the ledger row says what the draft says. |
| J7 the walk and removal (J4_06) | confirmed | Re-derived; 0.729 / 0.2059 / 0.0013 reproduced by 2 million single-walker Monte Carlo (0.72932, 0.20625, 0.00127 against exact 0.72900, 0.20589, 0.00131); mean index and heading-conservation iff confirmed independently. |
| J8 ledger, ceilings, R1e(iii) (J4_07) | confirmed with correction | `bargain_quadratic_le` is false as written when there are no patches and c < 0 (left side 0, right side −|u|²). Add `(hc : 0 ≤ c)` (or `[Nonempty S]`). The written proof's step "≤ c Σ_s K x s ≤ c" also needs c ≥ 0. Everything else in J4_07 is true. |
| J9 S7c no-switch, T2(i), T2(ii) (J4_08) | confirmed | `no_switch`, `loopM_quad/mono`, `topValue_mono`, `passive_bound` re-derived; `switch_on` (existence only) is true with v > 0 as a hypothesis, which matches p06/verify's correction. |
| J10 exact uniform lattice | confirmed | 0.251074 reproduced from the eigenvalues of the 276 x 276 place-level matrix; G = min·(N+1−max) and G T = (N+1) I exactly at N = 23. |
| J11 fifteen NOT-READY rows | confirmed with correction | Label should move from [MEMORY] to partly checked: in the pinned Mathlib, grep finds no Perron-Frobenius, Poincaré-Bendixson, Bessel J, Lambert W or unique continuation; "Sturm" occurs only for polynomial sign variations. Distributional Fourier support, Gelfand and product-Poisson were not checked by me. Absence by name is not proof of absence. |
| J12 no cylinder / angle test / L3 / activation / landing rule | confirmed with correction | grep: those names occur only in comments that say they are not used. Two drafts carry an unflagged reading of the open landing case (J4_02 `castStrip` truncation; J4_09 `places` restricted to i ≤ N and called "the approved domain", while only j < N is approved). |
| New proofs (R1e(iii), no_switch, T2(i), S3d, surface_far) | confirmed with correction | All five re-derived; only R1e(iii) needs c ≥ 0 stated (J8). |
| Ordering and imports | confirmed with correction | The import lists are right (RightAngleLaw and WedgeLorentz are tracked and outside the build root, Interior is in it; PlaceLattice and DriftDiffusion untracked). The draft-to-draft "depends on" arrows are conceptual: no draft imports another. |
| Sources | could not check / nothing to check | The package opened no published source and says so. The one [APPROVED] citation (CURRENT-POSITION.md line 27, "The cell domain is height < 1") I opened: confirmed. |
| Rule 6 labels | confirmed with correction | Honest overall: compile status is [INFERENCE] throughout and said so; truth claims are backed by proofs or the script. Corrections: J11 (above); three docstrings claim more than the Lean statement encodes (below). |
| Rules 7 and 8 | confirmed | No forbidden words (grep over drafts, RESULT, catalogue); no definition of activation; cone shape fixed (S3c's slope k is labelled counterfactual); no cylinder; angle test not used; L3 not used; landing on "nothing" not legislated (subject to the two unflagged readings in J12). |

## Details

### Re-deriving the drafted statements (where the step could fail)

I went through every theorem signature in the ten drafts and re-derived it from its hypotheses,
looking for the step that fails. [PROVED, re-derived, for each item marked true]

- **J4_01.** `wedge_lights_strip`: witness a = η − (1 − r), b = h − η, sum d; height h − b = η;
  for d = 0 take (1, 0). True. `own_light_only_at_foot`: from `hback`, t₁a = t₂b and t₁b = t₂a; adding
  gives t₁ = t₂ (a + b > 0), then a = b; `hsend` gives t₁a = d/2. True. (The sketch's middle line
  "t₁(a² − b²) = t₂(ab − ab)" is garbled; the conclusion is right.) `refl_eq`: v − (v₁+v₂)(1,1) =
  (−v₂, −v₁). True. `surface_far`: u + v = d with ‖p.1 − q.1‖ ≥ |u|; true even without `hp`; my
  optimiser finds the minimum equal to d²/2 (margin −2e-16), so the bound is attained. `arm_partners`,
  `dil_dep`, `arms_ratio`, `arms_equal_iff_45`, `receivers_area`, `receivers_weighted`, `mem_strip_iff`,
  `reflected_reaches_iff`: true.
- **J4_02.** `landings_mem`: `downPt (toPoint P) = (r•u, 1 − r)` is the strip point at t = 1 − r
  (needs r ≤ 1 from `law_iff`); `acrossPt = ((1−h)/r • r•u, h) = ((1−h)•u, h)` (needs r > 0). True.
  `strips_meet_only_at_apex`, `apex_mem_castStrip_iff`, `cells_disjoint`: true; `dirVec_injective`
  is true (cos and sin of a `Real.Angle` fix it; `Real.Angle.cos_eq_iff_eq_or_eq_neg` exists in the
  pinned Mathlib, grep this session).
- **J4_03.** True as above.
- **J4_04.** `rule_iff`, `strip_form` (telescoping over `Finset.Ico` on ℤ), `rectangle_rule`,
  `mirror_lawReg` (equivalence checked on 20 000 random points), `timelike_leaves_meridian`
  (stronger than needed: any continuous Q), `G_rot_eq_eta`, `telegraph_core`: true.
- **J4_05.** `reverse_cs`: (E₁E₂ − ab)² − (E₁² − a²)(E₂² − b²) = (E₁b − E₂a)². `equal_mink_transfer`:
  mink(k₁ − k₃) = 2M² − 2(E₁E₃ − ⟪P₁,P₃⟫) ≤ 0. `landings_null` holds without D ≤ ρ. `sum_in_cone_iff`:
  the upper height bound is automatic for E ≥ 0. All true.
- **J4_06.** `step_convex_le`: pair the down output at k + 1 with the across output at k from the
  same source; convexity gives φ((1−a)x + ay) + φ(ax + (1−a)y) ≤ φ(x) + φ(y); the two boundary outputs
  are 0 and φ(0) = 0. True. `heading_totals_conserved_iff`: down total = (mass + (1−2a)^t Δ)/2;
  equality at t = 0 forces aΔ = 0. True (a = 1/2 is not an exception). `mean_index`: base case gives
  pD; the increment is (1 + (1−2a)^{t+1}(2pD − 1))/2, matching the formula. True. `confound`: true for
  0 ≤ a < 1, d ≥ 1.
- **J4_07.** `ledger`: expanded both sides; equal. `pressure_sign_iff`: witness I = Φ/(1−ρ) for
  0 < ρ < 1, I = 2Φ for ρ = 1. True. `patch_root`, `hardening_unique_rest`, `softening_needs`,
  `arrival_le`, `admissible_shrinks`, `constant_return_time`, `m1_solution`, `confound_K1`,
  `fold_window` (g(1/3) = −1/27, g(1) = 1): true. **`bargain_quadratic_le`: fails when `S` is empty
  and c < 0.** Then every `bargainG` entry is an empty sum, the left side is 0 and the right side is
  c Σu² < 0 for u ≠ 0; `hcons` is vacuous so nothing forces c ≥ 0. [PROVED; `indep.py` shows the
  instance: lhs = 0, rhs = −1.] When `S` is non-empty, `hcons` with K, Φ ≥ 0 gives c ≥ 0 and the
  theorem holds (2000 random instances: top eigenvalue − c ≤ −0.042). Corrected exact statement:
  the same signature with the added hypothesis `(hc : 0 ≤ c)`; then the proof in RESULT.md goes
  through, with "≤ c Σ_s K x s ≤ c" using c ≥ 0 and Σ_s K x s ≤ 1.
- **J4_08.** `no_switch`: (Me)ₓ ≥ 0; strictness at some x₀ follows from e_{x₀} = g((Me)_{x₀}) > 0;
  then Σve < βλΣve ≤ Σve. No sign of β is needed. True. `switch_on`: λ ≥ 0 from Mv = λv ≥ 0, and
  βλ > 1 gives λ > 0; monotone iteration from εv is bounded by sup g. True (hdec is not needed).
  `passive_bound`, `green_colsum`, `cover_count`, `gridG_mul_tridiag`, `tridiag_eig`,
  `ratio_first_two`, `response_along`, `noise_cov` (hA is not needed; CA = AC gives CA² = A²C): true.
- **J4_09.** `apex_unread`: j < N and i ≥ 1 (since i > N − j ≥ 1), so N − i ≠ N. True.
  `readers_card` checked by enumeration for N ≤ 11. `diamond_in_cone` via `reach_trans` with the
  repository's argument order `(h₁ : Reach r q) (h₂ : Reach q p)`: true.
- **J4_10.** All true as mathematics (Semenov, Zeldovich, Nagumo, burning state, stall integral,
  front relation and parameterisation, narrowing, mean build, model-C determinant, gradient flow on
  one period, Fick, detailed balance, q_EA, six-point law, slice ratio, 8/35, PRB flux). Three
  statements encode less than their docstrings say, which a reader should know:
  `salnikov_jac`'s trace conjunct is the tautology x = x (the identification G = μ/(1+εμ)² − 1 is
  not encoded); `semenov_levels` states the factorised expression, not that it is φ′; `mm_r3` proves
  the Gamma arithmetic, not that the related fraction equals it (my Monte Carlo of a 2+1 diamond
  gives 0.2288 against 8/35 = 0.22857, consistent with the reading). [COMPUTED for the numbers]

### Numbers [COMPUTED, `indep.py` → `indep.out`]

- Cast-point shares at a = 0.1: d = 4, 16, 64 give MC 0.72932, 0.20625, 0.00127; exact (1−a)^{d−1}
  0.72900, 0.20589, 0.00131; the brief's 0.729, 0.2059, 0.0013. Walkers land within [0, d].
- Mean landing index at d = 16: MC 7.9944 (pD = 1/2) and 9.4552 (pD = 0.8) against 8.0000, 9.4578.
- p06 ratio at N = 23 from the eigenvalues of M = Ks Ksᵀ on the 276 places: 0.251074.
- First run disclosure: my first `pressure_sign_iff` check drew ρ down to 1e-3 and searched a grid of
  step Φ/400; the window where the two signs disagree is (Φ, Φ/(1−ρ)], width Φρ/(1−ρ), which the grid
  missed. That was my artefact (`indep_run1.out`). The final run uses ρ ≥ 0.05 on the grid and a
  grid inside the window for small ρ; both pass. The theorem was not changed.
- Counts: 150 rows, {DRAFTED 89, READY-NOT-DRAFTED 41, ALREADY-IN-LEAN 4, NOT-READY 15, EXCLUDED 1};
  134 theorems, 34 definitions, 113 `sorry` tokens of which 111 are proof lines.

### J1 catalogue: what I could and could not check

The counts reproduce. For p01 (12 rows) every catalogued statement and every correction matches
p01/verify's outcome table (R1c, R1e(iii), T3, T4 corrected exactly as the drafts carry them). For
p02 the rows match the PROVED items of its verdict table, and the R14 scope correction is
p02/verify's. For p16 the rows are sub-statements from the body (R12-b, R12-c, finite-n
unbiasedness, 8/35), consistent with p16/verify. The corrections the RESULT lists for p04 Prop.
5(iii), p06 S7c, p13 R2-c, p14 A2, p09 M2 (the exclusion) match their checkers' words. I did not
check that every PROVED-and-confirmed statement in all 17 packages has a row (the wave-1 text is
about 780 kB). One correction: p17 P-S8 is listed ALREADY-IN-LEAN at
`DriftDiffusion.drift_settled_log_gradient`, which exists but in an untracked, uncommitted file;
it should read "in untracked Lean (DriftDiffusion.lean, uncommitted)".

### Mathlib names in the sketches (grep, this session)

Found under the cited name: `ConvexOn.map_sum_le`, `Real.Gamma_one_half_eq`,
`Real.Angle.cos_eq_iff_eq_or_eq_neg`, `Real.add_one_le_exp`, `Matrix.det_fin_two_of`,
`Matrix.trace_fin_two`, `antitone_of_deriv_nonpos`, `withDensity_apply_le`, `norm_add_sq_real`,
`real_inner_le_norm`, `integral_id`, `sq_sum_le_card_mul_sum_sq`,
`image_le_of_liminf_slope_right_le_deriv_boundary`, `Convex.image_sub_le_mul_sub_of_deriv_le`,
`Real.sqrt_eq_zero'`, `EuclideanSpace.real_norm_sq_eq`, `is_const_of_deriv_eq_zero`.
Misnamed: `inner_eq_one_iff_of_norm_one` is `inner_eq_one_iff_of_norm_eq_one`. Not found literally
(they may be generated by `to_additive` or renamed): `Finset.sum_pos_iff_of_nonneg`,
`Finset.card_union_of_disjoint`, `Finset.sum_Ico_eq_sum_range`, `Finset.sum_range_sub`. The
package already says the names are unverified; this narrows it.

### Rules 7 and 8, and rule 3

grep of the drafts, RESULT.md and catalogue for people, human, voter, coalition, "has an inside",
"activation energy": no hits. grep for cylinder, `law_iff_cylinder`, `Opp`, `Interior.pair`,
`lform_eq_neg_lpair`, activation: only in comments stating they are not used. No tracker number or
ledger write appears. The two unflagged landing readings (J12) are labelling gaps, not rules
imposed: no theorem asserts anything about a cast past the base.
