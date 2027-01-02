# T5: waves on the lattice, what the outside can learn, and the cone's shape

**tracker #163.** Agent-written 2026-11-11 by `alpha-trion` (theorist check), a subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`. Nothing here is adopted, no record is changed, and no law of change is chosen. Every proposal at the end of a section is for the lead and for Will.

**What was read.** `brief.md` (this folder); `../20261111-structure-methods/FINDINGS.md` (whole), `review-A.md`, `review-B.md`, and the relevant parts of sweeps 1, 2, 4 and 5. Records C-040 to C-047, C-049, C-050 and C-051 and the Lean modules at `claude/session-e13cf057-20261111` = **`c2a9ea2e92ae182f13f659b474896ab0d7a53133`** (the main checkout is on that commit, so the built library matches the source read). Worktree HEAD `200810e2`. `theory/CURRENT-POSITION.md` line 27 read at both.

**C-051 already covers part of this group.** C-051 item 10 (`RecordSharpenings.lean`: `one_moment_not_enough`, `two_moments_determine`, `stackRead`, `stack_determines_iff`, `stack_static`) proves the trivial-kernel form of candidate 3 and its exact two-part example. I cite those and build on them (Cayley–Hamilton, rank, the static bound); I do not redo them. C-051 lists "signatures, rank statements, continuous insides" as not checked; those are here.

**Files.** Lean `lean/T5_WavesInsideCone.lean` (37 theorems, 614 lines; SHA-256 `684250f4…c148`); build log `lean/T5_WavesInsideCone.log`; exact checks `t5_checks.py` (SHA-256 `4296f10e…5072`).

**How to check.** `sh records/runs/20261111-theorist-check/leancheck.sh records/runs/20261111-theorist-check/lean/T5_WavesInsideCone.lean` (Lean 4.34.0, pinned Mathlib, the main checkout's built library read only; exit 0, no `error` line, one deprecation warning for `dif_pos`); `python3 -I records/runs/20261111-theorist-check/t5_checks.py` (prints `ALL T5 CHECKS PASS`). The file contains no `sorry`, `admit`, `native_decide` or `axiom`. Axiom report: all 37 declarations depend on exactly `[propext, Classical.choice, Quot.sound]`.

---

## 1. The lattice rule and the rectangle increment (C-043; FINDINGS §2 "C-043"; review-A finding 1)

**Picture.** Lay a field on a sheet of graph paper whose two directions are the two arms of the cast (straight down and straight across). The rule says: at every little square, the top-right corner equals top-left plus bottom-right minus bottom-left. Before: a field like "height times separation" (φ = i·j) breaks it at every square, because going up a row changes how steeply it climbs across. After: a field that is "a profile along one arm plus a profile along the other" (φ = i + j, or any F(i) + G(j)) keeps it. On the cone's own half-plane the graph paper is a triangle, not a whole sheet, and the question was whether the rule still forces the split there. It does, because every point of that triangle sees the triangle's top-right corner through a rectangle lying wholly inside the triangle. A sheet with a hole is different: there the rule can hold at every little square and the field still fail to split.

**1. Exact statement.**
(a) Whole grid ℤ²: for φ : ℤ × ℤ → ℝ, with rectInc(i, j, i′, j′) = φ(i′, j′) − φ(i′, j) − φ(i, j′) + φ(i, j): the lattice rule at every unit square ⇔ rectInc = 0 on every rectangle ⇔ ∃ F, G with φ(i, j) = F(i) + G(j).
(b) The product of the two one-step differences, (φ(i+1, j) − φ(i, j))·(φ(i, j+1) − φ(i, j)), is 1 at every unit square for φ = i + j, which obeys the rule.
(c) Domain of the module's equivalence: `latticeRule_iff_split` is on ℤ², `latticeRuleNat_iff_split` on the quadrant ℕ². Nothing in `WaveOnLattice.lean` is on the cone's own region (C-043's limits say so).
(d) The cone's own region. The slice grid of C-046 (`PlaceLattice.lean`, `SliceIx N`) has labels (i, j) with separation index i ≤ N, height index j < N, and N ≤ i + j (on or outside the cone). Its two grid directions are separation and height, which are C-043's two arms ("straight across" and "straight down"). On this region R_N: the rule on every unit square whose four corners lie in R_N ⇔ φ = F(i) + G(j) on R_N, and then φ(i, j) = φ(i, N−1) + φ(N, j) − φ(N, N−1): the top row (height (N−1)/N) and the outer column (separation 1) fix the field.
(e) The region matters: on the 3 × 3 grid of points with the centre removed, no unit square lies in the region, so the rule holds vacuously, yet the indicator of a corner does not split.

**2. Verdict.** TRUE WITH CORRECTION, as review-A finding 1 already corrected: only the rectangle increment (the mixed feature) is what the rule sets to zero; the product of differences does not vanish. FINDINGS' corrected text is right. NEW: the equivalence holds on the slice grid's own region (d); this sharpens C-043's "Not proved: the wave law on the cone's own region". The signature vocabulary itself (that this is S6's first-level mixed feature) rests on sweep 4's reading of a source I did not open and is not checked here; the mathematics does not need it.

**3. Proof.** (a) Rule ⇔ split is `latticeRule_iff_split`; split ⇒ every rectInc = 0 by expanding; every rectInc = 0 ⇒ the rule (unit rectangles). (d) A column strip of unit squares inside the region telescopes to a zero strip increment (induction on its height); strips side by side telescope to a zero rectangle increment (induction on width). R_N is an up-set below the corner (N, N−1): if (i, j) ∈ R_N then every point of the rectangle [i, N] × [j, N−1] has index sum ≥ i + j ≥ N, so every unit square of that rectangle lies in R_N. The rectangle increment between (i, j) and (N, N−1) is therefore zero, which is the displayed formula; F(i) = φ(i, N−1), G(j) = φ(N, j) − φ(N, N−1). Converse by expanding. Two points of R_N lie in no unit square, (N, 0) and (1, N−1); they are alone in their row (resp. column), so they impose nothing and the split still holds. (e) Any split gives e₀₀ − e₀₁ + e₂₁ − e₂₀ = 0, while the indicator gives 1.
Lean: `latticeRule_iff_unit_rectInc`, `lattice_three_way`, `sum_field_rule_and_product`, `strip_inc`, `rect_inc`, `slice_explicit`, `slice_rule_iff_split`, `sliceIx_split` (the same on the type `SliceIx N` itself, via an ADDED zero extension), `ring_counterexample`.

**4. Exact check.** `t5_checks.py` 1a to 1f (N = 6; the two lonely points are found to be exactly (1, 5) and (6, 0)).

**5. For the record.** C-043's limit line could read: "Proved on the whole grid, the quadrant, and the slice grid's own region (rule on every contained unit square ⇔ split; the top row and the outer column fix the field there). On a region with a hole the rule does not imply the split." A caution for any future lattice that rings the axis: the slice grids of different directions do not form one rectangular grid, and a ring of places is exactly the case (e) warns about. FINDINGS' sentence "computing this feature is computing the lattice rule itself" stands.

## 2. Rank statements (C-043 with C-046; FINDINGS §2 "The same rule as a rank statement"; sweep 5 §B2)

**Picture.** Write the field's values as a table, rows by separation and columns by height. "Down profile plus across profile" means every row is the same row shifted up or down by a constant. Before: a table of "row number times column number" also looks simple (it is one pattern scaled), yet its rows are not shifts of each other. After the collecting law acts on a split field, the settled amounts e^{β(F(i)+G(j))} form a table whose rows are the same row scaled, not shifted: rank one.

**1. Exact statement.**
(a) For F : Fin m → ℝ, G : Fin n → ℝ the table [F(i) + G(j)] has rank ≤ 2. On a rectangle with a corner 0, the table is additive ⇔ every doubly-centred entry M(i, j) − M(i, 0) − M(0, j) + M(0, 0) is zero (no interaction term). Rank ≤ 2 is necessary, not sufficient: [i·j] on 3 × 3 has rank 1 and is not additive.
(b) If Φ(i, j) = F(i) + G(j) on Fin (m+1) × Fin (n+1), then `collectProfile β Φ` as a table equals the outer product of (e^{βF(i)}) and (e^{βG(j)}) and has rank exactly 1.
(c) A positive table has every 2 × 2 minor zero ⇔ its log is a split field; a positive table of rank ≤ 1 has split log (rank ≤ 1 forces every 2 × 2 minor to vanish).
(d) On the slice region, where a ragged table has no rank: a positive u on R_N has every unit-square 2 × 2 minor inside R_N zero, u(i+1, j+1)·u(i, j) = u(i+1, j)·u(i, j+1), ⇔ log u splits on R_N. That is the replacement test.

**2. Verdict.** (a) TRUE WITH CORRECTION: sweep 5's "its rank is at most 2" is only necessary; the exact statement is "no interaction term". (b) TRUE AS STATED for `collectProfile`, with two conditions the sweep states loosely: that the settled pattern is proportional to `collectProfile` is C-046's theorem under its own hypotheses (connected links, the collecting law), and that the field read at the places splits is the lattice rule holding for the field; neither is on file as a fact about the theory. "Rank-one table in each direction" is ill-defined on the slice grid, which is triangular; (d) is the correct form. (c) TRUE.

**3. Proof.** (a) [F(i) + G(j)] = P·Q with P = [F(i), 1] (m × 2) and Q = [1; G(j)] (2 × n), so rank ≤ rank P ≤ 2. (b) e^{β(F+G)} = e^{βF}e^{βG}; outer products have rank ≤ 1; the (0, 0) entry is positive, so rank ≥ 1 (a non-zero 1 × 1 submatrix is invertible). (c) rank ≤ 1 and a non-zero 2 × 2 minor would give an invertible 2 × 2 submatrix of rank 2. Minors zero ⇒ u(i, j)u(0, 0) = u(i, 0)u(0, j) ⇒ log split; conversely expand. (d) For positive entries the unit-square minor vanishes exactly when log u obeys the lattice rule at that square; apply §1(d).
Lean: `split_rank_le_two`, `split_iff_no_interaction`, `rank_le_two_not_split`, `one_le_rank_of_ne`, `minor_zero_of_rank_le_one`, `collect_rank_one`, `pos_minors_iff_log_split`, `pos_rank_one_log_split`, `slice_minors_iff_log_split`.

**4. Exact check.** 2a to 2c.

**5. For the record.** The test sweep 5 calls P-B2-1 ("share of the leading singular value near 1") applies only on a full rectangle of places. On the slice grid the exact test is: every unit-square ratio u(i+1, j+1)u(i, j) / (u(i+1, j)u(i, j+1)) equals 1. A failure rejects the pair "split field plus collecting law, settled" without saying which part fails. FINDINGS §6's row "the settled pattern is a rank-one table in each direction" should be replaced by that form.

## 3. More than one snapshot (C-047; FINDINGS §2 "More than one snapshot"; review-A finding 7)

**Picture.** One gauge reads the sum of two hidden parts. Before: if the parts never change, (1, 0) and (0, 1) read alike for ever. After: if one part is known to double each step, the second reading tells them apart. And a third, fourth, hundredth reading never adds anything a second one could not, once there are as many readings as hidden parts.

**1. Exact statement.** V finite-dimensional real (dim V = N), W real, C : V → W linear (the readings), A : V → V linear (a known law), stackRead C A n : z ↦ (C z, C A z, …, C A^{n−1} z) (C-051's `stackRead`).
(a) stackRead C A n is injective ⇔ only z = 0 reads zero at all n moments (C-051 `stack_determines_iff`) ⇔ the stack's range has dimension N (rank N).
(b) Cayley–Hamilton: if C A^k z = 0 for all k < N then C A^t z = 0 for every t. Hence: the first N moments determine z ⇔ readings at all moments do; and if any number n of moments determines z, the first N do.
(c) A = identity: stackRead C 1 n is injective ⇔ C is (C-051 `stack_static`), so if dim W < dim V no number of moments determines z (this is C-047 item 2, `exists_hidden`, in this form).
(d) Example, N = 2, M = 1: C = (1, 1), A = diag(1, 2) (C-051 `two_moments_determine`); the same C with A = I fails (C-051 `one_moment_not_enough` with (c)).

**2. Verdict.** TRUE AS STATED in FINDINGS' corrected form. Sharpened: N moments always suffice when anything does (b). No record gives the inside a known linear law of change; the statement applies only once one is declared (review-A finding 7; C-045's store law is non-linear and concerns hardness, not C-047's weights).

**3. Proof.** (a) Rank–nullity: dim range + dim ker = N, and injective ⇔ ker = 0. (b) Let χ be A's characteristic polynomial, monic of degree N. Divide: X^t = q·χ + r with deg r < N. By Cayley–Hamilton χ(A) = 0, so A^t = r(A) = Σ_{k<N} r_k A^k and C A^t z = Σ r_k C A^k z = 0. (N = 0 is trivial.) (c) Injective C forces dim V ≤ dim W.
Lean: `later_moments_add_nothing` (uses Mathlib's `LinearMap.aeval_self_charpoly`), `first_dim_moments_iff`, `stack_n_implies_dim`, `injective_iff_finrank_range`, `stack_injective_iff_rank`, `static_not_determined`; the matrix form of the rank is Mathlib's definition (`Matrix.rank` is the dimension of the range), so "rank of [C; CA; …]" is the dimension of the range of `stackRead` up to the reindexing of rows.

**4. Exact check.** 3a to 3d, including a shift law on three parts: read at the end the law fills, ranks are 1, 2, 3, 3, 3, 3 (growth stops at N = 3, as (b) says); read at the end the law empties, rank stays 1.

**5. For the record.** C-047's limit line could add: "and readings at more than as many moments as the inside has parts add nothing (Cayley–Hamilton)". Still: no record supplies the law.

## 4. What the ledger shows (C-040; FINDINGS §2 "What the ledger shows"; review-A finding 6)

**Picture.** A bank with tills at the places and vaults under the surface. Watching the tills and the front door (supply) does not tell you what is in the vaults, unless you also know every leak, including leaks from the vaults themselves and from the pipes between tills and vaults. Know all of those and the vaults' total follows; which vault holds what is a further question.

**1. Exact statement.** `SurfaceBook.book_balance` is a statement about rates at one moment: under the surface line, totalRate = totalSupply − losses, with losses = lostIn + lostOut + Σ lossPlace + Σ lossStore. A `Run` has HasDerivAt for every place amount u and store σ. Integrated form: if Ps, Ls are functions whose rates are the total supply and the total losses, with Ps(0) = Ls(0) = 0, and the surface line holds at all times, then for every t
Σ_s σ(t, s) = (Σ_x u(0, x) + Σ_s σ(0, s)) − Σ_x u(t, x) + Ps(t) − Ls(t).
Which are readings at places: the places' amounts u(t, x), and the supply where it enters at places. Not readings at places: the starting store total, the stores' own dissipation `lossStore`, and the medium's losses `lostIn`, `lostOut` (lossPlace is at places, but is a dissipation, not an amount; whether it is recorded is an application's matter).

**2. Verdict.** TRUE WITH CORRECTION, the correction being review-A finding 6's, which FINDINGS has applied. The stores' total is known from outside only if the non-place quantities above are known too.

**3. Proof.** The derivative of total − Ps + Ls is zero everywhere (`Run.total_rate` and the hypotheses), so it is constant; evaluate at 0. Lean: `stores_total`. (The module states a derivative statement, so the integrated identity is proved with cumulative functions given by their rates rather than as integrals; that avoids an integrability hypothesis and says the same.)

**The split among patches: an example only.** Not claimed either way in general. Under the through-space coupling C-047 applies (with fewer reading places than inside points the split is hidden). Under the surface coupling it was not worked out in any record. A small exact example, on paper, under an added law that no record contains: two patches, one place, constant cast c, patch s receiving share a_s and returning share b_s of what it sends back, and the share sent back equal to the store (an illustrative choice), with a store law linear in the store under fixed light (C-045 item 1's form, so deviations from rest decay at rate μ_s = κ a_s c + λ). Then the return at the place, less its resting value, is c(k₁e₁(0)e^{−μ₁t} + k₂e₂(0)e^{−μ₂t}) with k_s = a_s b_s. If k₁, k₂ ≠ 0 and μ₁ ≠ μ₂, its value and slope at t = 0 determine e₁(0), e₂(0) (determinant k₁k₂(μ₁ − μ₂) ≠ 0): the split is readable. If the patches are alike (k₁ = k₂, μ₁ = μ₂), only the sum is: swapping the two stores changes nothing at the place. So under the surface coupling the answer depends on whether the patches differ; this is an example, not a result about the theory. Checks 4a, 4b.

**5. For the record.** C-040's text, or the FINDINGS line, could carry the integrated identity with the list of what must be known; the patch split should stay "not worked out" under the surface coupling.

## 5. Kernel properties and recovery of the inside (C-047; FINDINGS §2 "Its positive kernel means positive values"; review-A finding 3; sweep 2 §1.3)

**Picture.** Two lamps inside a frosted cone, positions known, brightness unknown; two light meters outside. Before: put both meters in the upright plane that is a mirror between the lamps, and each meter is the same distance from both lamps, so "left lamp brighter, right lamp dimmer by the same amount" reads exactly like no change. After: move the lamps onto the axis at different heights and put the meters at different heights, and each meter sees the two lamps at different distances; the two readings now fix both brightnesses.

**1. Exact statements.**
(a) What `FieldReadings.lean` assumes: `reading_pos` and `hidden_has_both_signs` assume only ∀ s ≥ 0, 0 < k(s) (positive values), for `sepKernel k` (a function of Euclidean separation). `exists_hidden` assumes nothing about the kernel. `mirror_reads_same` assumes only that the kernel is a function of separation. No positive definiteness anywhere.
(b) With inside positions q_1..q_n known and readings at places p_1..p_m: the readings determine the weights ⇔ the m × n table κ(|p_a − q_b|) has rank n. Example where it holds, with the module's profile 1/(1+s²): q = axis at heights 0 and 1/2; p at separation 2 from the axis at heights 0 and 1/2; table [[1/5, 4/21], [4/21, 1/5]], determinant 41/11025. Example where it fails: q₀ and its mirror image across the slice's upright plane, any places in that plane, any kernel of separation: two equal columns, (1, −1) hidden, rank ≠ 2.
(c) Continuous insides. Harmonic profile 1/s in three dimensions: a uniform ball of total weight M (for instance radius 2/5 centred on the axis at height 2/5, which fits in the cone) and a point of weight M at its centre give the same field everywhere outside the ball, hence at every place (Newton's shell theorem). Gaussian e^{−s²}: a compactly supported finite inside is determined by its field on any open set of places. The module's profile 1/(1+s²) is not harmonic; it is in the second class if its three-dimensional Fourier transform is positive everywhere (recalled as ∝ e^{−|ω|}/|ω|).

**2. Verdict.** (a) TRUE AS STATED (FINDINGS' corrected wording). (b) The rank condition: TRUE AS STATED, proved. The examples: TRUE, proved. "Almost every choice of places works" (sweep 2's sketch): NOT CHECKABLE HERE in general; see below. (c) Harmonic example: TRUE, classical, cited, not reproved. Gaussian uniqueness: NOT CHECKABLE HERE. The module's profile: NOT CHECKABLE HERE, rests on a recalled transform.

**3. Proof.** (b) The readings are the table times the weight vector (`reads_eq_mulVec`); determination is injectivity, which is rank n (§3(a)). The holding example is computed exactly in Lean; the failing one uses the module's own `sepSq_mirror` and `mirrorPt_fixed`.
"Almost every": for the profile 1/(1+s²) the determinant of an n × n table is a rational function of the place coordinates with nowhere-vanishing denominators, so if it is non-zero for one configuration of places anywhere in space, its zero set is a proper algebraic set, which has empty interior and measure zero; then almost every choice of n places outside the cone works. What is missing is that one configuration for general n. Putting the places at the inside points gives the Gram table, which is non-singular if the profile is strictly positive definite on ℝ³; that rests on the recalled Fourier transform and Bochner's theorem. For n = 2 it is elementary (the Gram determinant is 1 − k(d)² > 0 for d > 0), and the Lean example exhibits an outside configuration directly.
Gaussian: the field of a compactly supported finite measure is real-analytic, so readings on an open set fix it everywhere; its Fourier transform is the measure's transform times a Gaussian, positive everywhere; Fourier uniqueness for finite measures then fixes the measure. Each step is a standard theorem I have not reproved (identity theorem for real-analytic functions; convolution theorem; uniqueness of Fourier–Stieltjes transforms). For 1/(1+s²), which is not integrable on ℝ³, the same argument needs the transform in the L² or distributional sense as well as the recalled formula.
Lean: `kernelMatrix` (ADDED), `reads_eq_mulVec`, `weights_determined_iff_rank`, `mirror_pair_fails`, `two_point_example`.

**4. Exact check.** 5a to 5d.

**5. For the record.** C-047's "Not proved: that the weights can be recovered when there are enough well-placed readings" can be sharpened to: "With positions known, recovery holds exactly when the place-to-point table has rank n (proved); for two points, well-placed outside places exist (proved, example); for n points it holds for almost every choice of n places if the profile is strictly positive definite (recalled for 1/(1+s²), not proved here)." Stability is untouched (C-051's caution stands).

## 6. The cone's own topology (C-041; FINDINGS §2 "Topology"; review-B finding 1)

**Picture.** The cells fill a thick round collar outside the cone, from the ground up to just below the apex's height. A string looped once round the axis inside that collar cannot be pulled off: to shrink it you would have to pass it through the cone or over the apex, and neither belongs to the cells. Before (the sweep's other branch): if the apex were a place, the slice at the apex's height would be a whole plane and the loop could slide up and shrink there. After: the approved text rules that out, so there is exactly one such loop and no other holes.

**1. Exact statement.** The theory's definitions: `MoveKinds.IsCell P := P.Outside ∧ P.height < 1`, `Place.Outside P := 1 − h ≤ r ∧ ¬(h = 1 ∧ r = 0)`, with h ∈ [0, 1] and r ≥ 0 from `Place`. So the cell domain is R = {0 ≤ h < 1, r ≥ 1 − h}, surface included, h = 0 included, axis distance unbounded, any direction. In place coordinates it is the product of the circle of directions with Q = {(h, r) : 0 ≤ h < 1, 1 − h ≤ r}. As a subset of ℝ³ (via `toPoint`), R deformation-retracts onto the circle {r = 1, h = 0}; so it has the homotopy type of a circle: first Betti number 1, all higher Betti numbers 0.
Approved text, `theory/CURRENT-POSITION.md` line 27, exactly: "expressions may sit exactly on the surface, except at the apex, which is A itself and reserved for A. [S49] A cell is never level with A: an off-axis point at height 1 is not an occupant of A's space (Will, 2026-10-22: "In theory, sliding straight out would constitute another A altogether", clarified "Wait I thought you meant level with A"). The cell domain is height < 1. This is an exclusion from the occupant domain, not a relation from an occupant to an Axiom. [W-020]"

**2. Verdict.** TRUE AS STATED in FINDINGS' corrected form (review-B finding 1).

**3. Proof (paper, complete).** No cell is on the axis: r ≥ 1 − h > 0. So polar coordinates (θ, r, h) are a homeomorphism from R to S¹ × Q (R lies in the punctured-axis region where polar coordinates are a homeomorphism onto S¹ × (0, ∞) × ℝ). Q is convex: it is cut out by h ≥ 0, h < 1, r + h ≥ 1. The straight-line homotopy H_s(h, r) = ((1 − s)h, (1 − s)r + s), s ∈ [0, 1], keeps Q in Q (h′ = (1−s)h ∈ [0, h] ⊂ [0, 1); r′ + h′ = (1−s)(r+h) + s ≥ 1), is the identity at s = 0 and sends all of Q to (0, 1) at s = 1, and fixes (0, 1). With θ kept, it is a strong deformation retraction of R onto the unit circle at height 0, which is in R (it lies on the surface, which the domain includes; if the surface were excluded, the target (0, 2) works the same way). S¹ has b₁ = 1 and no higher homology. Even if places at height 1 were admitted, the apex (h = 1, r = 0) is excluded, the top slice is a punctured plane, and b₁ is still 1.
Lean: `isCell_iff` (the product description, from the theory's own definitions), `cell_off_axis` (‖(toPoint P).1‖ > 0 for every cell, using the module's `axisDist_pos_of_outside`; so (x, y, h) ↦ (x, y) maps cells into the punctured plane), `Q_convex`, `deform_stays`, `deform_ends`, `base_circle_in_Q`. Not in Lean: continuity and the homeomorphism R ≅ S¹ × Q (`Place` carries no topology, and Mathlib's `polarCoord` is a partial homeomorphism off a ray, not on the whole punctured plane), and the homotopy type of S¹ itself (b₁ = 1). The pinned Mathlib has covering-map lifting (`Topology/Homotopy/Lifting.lean`) but I found no ready statement that the circle or punctured plane is not simply connected; a full Lean proof would need that, or a homology computation, plus the polar homeomorphism.

**4. Exact check.** 6a (the deformation stays in Q on a rational grid of points and times).

**5. For the record.** C-041 could state: "The cell domain is a circle of directions times a convex region of (height, axis distance); it retracts onto a circle round the axis, so it has one loop that cannot be shrunk and no other holes (paper proof; the product form and the retraction formulas in Lean). This follows from the approved exclusion of the apex and of height 1." Whether a current can run round the loop depends only on whether places are linked across directions, which no record has (FINDINGS' wording is right).

## 7. The lattice rule is not a curvature condition (sweep 6's warning; FINDINGS §2)

**Picture.** Walk round any little square of the graph paper adding up the changes of a field as you go: you always come back to where you started, so the total is zero for every field whatsoever. That says nothing. The lattice rule is a different demand: that the climb along one side equals the climb along the opposite side.

**1. Exact statement.** For any φ : ℤ² → ℝ, the sum of its differences round every unit square is 0. φ = i·j has all loop sums 0 and violates the lattice rule (its rectangle increment is 1 on every unit square).
**2. Verdict.** TRUE AS STATED. **3. Proof.** The loop sum telescopes (ring identity). Lean: `loop_sum_zero`, `product_violates_rule`. **4.** Checks 7a, 7b. **5.** FINDINGS' warning stands; C-050's curvature concerns rates on links, not differences of a scalar, and the lattice rule concerns the mixed second difference.

---

## Summary

| Candidate | Verdict | On paper | In Lean (theorem) | Not proved |
|---|---|---|---|---|
| 1 Lattice rule ⇔ rectangle increment ⇔ split (ℤ²); product of differences | TRUE WITH CORRECTION (review-A 1, applied) | yes | `lattice_three_way`, `latticeRule_iff_unit_rectInc`, `sum_field_rule_and_product` | the signature-feature vocabulary (source not opened) |
| 1 On the slice grid's own region | TRUE (new) | yes | `slice_rule_iff_split`, `slice_explicit`, `sliceIx_split` | — |
| 1 Region with a hole | rule does not imply split | yes | `ring_counterexample` | — |
| 2a Split table rank ≤ 2; no interaction | TRUE WITH CORRECTION (rank ≤ 2 necessary only) | yes | `split_rank_le_two`, `split_iff_no_interaction`, `rank_le_two_not_split` | — |
| 2b Collecting profile of a split field is rank one | TRUE (conditional on C-046's settled form and a split field) | yes | `collect_rank_one` | — |
| 2c Positive rank one ⇔ split log; triangle replacement | TRUE | yes | `pos_minors_iff_log_split`, `pos_rank_one_log_split`, `minor_zero_of_rank_le_one`, `slice_minors_iff_log_split` | — |
| 3 Observability, rank, Cayley–Hamilton, A = I | TRUE | yes | `later_moments_add_nothing`, `first_dim_moments_iff`, `stack_n_implies_dim`, `stack_injective_iff_rank`, `static_not_determined`; C-051's `stack_determines_iff`, `stack_static`, `two_moments_determine` | — |
| 4 Integrated ledger identity | TRUE WITH CORRECTION (review-A 6, applied) | yes | `stores_total` | patch split under surface coupling (example only, paper) |
| 5a What FieldReadings assumes | TRUE | — | (read) | — |
| 5b Recovery ⇔ rank n; examples | TRUE | yes | `weights_determined_iff_rank`, `two_point_example`, `mirror_pair_fails` | "almost every choice": NOT CHECKABLE HERE for general n |
| 5c Harmonic non-uniqueness | TRUE (classical) | cited | — | Newton's shell theorem not reproved |
| 5c Gaussian and 1/(1+s²) uniqueness | NOT CHECKABLE HERE | sketch | — | analyticity, Fourier uniqueness, recalled transform |
| 6 Cell domain ≃ circle, b₁ = 1 | TRUE | yes | `isCell_iff`, `cell_off_axis`, `Q_convex`, `deform_stays`, `deform_ends`, `base_circle_in_Q` | homeomorphism and π₁/homology of S¹ in Lean |
| 7 Not a curvature condition | TRUE | yes | `loop_sum_zero`, `product_violates_rule` | — |

## Statements in FINDINGS.md that are false or need correction (this group)

1. §2 C-043 "The same rule as a rank statement … the settled pattern is a rank-one table in each direction": on the slice grid the table is triangular and has no rank; the exact form is the unit-square minor test (§2(d)). Sweep 5's "rank at most 2" is necessary, not equivalent; "no interaction term" is the exact statement. §6 row "C-043 with C-046" inherits this.
2. §2 C-043 first bullet, "the Lean equivalence is proved on the whole grid and on a quadrant, not on the cone's own region": still true of the record's Lean; it is now proved here on the slice grid's region (candidate, outside the theory tree).
3. §2 C-047 "Its positive kernel …": "for profiles of another kind, such as the bell-shaped one and, on a recalled property, the module's own, it is determined in exact arithmetic": this is a sketch resting on cited theorems and a recalled transform, not a result; it should say so.
4. Sweep 2's "almost every choice of n outside places determines the n weights" is not proved for general n (it needs strict positive definiteness); FINDINGS does not repeat it, and should not without that condition.
5. Already corrected in FINDINGS and confirmed here: review-A findings 1, 3, 6, 7 and review-B finding 1.

## What I did not check

- The signature theory (S6) and any source paper; no web was used.
- The many-place and continuous-time forms of anything here; no law of change is chosen.
- Positive definiteness of 1/(1+s²) on ℝ³, Fourier uniqueness, analyticity, Newton's shell theorem: cited or recalled.
- Topology in Lean beyond the product description, the convexity and the retraction formulas.
- The C-040/C-045 patch-split example is on paper only, under an added law no record contains.
- C-044, C-045, C-046 items outside this group.

## Limits respected

Nothing here is read as activation or given as its measure. No law of change is chosen; the store law in §4's example and the profiles in §5 are illustrations. Nothing is built on a pairing or an angle taken from A. No result about another system is offered as evidence about the theory. Nothing was committed, nothing written under `theory/`, no `lake` run, no download.
