# Report: the five paths, first steps built

Agent-written, 2026-12-11. Branch `five-paths` on top of `45b866c`, exported as
`HANDOFF/five-paths.bundle` (`git bundle create five-paths.bundle 45b866c..five-paths`). Built on
the MacBook with Lean 4.36.0 (installed through elan for this run).

Six commits, one per module (`660adb7` … `b60baad`). `bash scripts/check.sh` ends
`check: ALL PASSED` on the final commit `b60baad` (2.5 minutes with the Mathlib cache); the
intermediate commits each build their own module but were not each run through the full gate. Every new theorem
uses at most `propext`, `Classical.choice` and `Quot.sound`; no `sorry`, `admit`, `native_decide`,
`unsafe` or `extern`. `core/Obelisk/Primitives.lean` is untouched (hash lock OK). Five new modules
are core-only (Lean core, no Mathlib); one join is in `ObeliskV6/Analysis`.

| Path | Module | Layer | Guard entries |
|---|---|---|---|
| 1 | `ObeliskV6.Bridges.PairingGram` | core, Bridges | 58 |
| 1 | `ObeliskV6.Analysis.Substrate.PairingGramJoin` | Analysis | 9 |
| 2 | `ObeliskV6.Bridges.Information.FoldedWall` | core, Bridges | 39 |
| 3 | `ObeliskV6.Bridges.RefinementTable` | core, Bridges | 61 |
| 4 | `ObeliskV6.Forms.Generator` | core, Forms | 44 |
| 5 | `ObeliskV6.Bridges.ShadowLemma` | core, Bridges | 48 |

## Path 1: one Gram form

**Proved** (`Bridges.PairingGram`, `Analysis.Substrate.PairingGramJoin`):
- The cell reading: four endpoints are two cells with two setpoints each (endpoint `2c + s`).
  `nonCrossing_four`: of the 3 pairings of four endpoints, the 2 non-crossing ones are `p₁`
  (each cell's own two setpoints) and `p₂` (across the cells, nested). `nonCrossing_six_count`:
  5 of 15 on three cells.
- Loop counting (Temperley–Lieb evaluation): `loops_table`: `loops p₁ p₁ = 2`,
  `loops p₁ p₂ = loops p₂ p₁ = 1`, `loops p₂ p₂ = 2`.
- `overlapSq_eq`: normalised overlap squared `= 1/d²`. `gram_two_overlap`: the shortlist's form
  with `D = d²`. `gramC_eq`: `2 · overlap² − 1 = 2/d² − 1`.
- `gram_two_det` (`d²(d − 1)(d + 1)`), `gram_two_det_zero_iff` (zero exactly at `d = ±1`).
- `loops_table_six`, `gram_three_det`: on three cells `det G₃ = d⁵(d − 1)⁴(d + 1)⁴(d² − 2)`,
  proved for every rational `d`. `gram_three_det_zero_iff`: for `d > 0`, zero exactly at `d = 1`
  or `d² = 2`.
- The join: `gramCReal_eq_twoChanC` (loop-counting constant `= twoChanC d` for every real
  `d ≠ 0`), `gramC_cast`, `twoChan_anticomm_loops` (the channel-sign law `XZ + ZX = 2c` with `c`
  from loop counting), `gramCReal_four` (`c = 0` at `d² = 2`).
- `OPEN.md`: the line "Whether a pairing is a configuration of cells or a vector of a fusion
  space" under "Choices that are the owner's" now says both hold, with loop counting as the map,
  and keeps the one thing the two readings still say differently (whether pairing information
  needs a non-invertible label).

**Shortlist statements changed:**
- `Pairing 4` written as a list of arcs became a list of partners (`p₁ = [1, 0, 3, 2]`,
  `p₂ = [3, 2, 1, 0]`); `loops` is a count of the least endpoints of each loop.
- `gram_two_clifford` (`2 · (1/D) − 1 = 2/D − 1`) is a one-line identity with no content; it
  was replaced by `gramC_eq`, which carries the loop count through.
- PairingClifford lives in the Mathlib layer, so the join to `twoChan_anticomm` and
  `twoChanC_rational_iff` cannot be in the core module; it is in `PairingGramJoin`.
- The three-cell determinant: the shortlist wrote it as proportional to `(d² − 1)⁴(d² − 2)`;
  the exact value is `d⁵(d − 1)⁴(d + 1)⁴(d² − 2)` (the brief's form), now a theorem.

**Not built:** step 2 (the Clifford law from confluence), step 5 (cited positivity for all
`N`, Jones 1983), step 7 (the Jones relation for Lagrangian projectors), the four-cell matrix.

## Path 2: the vacuum is the folded wall

**Proved** (`Bridges.Information.FoldedWall`, in the `VacuumWords` encoding):
- `bosonic_count`: 6 of the 15 Lagrangians are bosonic under `q ⊕ q`.
- `bosonic_products`: 4 of those are products: `⟨XI, IX⟩`, `⟨XI, IZ⟩`, `⟨ZI, IX⟩`, `⟨ZI, IZ⟩`.
- `graphOf_id`, `graphOf_swap`: the identity's graph is `⟨XX, ZZ⟩ = {0, 3, 12, 15}`; the swap
  `X ↔ Z` has graph `⟨XZ, ZX⟩ = {0, 6, 9, 15}`.
- `graphs_lagrangian`, `entangled_are_graphs`: the graphs of all 6 automorphisms of `K` are
  6 distinct Lagrangians, and they are exactly the 6 entangled ones. So an entangled joint fixed
  direction of two cells is the same thing as an invertible wall.
- `isometries`: the automorphisms keeping `q` are `{id, swap}`. `graph_bosonic_iff`: a graph is
  bosonic exactly for these two. `bosonic_entangled`: the bosonic entangled Lagrangians are
  exactly the two graphs.
- `vacua_are_graphs`: among the Lagrangians kept by both of `VacuumWords`' symmetries, the
  bosonic ones are exactly the two graphs. `exchange_invariant_bosonic`: the exchange `X ↔ Z`
  alone already picks them out. `product_vacuum_fermionic`: the third invariant one,
  `⟨YI, IY⟩`, is fermionic.

**Shortlist statement corrected:**
- "The swap-invariant bosonic ones are exactly the graphs of `id` and of the swap" is false if
  "swap" means the swap of the two cells. Witness (`cell_swap_invariant_bosonic`): that swap keeps
  4 bosonic Lagrangians: the two graphs and the two products `⟨XI, IX⟩ = {0, 1, 2, 3}` and
  `⟨ZI, IZ⟩ = {0, 4, 8, 12}`. The statement holds for the exchange `X ↔ Z` on every cell, and
  for both symmetries together. Both are proved.
- `lagrangians`, `bosonic`, `isProduct` exist under these names in `ManyCells`; `invariant` in
  `VacuumWords` is invariance under both symmetries.

**Not built:** the cited graph-Lagrangian / braided-autoequivalence correspondence; the `ℤ/4`
winding double (step 3); the overlap table (step 4); the cut reading and the 2295-Lagrangian
count on 4 cells (step 5); gauging (step 6).

## Path 3: the refinement table

**Proved** (`Bridges.RefinementTable`, `K = Cocycles.Z2xZ2.G`, `X = (0, 1)`, `Z = (1, 0)`):
- `chiB_eq_chi`: the commutator sign `a₁b₂ + a₂b₁` is `LadderSurface.chi` mod 2.
- `refine_is_refinement`, `refinements_all`: the quadratic refinements of `χ` are exactly the 4
  fixed by `q(X)`, `q(Z)`. `qWords_eq_qf`: the words' refinement is `OneFormSandwich.qf`.
- `beta_diag`, `beta_skew`: each refinement's extension uses the bilinear cocycle
  `a₁b₂ + q(X)a₂b₂ + q(Z)a₁b₁`, with diagonal `q` and skew part `χ`.
- `words_row`: `(D₄, +2, [⟨X⟩, ⟨Z⟩])`; `words_walls_eq`: these are
  `OneFormSandwich.quadLagr`. `cone_row`: `(Q₈, −2, [])`. `table_all`: the other two rows are
  `(D₄, +2, [⟨Z⟩, ⟨XZ⟩])` and `(D₄, +2, [⟨X⟩, ⟨XZ⟩])`.
- `differ_by_character`: `q_cone(a) = q_words(a) + a₁ + a₂`.
- `cone_lift_hom`, `cone_lift_injective`: `(s, a) ↦ (−1)^s F̂^{a₂} ĉ^{a₁}` is an injective
  homomorphism from the cone's extension into `ConeSign`'s signed blades: the cone's `Q₈` is the
  group of `ConeSign.quaternion_lift`.
- `s3_torsor`: the 6 automorphisms of `K` act simply transitively on the 6 pairs (refinement with
  Gauss sum `+2`, bosonic wall of it). `cone_fixed`: the cone's refinement is kept by all six.
- `extension_classes`: all 8 bilinear cocycles: `ℤ/2³`, three `ℤ/4 × ℤ/2`, three `D₄`, one `Q₈`,
  each named by commutativity and its number of elements of order 4 (`0, 4, 2, 6`).

**Shortlist statements changed:**
- `table` returns `(Option Ext, Gauss sum, walls)`; the group is named from computed invariants,
  not asserted.
- `differ_by_character` was written over `ℚ/ℤ` as `(a.1 + a.2)/2`; for refinements valued in
  `ℤ/2` it is `a₁ + a₂` mod 2.
- "Sp(2, F₂) ≅ S₃ acts simply transitively on the 6 pairs (even q, bosonic L)" holds as
  written (`s3_torsor`).
- The 8 classes of `H²(K; ℤ/2)` are represented by the 8 bilinear cocycles; that these are all
  the classes is standard and not proved here.

**Not built:** steps 2–7 (Joyal–Street and Sati–Schreiber citations, the two Drinfeld centres
with 22 simples, the anomaly as `4γ`, transgressions and spins, gapped boundaries of the `D₈`
bulk, the pentagonator).

## Path 4: one generator

**Proved** (`Forms.Generator`):
- `gen a b j = aX + bZ + jXZ` (`gen_matrix`); every traceless matrix is one (`gen_onto`).
- `helmholtz_cartan`: symmetric part `aX + bZ`, antisymmetric part `jXZ`,
  `A² = (a² + b² − j²)·I`. `gen_sq`.
- The three classes: `gen_exterior` (positive: two distinct ports), `gen_interior` (negative:
  no port), `gen_boundary` (zero, `A ≠ 0`: `A² = 0` and one double port),
  `gen_boundary_flow` (`(I + sA)(I + tA) = I + (s + t)A` when `A² = 0`), `gen_zero_iff`.
- `wick_flips`: `sq(iA) = −sq A` over `ℚ(i)`.
- `boost_ipi_square` (`(iZ)² = −I`), `boost_ipi_inverse` (`(−iZ)⁻¹ = iZ`),
  `boost_ipi_reflection` (`iZ · herm(t, x, y, z) · (−iZ)⁻¹ = herm(−t, x, y, −z)`),
  `boost_ipi_harmonic` (on ports `w ↦ −w`), `ipi_conj_XZ` (`g = [[1, i], [i/2, 1/2]]`,
  `det g = 1`, `g · XZ = iZ · g`, with its inverse).
- `real_slice_rotation`: on the real slice `Q ↦ g Q g†`, `iZ` gives `herm(t, −x, −y, z)`, a
  rotation by `π`. This is the shortlist's own boundary ("the reflection needs the second
  SL(2, ℂ) factor"), now a theorem.

**Shortlist statements changed:**
- `helmholtz_cartan` uses the repo's `M2` record and `Traceless` (`⟨b, a − j, a + j⟩`), with
  `symPart`/`antiPart` for `(A ± Aᵀ)/2`; it is a new module, not an edit of `Forms.Traceless`,
  whose guards are locked.
- The `iπ` statements are over `M2 GQ` from `Forms.Hermitian` (`herm`, `Zc`, `smulM`), not
  `Bridges.ModularCover`. `ipi_conj_XZ` is stated with an explicit `g` and its inverse instead
  of `∃ g : SL2 GQ` (the repo has no `SL2` type).
- `boost_ipi_harmonic` as written (`portAct iZ = fun w => −w`) holds projectively; the exact
  statement is `portAct iZ (u, w) = (i u, i (−w))`.

**Not built:** the trichotomy keyed on shadow divisibility (`FlowShadow`, `ReadingDivides`), the
PT dimer, Finster's causal Lagrangian, the antilinear `J`, and the cited positivity
(`BorchersHalfLine` and the others).

## Path 5: memory lives in non-invertible lines

**Proved** (`Bridges.ShadowLemma`):
- `sum_single`: a sum with at most one nonzero term is that term (any commutative ring).
- `shadow_mul_of_rowMonomial` (the Shadow Lemma, over `ℚ(i)`): if every row of `V` has at most
  one nonzero entry, then `|(VW)_ik|² = Σ_j |V_ij|²|W_jk|²` for every `W`. `normSq_mul`.
- `rowMonomial_mul`: such matrices are closed under product, so a process of monomial steps
  has a shadow that composes.
- `DG_ne_zero`, `defect_not_rowMonomial`: on every chain (`N ≥ 1`) the Kramers–Wannier defect
  `D` has every entry nonzero, so it is not row-monomial. With
  `DefectShadowAll.defect_shadow_indivisible`, the indivisibility needs the signed cross terms.
- `projector_sq`: `(1 + η)² = 2(1 + η)` on every chain, so `P = (1 + η)/2` is a projector;
  `projector_trace`: `tr(1 + η) = 2^N`, so `tr P = 2^{N−1}`. `cmp_lt`, `cmp_cmp`, `cmp_ne`:
  the complement is an involution with no fixed state.
- `DD_eq_projector`: `D · D` at `(s'', s)` is `2^N (1 + η)(s'', T s)`, i.e. `2^{N+1} P T`.

**Shortlist statements changed:**
- `absSq (V * W) = absSq V * absSq W` became an entrywise statement over `Nat`-indexed
  matrices of size `n` (`gmul`, `rmul`, `absSq`); the hypothesis is `RowMonomial n V`.
- `defect_partial_isometry_all` became `projector_sq` and `projector_trace`, stated without
  division as `(1 + η)² = 2(1 + η)` and `tr(1 + η) = 2^N` in the integer matrices of
  `Fusion.KramersWannier`.

**Not built:** the memory curve (rank `1 → 2^{N−1}`) with its engine certificates and null
controls; the Kraus-rank prediction on `Fusion.Rings`; the observer's three numbers.

## Closed routes

None of the five paths closed. The one refuted statement is the cell-swap reading of Path 2's
first step (witness above); the exchange reading of the same statement is proved, so it is
recorded here as a correction and not in `OPEN.md`.

## Next step

Path 1, step 7: the Jones relation `p_L p_L′ p_L = |A|⁻¹ p_L` for transverse Lagrangians, on the
two-cell words of `ManyCells`. It feeds Path 2's overlap table (step 4) and would put a map behind
`SignedWords.angle_matches_ty_number`.

## How this run went (for whoever picks it up)

- No draft bundle existed; everything above was written from `HANDOFF/BRIEF.md` and
  `HANDOFF/SHORTLIST.md` in this session.
- The work is in a worktree, `~/claude-science/obelisk-v6-wt/five-paths`, because a `lake
  build` left running in `~/claude-science/obelisk-v6` from an earlier terminal (about three
  hours old, no compiler under it) would have shared the build folder. That process was left
  alone.
- Nothing was pushed. The commits exist only on the local branch `five-paths` and in the bundle.
