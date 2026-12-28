# Cone against cylinder: what in the fold's memory is geometry, and what is the motion

Agent-written, 2026-11-14, by Claude Code session 783014d6, on a pasted mission of 2026-11-14 (a paste; its wording is not Will's). **Not filed.** It lives only in this session's scratch folder, by Will's note of 2026-11-14: nothing on `main`, parked with tracker #225 and #226 for the head. There is no tracker issue and nothing is committed. It continues [the fold-to-memory report](../fold-memory/REPORT.md), which is cited below as "the memory report".

This is candidate mathematics only. The fold is unchanged: content is summed down each column. Nothing in the approved theory is touched, and no motion is proposed as the cone's physics. The motions used are test generators, and every wall lets nothing through.

How each statement is backed:
- **Checked:** a numbered line in one of three scripts. All pass. A "planted" line is a wrong statement the check must reject, and it is rejected.
  - [recheck_corrections.py](recheck_corrections.py): 15 lines, output [recheck.out](recheck.out);
  - [geometry_checks.py](geometry_checks.py): 25 lines, output [geometry.out](geometry.out);
  - [memory_time.py](memory_time.py): 3 lines, output [memory_time.out](memory_time.out), added after the adversarial check.
- **On paper:** proved here and not machine checked. This covers every continuum statement.
- **Lean:** not used this round. The finite identities are short sums, checked exactly. The continuum statements would need analysis on domains, which this project's Lean setup does not have.

## The answer, in plain words

**Is the cone's memory caused by its shape? Not by shape alone. This is exact.**
- Stretch or shrink each column to unit length, keeping every point's fraction of the way down. This carries the cone onto a cylinder and leaves the fold untouched, because what lies on a column stays on that column.
- It carries every motion on the cone to a motion on the cylinder with *exactly* the same folded process.
- So the cone has local, reversible, conservative motions with no memory at all. One is an ordinary, uniformly elliptic diffusion whose sideways steps follow the fraction of the way down (§2).
- And the cylinder has motions with exactly the cone's memory. These are degenerate at the rim: the cone's columns shrink to nothing there, and the copy must reproduce that.

On the lattice this can be seen directly. Keep the cone's cells, its column lengths and the total rate between neighbouring columns. Change only how the sideways links meet the columns:
- links at fixed depth leave the cone's memory;
- links that follow the fraction of the way down remove it entirely, at every refinement (checked T1);
- the self-contained part of the folded law is the same in both.

**What is geometric, once the class of motion is fixed.** Take the natural class in which every sideways step keeps its depth. This includes isotropic diffusion, every axis-aligned anisotropy, and any profile of vertical diffusivity. In this class the cone's memory is forced. Its first-order size is a purely geometric quantity, the slope of the surfaces of constant fractional depth.
- In the corrected folded law, sideways spreading along that slope is multiplied by 1 − (κ_h/w)·Γ, where Γ = ∫ v²/κ_v down the column.
- Here v is the slope of the surface through that depth on which every point lies the same fraction of the way down its column.
- On the cone v runs from 1 at the side to 0 at the base. With uniform κ_v this gives the factor 1 − κ_h/(3κ_v), the memory report's 1/3.
- Γ is zero exactly when both ends of every column are flat.
- On the lattice the formula holds exactly at every refinement, with any vertical rates (checked T2a). Its continuum limit is established (T2c).

**It is the slanted ends, not unequal column lengths.**
- A tilted channel has every column the same length but both ends sloping the same way. It has three times the cone's first-order memory.
- A double cone, whose two ends slope oppositely, has the same as the cone (checked T2d, T2e).
- Unequal lengths force a slanted end, but slanted ends make memory even when lengths are equal.

**Does the distinction survive changes of diffusivity?**
- *Anisotropy and the vertical diffusivity profile:* yes, with a changed coefficient. Stretching depth trades slope for anisotropy, so only the effective slope (end slope) × √(κ_h/κ_v) matters. The vertical diffusivity enters as the weight 1/κ_v, concentrated near the slanted end.
- *Sideways diffusivity that varies with depth:* the cylinder gains memory too, so "cylinder memory-free" holds only while the sideways diffusivity is independent of depth.
  - If it varies with depth alone, the memory it adds is fourth order in the wavenumber.
  - If it varies with position and depth together, the added memory is of the same order as the cone's (on paper).

  The cone's slanted-end part stays identifiable even then, by its half-order onset and by its finite duration (§4, §5).
- *A diffusion tensor that couples sideways and vertical motion at the wall:* here it fails. Such a tensor can remove the cone's memory, as in the fibre-following lattice.

**General coarse-graining on irregular graphs** already gives the qualitative result, and even the exact first-order formula. Memory is the defect in exit rates, paired through the hidden Green function. What the cone adds is a defect lined up along a surface, one cell per column. That makes its memory:
- second order in the wavenumber, like diffusion itself;
- the same under every refinement, with coefficient 1/3 at first order;
- marked by a half-order onset at short lags, whose coefficient is set by the vertical diffusivity at the slanted end itself;
- of **finite duration** in the continuum: about the time to cross a column.

The generic irregularities behave otherwise:
- **Depth-varying sideways rates, the same for every column pair**, give fourth-order memory: finite if smooth, fading like 1/M if random.
- **Randomly missing links, independent for each column pair**, also give memory of finite size, 6 to 8% of the drift at every refinement tried.
  - The first-order estimate of it grows like M, because it leaves out the sideways transport of hidden content.
  - Its duration shrinks under refinement, falling like M^−1.4, from 3 × 10⁻³ to 3 × 10⁻⁴ time units.
  - The cone's duration converges near 1.9 × 10⁻³ (checked T3, MT1–MT3).
  - So in the continuum the random-link memory becomes an instantaneous correction to the coefficient, which is homogenisation. The cone's stays memory.

  (An earlier draft said random links have "no continuum memory law"; the adversarial check showed that is wrong.)

**How much hidden information does prediction need?**
- *The bound.* The number of hidden numbers needed to predict the folded density to relative accuracy ε is at most r·(1 + log(4Λ/λ)·log(4/ε²)/π²), and twice that over a finite horizon.
  - r is the rank of the hidden-to-visible coupling.
  - λ and Λ are the slowest and fastest hidden relaxation rates.
- *The horizon:* the number of hidden directions above a *fixed* threshold never falls as the horizon lengthens. The *relative* count can fall: the largest singular value grows too (checked T5b; found by the adversarial check).
- *The values of r:*
  - 0 for the cylinder and for the fibre-following cone: nothing is ever needed;
  - 2M − 1 for the fixed-depth cone lattice.
- *One column coupled at its end:*
  - at 400 cells it needs 9, 19 and 27 numbers at ε = 10⁻², 10⁻⁴ and 10⁻⁶;
  - the counts keep growing slowly with refinement;
  - in the continuum they are 12, 39 and 82, computed by the adversarial check by quadrature and stable under refinement. Finite at each accuracy, roughly like log²(1/ε).
- On the cone lattices tried the bound is vacuous, because it exceeds the number of hidden directions. It is a real constraint only at fine resolution, as for the single column.

## 0. The recheck of the last round's corrections (checked R1–R8)

These are fresh code, built differently, with different parameter values. The first-order coefficients are re-derived by extrapolating the exact slow generator, not from the formula used before.

| Correction | Recheck | Result |
|---|---|---|
| The density law does not fix each column | four two-column systems with different rates, hidden cell counts and weights | same transfer functions (to 7 × 10⁻¹⁶); the three-time laws of the third and fourth systems differ from the first's by at least 3 × 10⁻³ (pairwise smallest 1.3 × 10⁻³; the swapped system differs by 6.5 × 10⁻³, per the adversarial check). **Sharpened:** what they share is exactly the sum of the two columns' visible-cell return transforms; single columns differ by 0.12 (R1a–c) |
| Rearrangements away from the side are invisible only at that instant | off-axis column, M = 4 | folded rate 4 × 10⁻¹⁶ now, 1.2 × 10⁻² later (R2) |
| No column profile is preserved only if column motion can reach the side | structural facts of the proof on unit-rate cones (they do not depend on the rates); base-cell lift with base-only or no motion; 2000 random lifts with symmetric exchange | no violations; preserved exactly; none preserved (smallest defect 0.41; the adversarial check's optimiser found none below 0.409) (R3a–c) |
| The apex column's coefficient | slow-generator extrapolation | −1/2 symmetric and 0 antisymmetric; off-axis −(2N−1)/(6N) to 9 × 10⁻⁸ (R4) |
| Theorem 3 needs the lift by A's column equilibria | a new non-reversible example | residual slopes −2.01 against −0.98 (R5) |
| Density-level second-order memory is all initial slip | M = 4, κ_v = 40 to 640 | slip falls like 1/κ_v². Twelve fast times on, the gap is below e⁻¹¹ of the slip; it is the fast part of the solution, so that decay is an identity, and only the slip's scaling is an independent test. **Refined:** the memory report's "exact after the transient" means exact up to that exponentially fading remainder (R6) |
| Longer windows add nothing when mixing is fast | κ_v = 64 against 0.4 | equal to 6 figures; 2.7 times larger when slow (R7) |
| The drift points toward longer columns | a flat start | centre gains and rim loses; p ∝ column length is stationary (R8) |

## 1. Setting

A **fibred domain** is Ω = {(u, d) : a(u) ≤ d ≤ b(u)}, with column length w = b − a.
- The cone has a = |u| and b = 1.
- The cylinder has a = 0 and b = 1.
- The fold P sums content down each column: p(u) = ∫ρ dd.

Motions are reversible diffusions in divergence form, ∂_t ρ = ∇·(K m ∇(ρ/m)), with no flux through the walls:
- K is any symmetric positive tensor field, with blocks K_hh (sideways), K_vv = κ_v and K_hv;
- m > 0 is the equilibrium density.

**The fixed-depth class** has K_hv = 0, so sideways steps keep their depth. Reflection at a wall is then along K n, where n is the wall's normal. On lattices, links are nearest-neighbour hops between cells, and the fold is by column.

## 2. Theorem 1: straightening the columns (on paper; lattice form checked T1)

Let Φ(u, d) = (u, s) with s = (d − a(u))/w(u). This maps Ω onto the cylinder U × [0, 1] and each column onto a column.
- **Densities.** A density transforms as σ(u, s) = w(u) ρ(u, a + s w), so ∫σ ds = ∫ρ dd. Φ preserves the fold exactly.
- **The generator.** G̃ = Φ_* G Φ_*⁻¹ is a generator on the cylinder whose folded process equals that of G in every law, from every starting density.
- **Diffusions stay diffusions.** ∇·(Km∇(ρ/m)) becomes ∇·(K̃ m′ ∇(σ/m′)), with K̃ = DΦ K DΦᵀ and m′ = m w.
- **What changes.** The sideways block is unchanged (K̃_hh = K_hh). The coupling block is K̃_hv = K_hh ∇_u s + K_hv/w, with ∇_u s = −(∇a + s∇w)/w.

So isotropic diffusion on the cone becomes, on the cylinder, a motion whose sideways and vertical motions are coupled, oblique at s = 0. **No property of the fold separates "cone" from "cylinder" until the class of motion is fixed.**

**Two qualifications** (found by the adversarial check).
- **The cylinder copy degenerates.** Any cylinder motion with exactly the cone's folded process must have folded equilibrium ∝ w, which vanishes at the rim. So its coefficients degenerate there: for the isotropic cone, K̃_ss m′ grows like 1/w. It is not uniformly elliptic.
- **The cone side needs no such degeneracy.** On the cone itself (m = 1), take

  K = κ_h [[I, v], [vᵀ, |v|²]] + diag(0, κ_v), with v = (1 − F)∇a + F∇b.

  This is uniformly elliptic, satisfies D1–D3 of Theorem 2, and so has no memory. Its sideways drift is the usual entropic one. It is the continuum form of the fibre-following lattice below.

The conjugation itself is exact: Φ is a bijection off the rim, and the rim is a polar set.

**The lattice form (checked T1, M = 1, 2, 4, 7).** Keep the cone's cells. Between neighbouring columns of N and N − 1 cells, replace the fixed-depth links by links that pair the fractional-depth intervals of the two columns. Each such link carries rate (κ_h/N_long) × N_long N_short × (overlap of the intervals). The links:
- are symmetric, so the motion stays reversible;
- move at most one column and one level;
- keep the total rate between the two columns, and with it the folded drift (identical to 10⁻¹²);
- give every cell of a column the same exit rate to each neighbouring column.

So the fold is exactly self-contained (in-coupling ≤ 1.5 × 10⁻¹⁵). The fixed-depth cone has in-coupling 1.0 to 1.75.

## 3. Theorem 2: the three fold-intrinsic channels (on paper)

Write the motion's horizontal coordinate as the process U_t = u(X_t). It has three parts:
- a drift b_h, the sideways part of ∇·K + K∇log m;
- a diffusion matrix K_hh;
- a push at the walls along the horizontal part ν_h of the reflection direction.

For a reversible diffusion, the fold is self-contained for every starting density (equivalently, by the memory report's Theorem 2, the stationary lift is preserved) **if and only if** three conditions hold:
- **(D1)** K_hh does not depend on depth along any column;
- **(D2)** b_h does not depend on depth;
- **(D3)** ν_h = 0 at both ends of every column: the conormal K n there points along the column.

*Proof.* Apply G to a lifted density m(u, d)c(u)/m̄(u).
- In the interior it gives ∇·(m K_hh ∇c) + ∂_d(m K_vh ∇c).
- That must be proportional to m along each column for every c(u). Matching the second-derivative terms gives (D1); matching the first-derivative terms gives (D2).
- The lifted density must also satisfy the wall condition n·K∇c = 0 for every c(u), which gives (D3). ∎

**Each channel is invariant** under every fold-preserving change of coordinates, because U_t and its equation are untouched. The domain's shape is not invariant.

**The lattice counterpart** is Dynkin's criterion. Every cell of a column must have the same total rate to each other column. It holds on any graph, regular or not.

**In the fixed-depth class**, ν_h = K_hh ∇(end depth). So (D3) fails exactly at slanted ends. The cone violates it at the side everywhere off the axis. The cylinder never does.

## 4. Theorem 3: the geometric memory law in the fixed-depth class

*Assumptions:* K_hv = 0, K_hh = κ_h(u) independent of depth, m = m(u) independent of depth (so D1 and D2 hold), any κ_v(u, d) > 0, and fast mixing along the columns. Let F = (d − a)/w and v = (1 − F)∇a + F∇b, the horizontal slope of the surface of constant fractional depth. Then, at first order in κ_h/κ_v:

  ∂_t p = ∇·( κ_h m w (I − (κ_h/w) Γ) ∇(p/(m w)) ),  Γ = ∫_a^b v vᵀ / κ_v dd.

With m constant this is ∇·(κ_h w (I − (κ_h/w)Γ)∇(p/w)). The first draft wrote that form for every m(u). That is wrong unless m is constant, because the folded equilibrium is m w (found by the adversarial check).

*Proof (on paper).* At each end, the out-coupling is a wall source κ_h ∇(end)·∇c. The in-coupling reads the trace at each end with sign ±. Pairing them through the column's mean-zero Green function gives:
- G_aa = ∫(1 − F)²/κ_v at the slanted end;
- G_bb = ∫F²/κ_v at the other end;
- G_ab = −∫F(1 − F)/κ_v between the ends.

They combine into ∫((1 − F)∇a + F∇b)²/κ_v. ∎ Γ is positive semi-definite, and it vanishes exactly when ∇a = ∇b = 0.

**Checks of the law:**
- *The cone:* v = (1 − F)û and Γ = ûûᵀ ∫(1 − F)²/κ_v.
  - On the lattice the per-link factor is exactly −κ_h Σ_l (1 − l/N)²/c_l /(N − 1), with any vertical rates c_l (checked T2a, to 10⁻¹⁵).
  - With unit rates this is (N − 1)(2N − 1)/(6N) (T2b).
  - The continuum limit with κ_v = 1 + 3x² is −0.27430. The lattice sum for 10 to 640 cells gives −0.26406 to −0.27415 (T2c). These are values of the exact lattice formula of T2a, not separate runs of lattice generators.
- *Agreement with known results.* For isotropic diffusion with small slopes, the same structure gives Zwanzig's w′²/12 for symmetric walls. It also gives Bradley's y₀′² + w′²/12 for a sloped midline, and (a′² + a′b′ + b′²)/3 in general. With uniform κ_v, Γ/w = (a′² + a′b′ + b′²)/(3κ_v).
- *Both ends slanted (checked T2d, T2e).*
  - Tilted channel (a′ = b′ = 1, equal column lengths): factor −κ_h/κ_v.
    - On the lattice this is exact at every N for profiles whose link differences are locally linear, since G_tt + G_bb − 2G_tb is the end-to-end resistance N − 1.
    - Because the two ends slope the same way, adjacent links share hidden content. So for a sharp step the lattice factor differs: −0.58 to −0.66 for N = 4 to 40, per the adversarial check.
  - Double cone (a′ = −b′): −κ_h/(3κ_v) in the limit. The closed-form sum gives 0.3325 at N = 400; lattice generators were checked up to N = 20.
- *Effective slope (on paper).* Stretching depth, d ↦ λd, keeps the fold and the class. It multiplies end slopes by λ and κ_v by λ². So Γ/w depends on slopes and anisotropy only through slope × √(κ_h/κ_v). A cone of half-angle α with anisotropy κ_v/κ_h is the same, for the fold, as a different cone with isotropic motion.

**The kernel's onset is a local fingerprint.**
- *At a slanted end (checked T4a).* At short lags the end channel's kernel is K(s) ≈ κ_h²|∇a|² (1/√(πκ_v,end s) − 1/w), where κ_v,end is the vertical diffusivity *at the slanted end*. With κ_v rising from 2 at the end, the kernel matches this prediction to within 0.7 to 1.6% at the three shortest lags. Using the column-average diffusivity instead is off by 14 to 15% and is rejected.
- *For smooth bulk variation (T4b),* the kernel is finite at zero lag.
- *On the full cone lattice (T4c),* the off-axis kernel equals κ_h² times the column's end kernel, to within 0.3 to 4.4% across the lags.

## 5. Theorem 4: order in the wavenumber and behaviour under refinement (checked T3)

Use diffusive scaling: spacing h = 1/M, rates κ/h², κ_h = 1, κ_v = 10. Let r be the ratio of first-order memory to drift for a wave of fixed physical length.

| Domain and motion | r as the wave shortens | r under refinement | Channel |
|---|---|---|---|
| flat cylinder, uniform rates | 0 | 0 (exactly, 2 × 10⁻³²) | none |
| flat cylinder, smooth depth-varying sideways rate | ∝ q² (fourth order; exact form λ_q) | finite: −0.0481, −0.0495, −0.0499, −0.0500 | D1 |
| flat cylinder, random depth pattern (same for all column pairs) | same form | fades like 1/M (slope −1.12) | D1 at the lattice scale |
| flat cylinder, 30% of links missing independently | — | first-order estimate grows like M (slope +0.95); **exact** memory finite, 6–8%, with duration shrinking like M^−1.4 | Dynkin defects at density O(1) per column |
| cone, fixed-depth links | constant (second order) | −0.0300, −0.0315, −0.0324, −0.0328 → −1/30 | D3 at the side |
| cone, fibre-following links | 0 | 0 | none |

So general coarse-graining theory reproduces the cone's result: Dynkin gives the qualitative statement, and defect × Green × defect gives the first-order formula. What it does not say is which irregularities leave genuine memory under refinement.

**The exact (all-order) memory and its duration, under refinement (checked MT1–MT3).** Same scaling, one smooth wave; the mean memory time is the kernel's first moment over its integral.

| M | cone: memory/drift | cone: mean memory time | random links: memory/drift | random links: mean memory time |
|---|---|---|---|---|
| 8 | −0.0280 | 3.6 × 10⁻³ | −0.061 | 3.1 × 10⁻³ |
| 16 | −0.0291 | 2.5 × 10⁻³ | −0.063 | 1.3 × 10⁻³ |
| 24 | −0.0296 | 2.1 × 10⁻³ | −0.063 | 6.7 × 10⁻⁴ |
| 32 | −0.0300 | 2.0 × 10⁻³ | −0.072 | 4.1 × 10⁻⁴ |
| 40 | −0.0302 | 1.9 × 10⁻³ | −0.078 | 3.4 × 10⁻⁴ |

The cone's duration converges; its successive changes shrink about like 1/M, which points to a limit near 1.5 × 10⁻³. The random-link duration falls like M^−1.4. The answer, for these test families:
- **A defect lined up along a surface** (the cone's side, or any slanted end) gives memory of diffusive order, with a refinement-invariant size and a finite duration: genuine memory in the continuum.
- **A defect coherent in depth but repeated in every column pair** gives fourth-order memory that is finite or fading.
- **Incoherent defects at density O(1)** give memory of finite size whose duration shrinks to zero. In the continuum it becomes an instantaneous correction to the folded law's coefficient, which is homogenisation, not memory. The first-order formula misses it entirely, because the memory is carried by sideways transport of hidden content, not by mixing along the columns.

Smooth variation of the sideways diffusivity that depends on both position and depth would act through D2 and give diffusive-order memory on a flat cylinder too, but with a regular kernel. This is on paper only, not checked here.

## 6. Theorem 5: the hidden information prediction needs (checked T5)

Let H be the hidden generator and N the in-coupling. Write f(t) = N e^{Ht} q₀ for the unresolved-start term of the exact law. The number of linear functionals of the hidden start that reproduce f on [0, T] to relative accuracy ε is k(ε, T), the count of singular values of the map q₀ ↦ f above ε times the largest.

For reversible motion, H is self-adjoint and negative definite on the hidden directions, with relaxation rates in [λ, Λ]. The infinite-horizon Gramian W then solves HW + WH = −NᵀN, a right-hand side of rank r = rank N. By Beckermann and Townsend (2017, Zolotarev bounds for displacement structure):

  k(ε, ∞) ≤ r (1 + ⌈log(4Λ/λ) · log(4/ε²) / π²⌉).

For finite T the right-hand side has rank at most 2r, which doubles the bound. W_T grows with T in the Loewner order. So the number of singular values above a *fixed* threshold never falls as T grows. The relative count k(ε, T) can fall, because the largest singular value grows too. With rates 1 and 10⁶ and ε = 10⁻², it goes 2, 2, 2, 1, 1, 1 as T grows (checked T5b, found by the adversarial check). The error this leaves in the folded density over [0, T] is at most of order √T times ε times the largest singular value, through the exact law's propagator.

**Results.** For the fixed-depth cone lattice (κ_h = 1, κ_v = 10, diffusive scaling):

| M | hidden numbers | coupling rank r | Λ/λ | needed at ε = 10⁻², 10⁻⁴, 10⁻⁶ (T = ∞) | needed at ε = 10⁻⁴, by horizon 10⁻⁴, 10⁻³, 10⁻², 10⁻¹, ∞ |
|---|---|---|---|---|---|
| 4 | 16 | 7 | 8 | 15, 16, 16 | 12, 15, 16, 16, 16 |
| 8 | 64 | 15 | 26 | 40, 58, 64 | 29, 48, 58, 58, 58 |
| 12 | 144 | 23 | 55 | 72, 111, 132 | 61, 91, 110, 111, 111 |

- **The bound on these cones.** All counts lie within the bound, but at these sizes that is no test: the bound exceeds the number of hidden directions (T5a). On these uniform cones the counts also grow with the horizon (T5b).
- **The cylinder and the fibre-following cone** have r = 0, so nothing is needed at any accuracy or horizon (T5c). This rests on a rank tolerance that is valid at these rates but fragile at extreme rate ratios.
- **One column coupled at its end.** With 25 to 400 cells it needs 6–9, 10–19 and 13–27 numbers at the three accuracies.
  - The counts lie within the non-vacuous bound 1 + log(4N²) log(4/ε²)/π² (16, 28 and 41 at N = 400).
  - They keep growing slowly with N: 800, 1600 and 3200 cells give [10, 20, 30], [11, 22, 33] and [11, 24, 36] (from the adversarial check).
  - The continuum values, by quadrature, are 12, 39 and 82 (T5d).
  - On paper: in the continuum the column's operator is Hilbert–Schmidt, so the count is finite for each ε. That alone gives only a polynomial bound in 1/ε. The log² growth the values suggest is not proved here.

## 7. The decisive statement

**Theorem (cone against cylinder).** The fold's memory does not depend on the domain's shape as such. It depends on the motion's three fold-intrinsic channels (Theorem 2), and every fold-preserving straightening carries one shape onto the other (Theorem 1). Within the fixed-depth class, where the motion's reflection is along the walls' own conormal, the shape does decide:
1. **Slanted ends force memory.** A slanted end violates (D3) wherever it slants. Flat ends never do.
2. **Its first-order law is κ_h Γ.** Γ = ∫ v²/κ_v, with v the slope of the fractional-depth surfaces. It is exact on the lattice at every refinement and has a continuum limit.
3. **Its form identifies it.** It has a half-order onset whose coefficient is local to the slanted end, and a finite duration set by the column-crossing time. Order in the wavenumber alone does not identify it: on a flat cylinder, a sideways diffusivity varying with position and depth also gives diffusive-order memory (on paper), though with a regular onset.
4. **The generic irregularities do not reproduce it.**
   - Depth-varying sideways rates on a flat cylinder give fourth-order memory.
   - Incoherent random defects give memory of finite size whose duration shrinks to zero under refinement, so homogenisation, not memory, in the continuum (MT1–MT3).
5. **It is not invariant under every change of motion.**
   - It survives changes of anisotropy and of the vertical diffusivity profile, with a changed coefficient.
   - The cylinder's freedom from memory needs the sideways diffusivity to be independent of depth.
   - It is removed by motions whose reflection at the slanted wall points along the column.

So the cone's distinctive memory is a property of **slanted ends met by fixed-depth motion**, not of the cone. A tilted channel with equal columns has more of it, and the cone with fibre-following motion has none.

## 8. What separates geometry from generator, rates and observation map

| Change | Effect on the cone's memory | Effect on the cylinder |
|---|---|---|
| anisotropy κ_h/κ_v | coefficient ∝ slope² κ_h/κ_v; never zero | stays zero |
| vertical diffusivity profile κ_v(d) | weight 1/κ_v, concentrated at the slanted end | stays zero |
| sideways diffusivity varying with depth | adds a fourth-order part (D1) | gains the same fourth-order part |
| sideways diffusivity varying with position and depth together | adds a D2 part, diffusive-order with a regular kernel (on paper) | gains the same |
| sideways–vertical coupling at the wall (K_hv ≠ 0) | can cancel D3: no memory (Theorem 1, T1) | can create D3: the cone's memory exactly |
| the fold (observation map) | not altered here. The fibration is part of the invariant data: changing which lines are summed would change which ends count as slanted | — |

## 9. Known results and what is new

**Known:**
- Fick–Jacobs and its corrections: Zwanzig 1992; Reguera and Rubí 2001; Kalinay and Percus; Bradley 2009, whose y₀′² + w′²/12 Theorem 3 reproduces; Martens et al. 2011;
- Dynkin's criterion and the projection-operator method;
- Beckermann and Townsend 2017 on the singular values of displacement-structured matrices;
- Hilbert–Schmidt and Zolotarev bounds.

The first-order coefficient for constant κ_v is the known small-slope correction, after the depth rescaling.

**New here:**
- the straightening theorem as a statement about the fold, and its fibre-following lattice;
- the three fold-intrinsic channels and their invariance;
- the Γ representation with variable vertical diffusivity, and its exact lattice identities at every refinement;
- the classification under refinement, including the finite size but shrinking duration of the memory from incoherent random defects;
- the local half-order fingerprint;
- the application of the Zolotarev bound to the fold.

None of these was found in a short search; some may be known in other words.

## 10. Limits

- Every continuum statement is on paper (Theorems 1–3, the D2 remark and the Hilbert–Schmidt count). The lattices are the two-dimensional meridian slice.
- Theorem 3 assumes D1 and D2 hold, that is, sideways motion independent of depth. Mixed cases add their channels; their cross terms at first order are not computed.
- The refinement table uses one set of rates and a few random draws.
- For incoherent defects, the exact memory size and duration were computed for one family (30% missing links, three draws, up to M = 40), at one wave. The homogenisation reading rests on the shrinking duration, not on a proof.
- The information bound counts linear functionals of the hidden start, for the unresolved-start term. Nonlinear summaries are not considered. The log² growth of the continuum count is not proved. The rank tolerance used is fragile at extreme rate ratios.
- Theorem 2's "if" direction needs a routine domain argument that is not written out.

## Adversarial check

A single mathematical adversary, a separate subagent on Opus 5.5, attacked the first version. Its report is [ADVERSARY.md](ADVERSARY.md), with its scripts `adv_*.py` beside it. I reran `adv_t3e.py`, `adv_t5mono.py` and `adv_t5d_cont.py` myself and got its numbers. Its findings, and what was done:

1. **Error.** "The count never falls as the horizon grows" is false for the relative count. **Done:** restated for a fixed threshold; planted check T5b added.
2. **Error, as a conclusion.** Random missing links do not "lack a continuum memory law": the exact memory stays finite, and only the first-order estimate grows. **Done:** §5 rewritten. I added `memory_time.py`, which shows the duration of that memory shrinking under refinement while the cone's converges. That is the distinction that survives.
3. **Error.** "Settled at 9." **Done:** §6 corrected with the finer and continuum counts.
4. **Check that cannot fail.** T5a's bound is vacuous at the cone sizes tested. **Done:** said so, in the check's label as well.
5. **Error unless m is constant.** The law in Theorem 3. **Done:** corrected to ∇·(κ_h m w(I − κ_hΓ/w)∇(p/(m w))).
6. **Overstated.** "Cannot be produced" and "survives every change of diffusivity". **Done:** §7 and the summary restated. Order alone does not separate; onset and duration do. The cylinder is memory-free only for depth-independent sideways diffusivity.
7. **Overstated.** The cylinder copy of the cone is degenerate at the rim. **Done:** qualified in §2, with the uniformly elliptic memory-free cone diffusion added.
8. **Gap.** The log² claim. **Done:** marked as not proved.
9. **Overstated.** "Exact at every N" for the tilted channel holds for locally linear profiles. T2c and T2e are closed-form sums. **Done:** both corrected.
10. **Minor.** R1's minimum, R3a's unused random rates, R6's gap being an identity. **Done:** the table corrected.
11. **Fragile.** The rank tolerance. **Done:** noted in §6 and the limits.

**What it tried and could not break:**
- the algebra of Theorem 1, and the T1 check;
- Theorem 2's "only if" direction, its continuum use and its invariance;
- Theorem 3's derivation, the cross term, the agreement with Zwanzig and the asymmetric-channel form, and the effective-slope statement;
- T2a, T3a–d and T4a, T4c;
- that T3e's first-order growth is not an artefact of the test wave;
- the hypotheses of the Beckermann–Townsend bound, the doubling at finite horizon, and r = 2M − 1;
- R2, R3b, R4, R5, R7 and R8.

No second review was run on this corrected version, and the added duration check (MT1–MT3) has not been reviewed.
