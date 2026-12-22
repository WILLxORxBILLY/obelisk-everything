# Gate 1, part B: the four 45° conditions in one metric, and the fold condition exactly (tracker #203)

Agent-written 2026-11-13 UTC by an alpha-trion subagent of the worker session of tracker #203 (worktree `claude/cone-state-space-af3d66`, from `main` at `0ae1dbcb`; not lead). Module: `theory/proofs/lean/Obelisk/FoldCondition.lean` (new, untracked, 872 lines, 47 theorems, 17 definitions). Nothing is adopted, no law, metric, medium or measure is chosen, and nothing is committed. Nothing here gives a meaning to the 45° angle as a ruling, to A, or to any item Will is holding (L3, V = L2·L3, the residual space, the density line, H1). Nothing chooses whether arrivals add: the "adding measure" is one of the two measures in RESULTS finding 1, used here as a number computed from a pattern. No definition is motivated by Canonicle or any other application.

## The picture first

**Part (a), before and after.** Draw one vertical slice through the axis: distance from the axis across, depth below the top point down. The cone is a wedge, |r| ≤ k·D. Now say depth counts double in the metric (c = 4). Before this work, "45°" read as a property of the drawing. After it: in that metric the wedge that is its own dual, whose two arms from an outside point are equal, whose arm-swapping mirror is rigid, and on which a medium that sees only link lengths runs both kinds of link at one rate, is the wedge of slope 2. On paper its sides are about 63° from the axis. Stretch the depth axis by two and redraw, and it is the 45° wedge. All four conditions move together, so the shared statement is about the metric, not about the number 45. At c = 1, where depth and distance from the axis are measured in one unit, it is the 45° cone.

**Part (b), before and after, two cells.** The cone has three places: (0,0) on the surface, (1,0) below it, and (1,1) on the surface. Start from the pattern (1, 4, 4). Its unfolding on the square is the table [[1, 2], [2, 4]]: the rows are in proportion, so the radius cell and the depth cell are independent (a folded product, u = (1, 2)).
- **One rate profile** (every rate one): the table starts moving along [[2, 1], [1, −4]], which is w⊗u + u⊗w with w = (1, −1). To first order it stays a table with rows in proportion, so no hidden link is being made (κ = 0).
- **Across forward rate doubled** (2 instead of 1): the table starts moving along [[2, −1], [−1, 0]]. The diagonal forces w = (1, 0), and then the off-diagonal entry would have to be 2, but it is −1. The rows go out of proportion at first order, and the adding measure starts to grow as κt² with κ = 2/9.
- **Both across rates doubled** (T4's isotropic case, s = 2): κ = 2/9 again at u = (1, 2), but κ = 0 at the resting start u = (1, 1).

The surface place is where the two profiles meet. It uses the across profile on its link to the left and the down profile on its link to the right. A product survives only if the *difference* of the two profiles carries no net flow across any link.

(Exact values from `falsifier/cone_lib.py`. The script is appendix B.)

## Part (a): T4 in a general metric, one vertical slice

Coordinates: `p.1` is signed distance from the axis (both signs) and `p.2` is depth below the top point. The cone of slope k is `Kslice k = {0 ≤ D, |r| ≤ k·D}`. Throughout, k > 0 and c > 0.

| Lean name | Plain words | Hypotheses |
|---|---|---|
| `dualSlice_K` | The dual of the slope-k cone under the pairing r·r′ + c·D·D′ is the slope-c/k cone. This is the slice form of `ConeStateSpace.dualW_K`, proved directly here because that module has no build. | k, c > 0 |
| `Kslice_inj` | Cones of different positive slopes are different sets. | slopes > 0 |
| `selfDual_iff` | **Condition 1.** The cone is its own dual under that pairing exactly when k² = c. | k, c > 0 |
| `arms_equal_iff` | **Condition 2, at one point.** From an outside point (r > k·D), √c·(r/k − D) = r − k·D exactly when k = √c. | k > 0, r > k·D |
| `arms_all_iff` | **Condition 2.** The arms are equal from every outside point (D ≥ 0) exactly when k = √c. | k > 0 |
| `mirror`, `mirror_surface`, `mirror_mirror`, `mirror_outside` | The map [[0, k], [1/k, 0]], (r, D) ↦ (k·D, r/k). It fixes the surface direction (k, 1), is its own inverse, and carries the outside of the cone (r, D ≥ 0) into the cone. | k ≠ 0 (or k > 0) |
| `mirror_iff` | **Condition 3.** The map preserves r² + c·D² exactly when k = √c. | k, c > 0 |
| `downLen`, `acrossLen`, `rateRatio`, `rateRatio_eq` | A down link has metric length 1 cell. An across link is a depth step of one cell over k, weighted by √c, so √c/k. Rates go as one over length squared, so the across/down ratio is k²/c. | c > 0 |
| `rateRatio_eq_one_iff` | **Condition 4.** The ratio is one exactly when k = √c. | k, c > 0 |
| `four_conditions` | **Combined.** `List.TFAE` of the four conditions and k² = c. | k, c > 0 |
| `four_conditions_one` | At c = 1 each of the four holds exactly when k = 1 (45°). | k > 0 |

**What (a) does not establish.**
- **It is trivial as a one-parameter equivalence.** Conditions that each hold at a single slope are "one condition" trivially (review finding 5). The content is that all four are measured in one metric and move together to k = √c. The docstrings say so.
- **Condition 4 is a premise turned into a definition, not a derivation.** `rateRatio` encodes two assumptions: a link's rate depends only on its metric length, with the diffusive one-over-length-squared scaling; and there is no field, or one the same under the mirror. Both are assumptions about a medium (review 2(c)), not rulings. The records' media (C-067) are agents' encodings.
- **It is per vertical slice only.** The 3-D isotropic medium breaks the fold condition even at 45°, because ring conductance grows with radius (the cylindrical 1/r term, review finding 2(a)). That case is **not touched here** and was not run.
- **It does not say why the cone is at 45°.** Whether any of this is the meaning of the 45° is Will's to say.
- **`dualSlice` is the two-dimensional slice.** It is not the three-dimensional `ConeStateSpace.K`. The slice statement covers r of both signs, which is what the brief asked for.

## Part (b): the fold condition, exactly

The setting is the encoding of `TheWall.lean` (C-072 items 1 to 6). Places are (d, a) with a ≤ d < n. Surface places are half cells. Down links carry forward and back rates (pD, qD) and across links carry (pA, qA): `TheWall.halfRate4`, which `falsifier/cone_lib.py`'s `halfRate4` mirrors. A rate on link i → i+1 is used only when i + 1 < n, so "the profiles agree" means agreement link by link.

| Lean name | Plain words | Hypotheses |
|---|---|---|
| `foldedProd`, `fold_foldedProd`, `foldedProd_div` | The folded product of a profile u: u(k)² on a surface place and 2·u(d)·u(a) below it. Its unfolding is u⊗u. Divided by the area weight, it is 2·u(d)·u(a) on every place. | none |
| `vel`, `vel_eq` | The unfolded rate of change at the folded product of u, under `halfRate4` (two profiles). | none |
| `vel_diag` | At a diagonal cell, vel(k,k) = 2·u(k)·mixRate(k). The mixed rate takes the across profile on the left link and the down profile on the right link (from `TheWall.netFlow_prod_surf`). | none |
| `vel_off` | Below the diagonal, vel(i,j) = u(j)·L_D u(i) + u(i)·L_A u(j), with the down profile's one-line rate and the across profile's (from `TheWall.netFlow_prod_off`). | j < i |
| `lineRate_eq_netFlow`, `sum_lineRate` | `lineRate` is the records' one-line law (`netFlow (nbRate p q)`), and it moves nothing in total. | none |
| `vel_one_profile`, `tangent_one_profile` | **"If", from item 5.** With one profile, vel = (L u)⊗u + u⊗(L u). This is derived from `TheWall.fold_netFlow` (C-072 item 5: the fold of the one-profile law is the square's law, two independent walkers) and `TheWall.netFlow_rect_prod`. | literally equal profiles; any real rates; any u |
| `TangentAt` | U is tangent to products at u⊗u when U = w⊗u + u⊗w for some w. | |
| `tangent_iff_flux` | **Exact, at one profile.** vel is tangent to products at u exactly when, at every link i (i+1 < n), the difference law has zero net flow: (pD i − pA i)·u(i) = (qD i − qA i)·u(i+1). | u positive; any n; any real rates |
| `tangent_all_iff` | **Exact, for every profile.** vel is tangent at the folded product of every positive u exactly when pA i = pD i and qA i = qD i on every link. The "only if" witnesses are explicit: u ≡ 1, and u = 2 at cell i+1 and 1 elsewhere. Both are needed: if the two differences at a link are equal, u ≡ 1 does not see them, as the cross-check confirms. | any n; any real rates |
| `isotropic_tangent_iff` | **T4's isotropic case.** Across rates are s times the down rates, one profile scaled. For s ≠ 1, vel is tangent at u exactly when u is at rest for (p, q) on every link: p i·u(i) = q i·u(i+1). | s ≠ 1; u positive |
| `totU`, `kappa`, `rowTot_normalised` | κ = ½ Σ (U̇ − ṁ⊗m − m⊗ṁ)² / (m⊗m), normalised: m = u/T, U̇ = V/T², ṁ the row totals of U̇, T = Σu. Checked exactly equal to the falsifier's `kappa_H` in 30 cases (appendix B). | |
| `kappa_nonneg` | κ ≥ 0. | u positive |
| `kappa_eq_zero_iff_tangent` | κ = 0 exactly when V is tangent to products at u⊗u. | u positive; total of V zero |
| `grand_fold`, `grand_vel` | The unfolding keeps the total, so vel has total zero. | none |
| `kappa_vel_eq_zero_iff_flux` | κ = 0 at the folded product of u exactly when the difference law has zero net flow on every link at u. | u positive |
| `kappa_isotropic_zero_iff` | Isotropic, s ≠ 1: κ = 0 exactly at the folded product of the resting profile. | s ≠ 1; u positive |
| `kappa_all_zero_iff` | **The coefficient.** κ = 0 at every folded product of a positive profile exactly when the profiles agree on every link. | any n; any real rates |
| `relEnt`, `sharedInfo` | Relative entropy and the adding measure (shared information of a square pattern). Restated from `HiddenInformation`, which has no build; the definitions are identical. | |
| `hasDerivAt_term`, `rowTot_affine`, `colTot_affine`, `grand_affine`, `sum_prod_mul` | Tools for the derivative. | |
| `hasDerivAt_sharedInfo_prod` | **First derivative at a product.** For a positive product a⊗b and any direction V, the adding measure along a⊗b + τV has derivative 0 at τ = 0. Products are critical points in every direction. | a, b positive; index sets nonempty |
| `hasDerivAt_sharedInfo_step` | **Along the law, first order.** The adding measure of the unfolding after one records' step of size τ from a folded product has derivative 0 at τ = 0. This holds for any rates, one profile or two. | u positive; n > 0 |

**How the brief's targets came out.**
- **Tangency iff profiles agree:** proved for every n, with any real rates, not only a small witness.
- **The "if" direction:** proved twice. `vel_one_profile` derives it from item 5 for literally equal profiles. `tangent_all_iff` also gets it, by direct computation, for profiles that agree link by link.
- **κ ≥ 0, and κ = 0 at every folded product iff the profiles agree:** proved.
- **Zero first derivative:** proved along the straight path u⊗u + τ·vel.

**What (b) does not establish.**
- **That κ is the second-order coefficient of the adding measure along the law. Not reached in Lean.** What is in Lean: the first derivative is zero (`hasDerivAt_sharedInfo_step`), and κ is a nonnegative quadratic form in vel whose zero set is exactly the tangent directions. The identification H(τ) = κτ² + O(τ³) is classical: the second-order expansion of relative entropy about a product is half the chi-square of the non-product part. A hand derivation, not formalised, gives D²H[V,V] = 2κ when V is symmetric with total zero. It is checked in floats only:
  - here, along the records' step, H/τ² → κ at n = 3 and 5, with relative differences of 2·10⁻⁶ and 9·10⁻⁶ at τ = 10⁻⁴ (appendix B);
  - earlier, the falsifier's checks against exp(tM) at t = 10⁻², 10⁻³ and 10⁻⁴ (`falsifier/FALSIFIER.md`, finding 4).
- **Continuous time is not in Lean.** The records define no continuous-time law. The derivative at τ = 0 depends only on the velocity, so by the chain rule the same holds for any differentiable path with that velocity. That step is not formalised.
- **About the records' step, and Will's recorded answer.** Will answered on 2026-11-13: "going with your "yes". i agree". RESULTS reads this, agent-written, as ruling out the records' all-at-once step (`DriftDiffusion.flowStep`) for writing step-by-step laws. `hasDerivAt_sharedInfo_step` uses that step only as the straight path u⊗u + τ·vel at τ = 0. Its content is the velocity statement (`hasDerivAt_sharedInfo_prod` in the direction vel), and nothing in it relies on the step as a law. It is consistent with `HiddenInformation.records_step_creates`: with one profile, κ = 0 and the step's own creation is of order τ⁴.
- **The measure.** Everything here uses the adding measure only. For the told-apart measure (C-074's divergence to out-and-back), the fold's own law creates hidden information (RESULTS finding 1). Whether arrivals add is Will's open item.
- **Per vertical slice only, and the lattice encoding only.** This is TheWall's lattice law on the cone's places. The 3-D isotropic medium (review finding 2(a)) is not touched.
- **Rates.** The tangency and κ results hold for any real rates. The arrow T1 needs nonnegative rates (falsifier f4 E), and nothing here concerns T1.
- **No meaning is given to tangency, κ or the resting profile.** They are facts about the encoding.

## Compile result

- **Command** (brief's standalone check, writes nothing), run from the session scratchpad:
  `B=/Users/will/Developer/obelisk/theory/proofs/lean/.lake; LP="$B/build/lib/lean"; for p in Cli LeanSearchClient Qq aesop batteries importGraph mathlib plausible proofwidgets; do LP="$LP:$B/packages/$p/.lake/build/lib/lean"; done; LEAN_PATH="$LP" /Users/will/.elan/toolchains/leanprover--lean4---v4.34.0/bin/lean /Users/will/Developer/obelisk/.claude/worktrees/cone-state-space-af3d66/theory/proofs/lean/Obelisk/FoldCondition.lean`
- **Toolchain:** Lean 4.34.0 (arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`).
- **Mathlib:** `5ed2965256430c3649e86755f9576b54eca72435` (inputRev v4.34.0), as pinned in the main checkout's `lake-manifest.json`.
- **Imports:** Mathlib and `Obelisk.TheWall`, from the main checkout's existing build (`TheWall.olean` dated Nov 12 13:00).
- **Base:** worktree HEAD `0ae1dbcb`, with the module untracked.
- **Not run:** `lake build` and `lake exe cache get`. Nothing was downloaded or written in the main checkout.
- **Result:** one file, exit 0, **no errors, no warnings** (31 output lines, all axiom reports). The module has no `sorry`, `admit`, `native_decide` or `axiom` (grep).
- **Hashes (sha256):**
  - `FoldCondition.lean`: `9f7812cd5b2ab2e799189d8f617a47e5e8ed0ffd2f6498e725c8e61885869a29`
  - compile log: `7dcd2c48d62a2a2665a71fbf48e3ab100174866b003629f2f93219111264bea6`
- **Axiom report:** every `#print axioms` line reads `[propext, Classical.choice, Quot.sound]`. The lines cover:
  - (a) `dualSlice_K`, `selfDual_iff`, `arms_equal_iff`, `arms_all_iff`, `mirror_surface`, `mirror_mirror`, `mirror_outside`, `mirror_iff`, `rateRatio_eq`, `rateRatio_eq_one_iff`, `four_conditions`, `four_conditions_one`;
  - (b) `fold_foldedProd`, `vel_diag`, `vel_off`, `vel_one_profile`, `tangent_one_profile`, `lineRate_eq_netFlow`, `tangent_iff_flux`, `tangent_all_iff`, `isotropic_tangent_iff`, `kappa_nonneg`, `kappa_eq_zero_iff_tangent`, `grand_fold`, `grand_vel`, `kappa_vel_eq_zero_iff_flux`, `kappa_all_zero_iff`, `kappa_isotropic_zero_iff`, `hasDerivAt_term`, `hasDerivAt_sharedInfo_prod`, `hasDerivAt_sharedInfo_step`.

**Not done:**
- `check/FoldConditionAxioms.lean`;
- a `reproduce.sh` step;
- `lake build`.

These are needed before anything could go to `main`; the brief forbids the build here.

## Cross-check against the falsifier's encoding (appendix B)

An exact check, in Fractions, of the Lean statements against `falsifier/cone_lib.py`, an independent transcription. It ran from the session scratchpad and is not kept in the run folder, so its text is appendix B. It covers n = 2 to 6, six random draws each, rates in [1/6, 6], and produced **0 failures**:
- `vel_diag` and `vel_off` entry by entry, and total zero (30 cases);
- κ ≥ 0 and κ = 0 iff zero flux, with independent profiles (30);
- κ = 0 with agreeing profiles (30);
- differing profiles tuned so the difference law rests at u: κ = 0 there, and the iff at another u (30);
- isotropic s ∈ {1/4, 1/2, 2, 4}: κ = 0 at the resting profile, and κ = 0 iff resting at random u (30 + 30);
- the explicit witnesses (30). When the two differences at a link are equal, u ≡ 1 misses the difference and the bump catches it;
- Lean's κ equals the falsifier's `kappa_H` exactly (30 cases, n = 2 to 7);
- along the records' step, H/τ² → κ in floats (n = 3, 5).

Python: `/Users/will/Developer/obelisk/package/.venv/bin/python -I <script> <run folder>/falsifier`. Hashes (sha256): script `a9670481f2f2ae2f00c3fd207f00e1297ccc2d352b6d7db83b0e21093d31965d`, output `dfc6e37a24d21486d1d99d8d0d0be25d830e709d938c9df3dc94a04026da72c3`.

## Appendix A: the hand derivation behind `tangent_iff_flux` (for the reviewer)

The pattern divided by the area weight is c = 2·u(d)·u(a) on every place.

**Below the diagonal.** Every link of a place below the diagonal stays inside the cone, so vel(d,a) = Frect/2 = u(a)·L_D u(d) + u(d)·L_A u(a).

**At a surface place (k,k).** Two links of the square leave the cone: the across link to (k, k+1) and the down link to (k−1, k). Removing them leaves 2u(k)·M(k). Here M(k) is the across profile's net inflow on link k−1 plus the down profile's net inflow on link k.

**The comparison.** Write J_i = (pD i − pA i)·u(i) − (qD i − qA i)·u(i+1). Then L_D u(d) = M(d) + J_{d−1} for d ≥ 1, and L_A u(a) = M(a) + J_a for a + 1 < n.

**Tangency forces J = 0.** If vel = w⊗u + u⊗w, the diagonal forces w = M. The entry (i+1, i) then gives J_i·(u(i) + u(i+1)) = 0, so J_i = 0.

**J = 0 gives tangency.** Conversely, J ≡ 0 makes w = M work everywhere.

## Appendix B: the cross-check script (verbatim, as run)

```python
"""Cross-check of FoldCondition.lean part (b) against falsifier/cone_lib.py (tracker #203, Gate 1 B).
Agent-written; scratchpad only. Exact Fractions for the law, kappa and the flux; floats only for the
log-based measure H along the records' step U0 + tau*V."""
import sys, random, math
from fractions import Fraction as F
sys.path.insert(0, sys.argv[1])
from cone_lib import halfRate4, netFlow, fold, rowTot, places, H_from_U

random.seed(203)
def rr(lo=1, hi=6): return F(random.randint(lo, hi), random.randint(lo, hi))

def folded_product(u, n):  # Lean foldedProd
    return [u[d] * u[a] * (1 if d == a else 2) for (d, a) in places(n)]

def vel(pD, qD, pA, qA, u, n):
    R = halfRate4(pD, qD, pA, qA, n)
    return fold(netFlow(R, folded_product(u, n)), n)

def kappa(u, V, n):  # Lean kappa, term for term
    T = sum(u); s = F(0)
    r = rowTot(V, n)
    for i in range(n):
        for j in range(n):
            e = V[i*n+j]/T**2 - r[i]/T**2 * (u[j]/T) - u[i]/T * (r[j]/T**2)
            s += e*e / ((u[i]/T) * (u[j]/T))
    return s/2

def flux(pD, qD, pA, qA, u, i):
    return (pD[i]-pA[i])*u[i] - (qD[i]-qA[i])*u[i+1]

def g(c, x): return x if c else F(0)
def lineRate(p, q, n, u, k):
    return g(k > 0, (p[k-1]*u[k-1] - q[k-1]*u[k]) if k > 0 else 0) + g(k+1 < n, (q[k]*u[k+1] - p[k]*u[k]) if k+1 < n else 0)
def mixRate(pD, qD, pA, qA, n, u, k):
    return g(k > 0, (pA[k-1]*u[k-1] - qA[k-1]*u[k]) if k > 0 else 0) + g(k+1 < n, (qD[k]*u[k+1] - pD[k]*u[k]) if k+1 < n else 0)

fails = 0
def check(cond, msg):
    global fails
    if not cond:
        fails += 1; print("FAIL", msg)

counts = dict(formula=0, indep=0, agree=0, tuned=0, iso_rest=0, iso_rand=0, witness=0)
for n in (2, 3, 4, 5, 6):
    for trial in range(6):
        pD = [rr() for _ in range(n-1)]; qD = [rr() for _ in range(n-1)]
        pA = [rr() for _ in range(n-1)]; qA = [rr() for _ in range(n-1)]
        u = [rr() for _ in range(n)]
        # 1. vel_diag / vel_off formulas
        V = vel(pD, qD, pA, qA, u, n)
        for i in range(n):
            for j in range(n):
                if i == j: want = 2*u[i]*mixRate(pD, qD, pA, qA, n, u, i)
                elif j < i: want = u[j]*lineRate(pD, qD, n, u, i) + u[i]*lineRate(pA, qA, n, u, j)
                else: want = u[i]*lineRate(pD, qD, n, u, j) + u[j]*lineRate(pA, qA, n, u, i)
                check(V[i*n+j] == want, f"formula n={n} ({i},{j})")
        check(sum(V) == 0, "grand_vel")
        counts['formula'] += 1
        # 2. independent profiles: kappa = 0 iff all flux = 0
        k = kappa(u, V, n); fl = [flux(pD, qD, pA, qA, u, i) for i in range(n-1)]
        check(k >= 0, "kappa_nonneg")
        check((k == 0) == all(f == 0 for f in fl), f"kappa_vel_eq_zero_iff_flux indep n={n}")
        counts['indep'] += 1
        # 3. agreeing profiles: kappa = 0 at a random u
        k2 = kappa(u, vel(pD, qD, pD, qD, u, n), n)
        check(k2 == 0, "agree -> kappa 0"); counts['agree'] += 1
        # 4. differing profiles tuned so that the difference law is at rest at u: kappa = 0 at u, > 0 elsewhere
        dp = [rr() for _ in range(n-1)]; dq = [dp[i]*u[i]/u[i+1] for i in range(n-1)]
        pA4 = [pD[i]-dp[i] for i in range(n-1)]; qA4 = [qD[i]-dq[i] for i in range(n-1)]
        kt = kappa(u, vel(pD, qD, pA4, qA4, u, n), n)
        u_other = [rr() for _ in range(n)]
        ko = kappa(u_other, vel(pD, qD, pA4, qA4, u_other, n), n)
        flo = [flux(pD, qD, pA4, qA4, u_other, i) for i in range(n-1)]
        check(kt == 0, "tuned: kappa 0 at u")
        if n >= 2: check((ko == 0) == all(f == 0 for f in flo), "tuned: iff at other u")
        counts['tuned'] += 1
        # 5. isotropic s != 1: zero exactly at the resting profile
        s = random.choice([F(1,4), F(1,2), F(2), F(4)])
        rest = [F(1)]
        for i in range(n-1): rest.append(rest[-1]*pD[i]/qD[i])
        kr = kappa(rest, vel(pD, qD, [s*x for x in pD], [s*x for x in qD], rest, n), n)
        kq = kappa(u, vel(pD, qD, [s*x for x in pD], [s*x for x in qD], u, n), n)
        is_rest = all(pD[i]*u[i] == qD[i]*u[i+1] for i in range(n-1))
        check(kr == 0, "isotropic: kappa 0 at rest"); counts['iso_rest'] += 1
        check((kq == 0) == is_rest, "isotropic: iff at random u"); counts['iso_rand'] += 1
        # 6. explicit witnesses of tangent_all_iff: profiles differ at one link only
        if n >= 2:
            i0 = random.randrange(n-1)
            pA6, qA6 = list(pD), list(qD)
            if trial % 2 == 0: pA6[i0] += 1; qA6[i0] += 1     # equal differences: u = 1 must miss, bump catches
            else: pA6[i0] += 1                                # p only: u = 1 catches
            one = [F(1)]*n; bump = [F(2) if j == i0+1 else F(1) for j in range(n)]
            k1 = kappa(one, vel(pD, qD, pA6, qA6, one, n), n)
            kb = kappa(bump, vel(pD, qD, pA6, qA6, bump, n), n)
            check(k1 > 0 or kb > 0, "witness catches the difference")
            if trial % 2 == 0: check(k1 == 0 and kb > 0, "equal differences: only the bump catches")
            counts['witness'] += 1

# 7. the measure along the records' step from a folded product: H(tau)/tau -> 0, H(tau)/tau^2 -> kappa
print("H along U0 + tau*V (records' step), two independent profiles; columns tau, H/tau, H/tau^2, kappa")
for n in (3, 5):
    pD = [rr() for _ in range(n-1)]; qD = [rr() for _ in range(n-1)]
    pA = [rr() for _ in range(n-1)]; qA = [rr() for _ in range(n-1)]
    u = [rr() for _ in range(n)]
    V = vel(pD, qD, pA, qA, u, n); U0 = [u[i]*u[j] for i in range(n) for j in range(n)]
    k = float(kappa(u, V, n))
    for tau in (1e-2, 1e-3, 1e-4):
        Ut = [float(a) + tau*float(b) for a, b in zip(U0, V)]
        H = H_from_U(Ut, n)
        print(f"  n={n} tau={tau:.0e}  H/tau={H/tau:.3e}  H/tau^2={H/tau**2:.6f}  kappa={k:.6f}")


# 8. the Lean kappa against the falsifier's own kappa_H (copied verbatim from falsifier/t4_isotropic.py)
def kappa_H(v, nf, n):
    T = sum(v, F(0)); U = [x/T for x in fold(v, n)]; Ud = [x/T for x in fold(nf, n)]
    m = rowTot(U, n); md = rowTot(Ud, n); s = F(0)
    for i in range(n):
        for j in range(n):
            e = Ud[i*n+j] - md[i]*m[j] - m[i]*md[j]; s += e*e/(m[i]*m[j])
    return s/2
same = 0
for n in (2, 3, 4, 5, 6, 7):
    for trial in range(5):
        pD = [rr() for _ in range(n-1)]; qD = [rr() for _ in range(n-1)]
        pA = [rr() for _ in range(n-1)]; qA = [rr() for _ in range(n-1)]
        u = [rr() for _ in range(n)]
        v = folded_product(u, n); R = halfRate4(pD, qD, pA, qA, n)
        check(kappa_H(v, netFlow(R, v), n) == kappa(u, vel(pD, qD, pA, qA, u, n), n), "kappa == kappa_H")
        same += 1
print("kappa == kappa_H exactly in", same, "cases")

print("counts", counts)
print("FAILS", fails)
```

Output, as run:

```
H along U0 + tau*V (records' step), two independent profiles; columns tau, H/tau, H/tau^2, kappa
  n=3 tau=1e-02  H/tau=6.406e-03  H/tau^2=0.640582  kappa=0.640640
  n=3 tau=1e-03  H/tau=6.406e-04  H/tau^2=0.640631  kappa=0.640640
  n=3 tau=1e-04  H/tau=6.406e-05  H/tau^2=0.640639  kappa=0.640640
  n=5 tau=1e-02  H/tau=2.126e-02  H/tau^2=2.126353  kappa=2.127558
  n=5 tau=1e-03  H/tau=2.127e-03  H/tau^2=2.127373  kappa=2.127558
  n=5 tau=1e-04  H/tau=2.128e-04  H/tau^2=2.127539  kappa=2.127558
kappa == kappa_H exactly in 30 cases
counts {'formula': 30, 'indep': 30, 'agree': 30, 'tuned': 30, 'iso_rest': 30, 'iso_rand': 30, 'witness': 30}
FAILS 0
```

The two-cell example in "The picture first" is `example.py` in the same scratchpad. It applies `halfRate4`, `netFlow` and `fold` from `cone_lib` to the five cases named there, and its output gives the values quoted.

## Addendum (2026-11-13 UTC, agent-written by the session integrating tracker #203, after the Gate 1 review, findings G4 and G6)

- Will's first answer is read as in RESULTS.md, not more widely: the records' all-at-once step "is not to be used where hidden information is measured on the adding surface", in the records' encodings only. It is not a rule on how applications write step-by-step laws.
- κ is the t² coefficient of the normalised measure (`H_from_U` divides by the total). For the module's unnormalised `sharedInfo` the coefficient is (Σu)²·κ; the zero set is the same.
- In the isotropic case the profile at rest gives a folded product whose velocity is zero, so the adding measure carries no hidden information there (reviewer's probe, at most 2·10⁻²⁸), while the told-apart measure is positive.
- `four_conditions` in a general metric is the unit-weight statement carried over by rescaling depth; `tangent_all_iff`'s "if" direction is C-072 item 5. Both are said in this file's body and are repeated here for the record.
