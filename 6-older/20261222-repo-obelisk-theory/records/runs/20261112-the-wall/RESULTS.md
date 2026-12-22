# Results: the 45° wall, where the two arms are tied, and the fold (tracker #188)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream (not yet run). Brief: `records/runs/20261112-the-wall/brief.md`. Module: `theory/proofs/lean/Obelisk/TheWall.lean` (outside the core build). Axiom report: `theory/proofs/lean/check/TheWallAxioms.lean`. Logs: `build.log`, `axioms.log` beside this file. Nothing is committed.

**Standing.** ADDED candidate encoding, adopts nothing. The flow laws and the half-cell convention are encodings; nothing here chooses a law. Statement 6 bears on whether arrivals add, which is the theory owner's open item; it is a consequence under stated hypotheses, not an answer, and nothing here says arrivals add. Nothing is read as, or measures, activation. No meaning is proposed for the 45° angle, for A, or for any held item. The short-time sheet formula (hand-off D6) and the bulk equation (D4) are not stated. No carrier (`CURRENT-POSITION`, `CLAIMS`, `APPROVALS`, `RULES`) is touched; no existing file is edited.

## The picture first

Take the full square of places, n cells down by n cells across, and a pattern that is a product: a profile down times a profile across, the two arms independent. Let it flow by the records' law, every link at once. On the full square each row is as long as every other, so (C-071) the pattern stays a product to first order; the rate at which its logarithm changes at a place is a down part plus an across part, and every little square sees nothing.

Now cut along the diagonal and keep the lower triangle, the cone's region. A place strictly below the diagonal keeps all four of its links, so nothing changes there: the rate of the logarithm is still the same down part plus the same across part (`ell_off`, compared with the full square in `netFlow_rect_prod`). A place on the diagonal, a surface place, has lost two links: the one coming in from the place above it in its column, and the one coming in from the place to its right in its row. What those two links would have carried in, net, is a definite number `Q_k` (`Qw`). The surface place is short by exactly that (`netFlow_prod_surf`). So after the cut the little squares off the diagonal still see nothing, and the little square that touches the diagonal at cell k sees exactly `−Q_k / u(k, k)` (`sqDiff_ell_deep`, `sqDiff_ell_wall`). Before the cut: no dependence between the arms anywhere. After: dependence is written at the surface row first, in proportion to what was turned back, and nowhere else at first order. The surviving shape changes only along the cut.

The same cut is all the row totals hear. A row total moves by what crosses between neighbouring rows; on the triangle every place of row k has a link to row k + 1, but of row k + 1 only the places that are not on the diagonal have a link back. So the down readings move by a fixed combination of neighbouring down readings plus the surface amounts, nothing else (`dn_rate`, `ac_rate`), and a pattern with zero readings and nothing on the surface keeps zero readings (`valve`).

The one exception: if the surface places count half and the rule is the same read along rows as along columns, the triangle is exactly half of a square that is the same on both sides of its diagonal. Unfold the pattern (diagonal places stay, every other place is split evenly between itself and its mirror image) and the triangle's law becomes the square's law (`fold_flowStep`). Then nothing ever needed to cross the cut, and the added arrivals, which are the square's row totals, move by a one-line law of their own (`addArr_flowStep`). With whole cells, or with two different profiles, that one-line law fails (`wholeCells_not_law`, `twoProfiles_not_law`).

## Setting and conventions (exact)

- **Places.** `ConeSwitch.Place n`: pairs (down cell d, across cell a) with a ≤ d < n (C-057). The hand-off's (ac, dn) is (a + 1, d + 1) and its N is n. Surface place of cell k: `LandingKernel.dg k`, d = a = k.
- **Links.** `LandingKernel.DownLink` (d, a) → (d + 1, a) (the hand-off's "across-link" dn → dn + 1) and `LandingKernel.AcLink` (d, a) → (d, a + 1) (the hand-off's "down-link" ac → ac + 1).
- **Law.** `DriftDiffusion.netFlow` / `flowStep` with rates `wallRate pD qD pA qA` = `RectangleSplit.coneRate (nbRate pD qD) (nbRate pA qA)`: rate `pD d` from down cell d to d + 1 and `qD d` back; `pA a` from across cell a to a + 1 and `qA a` back. Each rate depends only on the index that moves along its link. Every place is a whole cell. Mapping to the hand-off: pD d = kA(d + 1), qD d = 1/kA(d + 1), pA a = kB(a + 1), qA a = 1/kB(a + 1). Unless a hypothesis says otherwise, every theorem holds for **any real** rates (no positivity, no balance kA·(1/kA)).
- **Unit squares.** `LandingKernel.sq w` for w = (a, b), b ≤ a ≤ n − 3: corners (a+1, b+1), (a+2, b+1), (a+2, b), (a+1, b) with signs +, −, +, −. A wall square is one with b = a (its first corner is the surface place of cell k = a + 1, so 1 ≤ k ≤ n − 2). Its sign pattern is exactly the hand-off's ln[u(k,k)·u(k−1,k+1)/(u(k,k+1)·u(k−1,k))] in (ac, dn).
- **Half cells (statement 5).** `halfRate p q x y = wallRate p q p q x y / coneA x`: the rate out of a place is the whole-cell rate divided by C-057's area weight (`ConeSwitch.coneA`: one below the surface row, one half on it). So a surface place sends along each of its two links, the down link out of (k, k) and the across link from (k, k) back to (k, k − 1), at twice the rate; this is exactly K3's `m = 2` (checked against `wall_check.py` part K3) and answers the hand-off's question about D1 against `ConeSwitch.lean`: the half-cell convention is the area weighting.
- **Fold.** `fold v (i, j) = v(pl i j)` if i = j and `v(pl i j)/2` otherwise (`ConeFolds.pl i j` = (max, min)); equivalently `v / (2·coneA)` read at (max, min) (`fold_eq`). This is K3's U.
- **Added arrivals.** `LandingKernel.addArr (1/2) v k` = ½·(down reading) + ½·(across reading); a surface place lands whole (C-069 item 5).

## Statements, in the brief's priority order

### 3. What the wall writes, at first order: **true** (more general than stated)

For any real rates and any f, g : ℕ → ℝ, with the product `prodP f g` = f(d)·g(a) and ℓ = (rate of change)/u (`ell`):

- `ell_off`: at a place with a < d, if f(d) ≠ 0 and g(a) ≠ 0, then ℓ = α(d) + β(a), where α, β are the full rectangle's (`alpha`, `beta`); `netFlow_rect_prod` shows the full n × n rectangle with the same rates has rate `Frect` = f g (α + β) at every place (`Frect_eq`).
- `ell_surf`: at a surface place (k, k), if f(k), g(k) ≠ 0, then ℓ = α(k) + β(k) − Q_k/(f(k)g(k)), with
  Q_k = [k > 0]·(pD(k−1)·f(k−1)·g(k) − qD(k−1)·f(k)·g(k)) + [k + 1 < n]·(qA(k)·f(k)·g(k+1) − pA(k)·f(k)·g(k)) (`Qw`),
  the net amount the two cut links (k−1, k) → (k, k) and (k, k+1) → (k, k) would have carried in. In the hand-off's notation this is D5's Q_k exactly (the sign of its second bracket included).
- `sqDiff_ell_deep`: if f and g are nonzero at every cell below n, the unit-square difference of ℓ is 0 at every square with b < a.
- `sqDiff_ell_wall`: same hypothesis; at the wall square of cell k = a + 1 it is −Q_k/(f(k)·g(k)) = −Q_k/u(k, k).
- `hasDerivAt_logSq`: for **any** pattern u nonzero at the four corners of a square, the derivative at step size zero of τ ↦ (square difference of log of `flowStep τ R u`) is the square difference of ℓ. Any rates R.
- Hypotheses in plain words: the factors are nonzero (positivity is not needed, only for reading log as a real logarithm of a positive amount); no hypothesis on the rates.

### 4. Reciprocity for one explicit product: **true** as stated, at every wall square

Every rate one, u = (d + 1)(n − a) (`fRec`, `gRec`; C-073's reply to a level pattern in its coordinates (i + 1)(n − j)).
- `Qw_rec`: Q_k = −(n + 1) for 0 < k and k + 1 < n.
- `recip_wall`: at the wall square of cell k = a + 1, the rate is (n + 1)/((k + 1)(n − k)). (Hand-off D7's (N + 1)/(k(N − k + 1)) in its 1-based coordinates.)
- `recip_deep`: zero at every square with b < a.
- `recip_product`: rate × u(k, k) = n + 1 at every wall square.
- Hypotheses: none beyond the setting. "Every cell" means every cell with a wall square, 1 ≤ k ≤ n − 2: there is no little square touching the surface at cells 0 or n − 1 (and Q_0 = −1, not −(n + 1)).

### 1. The readings hear only the surface row: **true**

`dn_rate` (A7 in these coordinates), for any rates and any pattern e, at every cell k:
d/dt Dn(k) = [k > 0]·(pD(k−1)·Dn(k−1) − qD(k−1)·(Dn(k) − e(k, k))) + qD(k)·(Dn(k+1) − e(k+1, k+1)) − [k + 1 < n]·pD(k)·Dn(k),
with readings and surface amounts past the last cell read as zero (`DnN`, `zext`). The across rates do not enter.
`ac_rate` (the mirror):
d/dt Ac(k) = [k > 0]·(pA(k−1)·(Ac(k−1) − e(k−1, k−1)) − qA(k−1)·Ac(k)) − pA(k)·(Ac(k) − e(k, k)) + qA(k)·Ac(k+1).
With pD = kA, qD = 1/kA this is the hand-off's A7 term for term. "Rate of change" is `netFlow`, the first-order part of `flowStep` (flowStep τ = identity + τ·netFlow exactly).

### 2. The valve: **true**

- `valve`: for any rates, a pattern with every down reading, every across reading and every surface amount zero has a rate of change with every reading zero.
- `netFlow_sq_mem`: for a unit square with b < a (no surface corner, `sq_dg_zero`), its rate of change lies in the span of the unit squares (by `LandingKernel.ker_readings`, C-069); `flowStep_sq_mem`: the same after one step of any size. Any rates.
- Not claimed: anything for squares touching the surface row (there it fails in general: `RectangleSplit.tri_step_dn0` is a three-cell case).

### 5. The fold: **true** (more general than stated)

Hypotheses: surface places as half cells (`halfRate`), the same rate profile p (forward) and q (back) along both kinds of link; p, q any real functions (the hand-off's kA, 1/kA is a special case); any step size τ.
- `fold_netFlow`: the square's rate of change of the unfolding (`sqRate p q` = `RectangleSplit.rectRate (nbRate p q) (nbRate p q)`) is the unfolding of the half-cell rate of change.
- `fold_flowStep`, `fold_flowRun`: the same for one step and for every run.
- `fold_injective`: a pattern is read back from its unfolding; `fold_surj_symm`: every square pattern that equals its mirror image is an unfolding.
- `fold_run_iff`: a sequence is the half-cell run from v exactly when its unfolding is the square's run from the unfolding of v. This is the brief's "moves by that law exactly when".

### 6. The added arrivals follow a law of their own: **true** under 5's hypotheses; counterexamples **true**, with a caution

- `addArr_fold`: the added arrival with an even split is the row total of the unfolding.
- `addArr_flowStep` (and `addArr_flowRun`): under the hypotheses of 5, the added arrivals after one step of any size are the one-line step `flowStep τ (nbRate p q)` of the added arrivals before it. From `fold_flowStep` and `RectangleSplit.rowTot_flowStep_rect`.
- `wholeCells_not_law`: two cells, every rate one, whole cells (the law of statements 1 to 4), one unit on the surface place of cell 0: for every nonzero step the added arrivals after the step differ from the one-line step with rates one (arrival rate −1/2 at cell 0 against −1).
- `twoProfiles_not_law`: two cells, half cells, down links rate one both ways, across links rate two forward and one half back, one unit on the place (down 1, across 0): for every nonzero step the added arrivals differ both from the one-line step with the down profile and from the one with the across profile (−1/2 at cell 0 against 0 and −3/4).
- Caution (hand computation, not in Lean): these show only that the one-line law with those rates fails, which is what K3 measured. They do not show that no law of any form exists. At two cells with whole cells and rates one, the added arrivals do obey some linear law of their own: the one pattern with zero added arrivals, (−1, 2, −1) on (0,0), (1,0), (1,1), has a rate of change with zero added arrivals. Whether a law of some other form exists at larger n is not settled here.

### 7. The continuum: **true** in the stated forms; the triangle domain **not done**

- `mixed_eq_quarter_s_sub_d`: for w : ℝ × ℝ → ℝ twice continuously differentiable at a point (`ContDiffAt ℝ 2`), with D the second derivative there, D(1,0)(0,1) = ¼·D(1,1)(1,1) − D(−½,½)(−½,½). Here (1, 1) is the direction of s = (a + b)/2 at fixed d and (−½, ½) the direction of d = b − a at fixed s; so ∂_a∂_b = ¼·∂²_s − ∂²_d. The symmetry of second derivatives is used (Mathlib's `ContDiffAt.isSymmSndFDerivAt`).
- `wall_split`: let φ(r, h) have an h-rate ψ(r, h) at every point of the plane. Then [the h-rate has zero r-rate everywhere, and on the line r = h the r-rate exists and equals the h-rate] exactly when φ(r, h) = P(r) + P(h) + c for one differentiable P and a constant c. Uses `WaveOnLattice.mixed_zero_iff_split`.
- What this identifies, precisely: in s, d coordinates the right-hand side is P(s − d/2) + P(s + d/2) + c, two copies of one profile moving apart in d at equal and opposite rates from the line d = 0, and the line condition is that the derivative along d is zero on d = 0. That is the change of variables C-043 item 5 says no theorem contains, at the level of continuum algebra: a split in the two arms is a split in s ∓ d/2, the form of item 5's x ∓ t with d in the role of t.
- What it does not identify: no theorem relates the lattice walk of C-043 item 5 (`walk_zero_split`) to these coordinates; nothing says d is time, or gives d any meaning; the statement is on the whole plane, not on the triangle 0 ≤ a ≤ b ≤ 1 of the hand-off's D3 (a version on the triangle needs a domain-restricted `mixed_zero_iff_split`, which the records do not have; not done).

### 8. Corrections to the brief and the hand-off

1. Statement 6's counterexamples refute the one-line law with the same rates, not every law of its own; at two cells with whole cells a linear law of its own exists (caution above). The brief's "no such law" is correct if "such" means the one-line law; it would be false read as "no law at all" at n = 2.
2. Statement 4's "at every cell" holds at every cell that has a wall square, 1 ≤ k ≤ n − 2 (zero-based); there is none at k = 0 or k = n − 1.
3. Statement 3 needs only nonzero factors, not positive ones, and no hypothesis on the rates; statement 5 needs no balance between forward and back rates.
4. Statement 7 is proved on the whole plane, not on the triangle; the triangle form is not done.
5. Nothing else in the brief was found false.

## What was not done

- The triangle-domain form of statement 7(b); the hand-off's D4 (bulk equation) and D6 (sheet), by the brief's instruction.
- Whether the whole-cell added arrivals obey a law of some other form for n ≥ 3.
- A step in `theory/proofs/reproduce.sh` for this module: the brief forbids editing existing files. Proposed lines, for the lead:
  `echo "project-build: compiling out-of-root module TheWall (tracker #188)"`, `lake build Obelisk.TheWall`, `echo "axiom-report: check/TheWallAxioms.lean"`, `lake env lean check/TheWallAxioms.lean`.
- The independent review (starscream).

## Build receipt

- Toolchain `leanprover/lean4:v4.34.0`; Mathlib rev `5ed2965256430c3649e86755f9576b54eca72435` (from `lake-manifest.json`); repository HEAD `f55fb1663103865711c95d696b322e1ef4c33005` with the module and check file uncommitted in the working tree.
- Commands, from `theory/proofs/lean`: `lake build Obelisk.TheWall` (log `build.log`: "Build completed successfully (8993 jobs)", exit 0; 55 warnings, all replayed from existing dependency modules, none from `TheWall.lean`); `lake env lean check/TheWallAxioms.lean` (log `axioms.log`, exit 0). No cache download, no `OBELISK_FETCH_CACHE`, no external prover; only this target built.
- Declarations: 25 definitions and 90 theorems in the source; 298 declarations added to the environment (auxiliaries and equation lemmas included; no private auxiliaries), every one listed in `check/TheWallAxioms.lean`.
- Axiom report: 169 depend on [propext, Classical.choice, Quot.sound], 93 on [propext, Quot.sound], 33 on [propext], 3 on none. No `sorryAx`. The module contains no `sorry`, `admit`, `native_decide`, `axiom` or `instance` declaration, and no comment or docstring line begins with the word import.
- SHA-256: `build.log` dd15c6a26fe9f3f849135f2823298edc712e1dd6d07c999e8e1f50ffd4e254df; `axioms.log` de65534cc8cafd2da54d9cad76b817e2363f16a66a8e95d7556b94ed5f1f6adb; `Obelisk/TheWall.lean` 32628033034823fff6fc4ebb33b23ed157c9d01fb02dc13b4436e3fbaf1a5ef8; `check/TheWallAxioms.lean` daaf1ac7dbfdc70d4d9df4e066049b719d4694bb86478373cda580567e0becf1.

## How to check

From `theory/proofs/lean`: `lake build Obelisk.TheWall`, then `lake env lean check/TheWallAxioms.lean` and confirm every line names only propext, Classical.choice, Quot.sound or no axioms. For the conventions, compare `halfRate`'s doubling with `wall_check.py` part K3 (`m = 2.0 if (half and ac == dn)` on the dn-link forward, `ac + 1 == dn` on the ac-link back) and `Qw` with part K1's `q`. The reviewer's two likely weak spots, as the hand-off says: the half-cell convention against `ConeSwitch.coneA` (here it is literally the division by `coneA`), and the sign of Q's second bracket.

STATUS: done, not run: starscream review; triangle-domain form of statement 7(b); reproduce.sh step (brief forbids editing existing files)
