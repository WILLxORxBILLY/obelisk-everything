# Results: the cone's own switch (tracker #169)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `brief.md` in this folder. Reviewer: starscream (not yet run). Nothing here is adopted, no law is chosen, and nothing is read as, or measures, activation. Uniform places, sharp casting and a uniform share sent back are examples that isolate the geometry. No meaning is proposed for any held item, for the 45° angle, or for the number 2 that appears below. Nothing is committed.

## The picture first

Cut the cone through its axis and look at one half. Name a surface point by its distance ρ from the axis: ρ = 0 is A, ρ = 1 is the rim. The places whose two arms both land fill the triangle beside the surface. Relabel each place by its two cast points: x = its down point, y = its across point. Then the triangle is simply "y at or below x":

```
 down point x ->   0 ......................... 1
 across y = 0    [ ½ ][ 1 ][ 1 ][ 1 ][ 1 ][ 1 ]
            .          [ ½ ][ 1 ][ 1 ][ 1 ][ 1 ]
            .               [ ½ ][ 1 ][ 1 ][ 1 ]      each square: one place cell,
            .                    [ ½ ][ 1 ][ 1 ]      weighted by how much of it
            .                         [ ½ ][ 1 ]      lies in the triangle
 across y -> 1                             [ ½ ]
```

A pattern φ along the surface goes back to every place (a place hears p·φ at its down point plus (1 − p)·φ at its across point), the places send it out again, and it lands back on the surface. That is the round trip seen from the surface. The question is which pattern comes back strongest, and how strongly.

**Before and after, in plain words.** With an even split (half down, half across) the pattern that comes back strongest is *level*: the same at every height, returned at half its strength; every pattern whose ups and downs cancel comes back at a quarter. So at an even split the first thing to light up is the whole surface at once, evenly. Now tilt the split to 70% down. The strongest pattern is no longer level: it *rises toward the rim*, about 6.7 times stronger at the rim than at A, and it comes back at 0.56 of its strength instead of 0.5. With 70% across it is the mirror image, leaning toward A. So changing the split does not just change a number; it changes *where the first self-sustained pattern lives*. The switch itself, through C-044, is "gain × share sent back × that strength passes one": at an even split, gain times share must pass 2.

## The encoding (what was proved about)

- **Continuum** (`contM`). For ρ in [0, 1], (M φ)(ρ) = p·∫ over the places whose down point is ρ (radius ρ, heights 1 − ρ to 1, as in `ArrivalProfile.down_section`) of what they hear back, plus (1 − p)·∫ over the places whose across point is ρ (height 1 − ρ, radii ρ to 1, `ArrivalProfile.across_section`) of what they hear back; a place at (r, h) hears p·φ(r) + (1 − p)·φ(1 − h) (`backK`). Places are uniform in area, the pairing on the surface is ∫₀¹ dρ, the share sent back is 1.
- **Lattice** (`latA`). The surface is cut into n equal cells with midpoints ρ_k = (k + ½)/n. A place cell (i, j) has its down point in cell i and its across point in cell j, and weight `tri(i, j)` = the exact share of that square inside the triangle: 1 if j < i, ½ if j = i, 0 if j > i. Then latA(k, l) = (1/n)·Σ_z tri(z)·castK(z, k)·castK(z, l), with castK the shares p and 1 − p. This is the cell-average (Galerkin) discretisation of the continuum operator: the place weights are exact areas in units of 1/n², read per unit length 1/n.
- **Tie to `SurfaceLoop.loopM`.** The place-to-place round trip is `placeT K a w0 σ x y = loopM K (fun _ => w0) (fun _ => σ) x y * a y`: C-044's overlap round trip with K the sharp-casting shares, constant patch weight w0 (= 1/n, the patch length), share σ at every patch, then multiplied by the sending place's area a. Because of the half-weighted diagonal places it is loopM times a diagonal, not loopM itself; so the threshold uses `SurfaceLoop.switch_on_iff` (two vectors), not `switch_on_iff_symm`.

## Statement by statement

**1. The form of the round trip. TRUE, proved for the lattice (exactly) and the continuum.**
- Lattice: `gram`: Σ_z tri(z)·castK(z,k)·castK(z,l) = [k = l]·(p²(k + ½) + (1 − p)²(n − k − ½)) + p(1 − p), for every p and n. Hence `latA_eq`: latA(k, l) = [k = l]·m(ρ_k) + p(1 − p)/n (needs n > 0), and `latA_apply`: (latA φ)_k = m(ρ_k)·φ_k + (c/n)·Σφ, with m(ρ) = p²ρ + (1 − p)²(1 − ρ), c = p(1 − p). The lattice value of m at the midpoint is exact, not approximate; the key is tri(k, l) + tri(l, k) = 1 (`tri_swap`), which forces the half weight on the diagonal. Also `latA_symm`, `latA_nonneg` (0 ≤ p ≤ 1).
- Continuum: `contM_form`: for φ continuous on [0, 1] and ρ ∈ [0, 1], contM p φ ρ = m(ρ)·φ(ρ) + p(1 − p)·∫₀¹ φ. The derivation in the brief is correct.
- Exact small cases (rational arithmetic, `numerics/check.py`): the Gram identity holds for n = 1 to 6 and p ∈ {0, 1/3, 1/2, 7/10, 1}.

**2. Even split. TRUE.**
- Lattice, every n ≥ 1: the level pattern comes back exactly ½-fold (`half_const`); every pattern with zero total exactly ¼-fold (`half_zero_sum`); these are the only values (`half_spectrum`: any eigenvalue is ½ or ¼); the quadratic form is ¼|φ|² + (1/(4n))(Σφ)² (`half_quad`) and at most ½|φ|² (`half_bound`), with equality exactly when φ is level (`half_bound_eq_iff`, via the identity Σ_kΣ_l (φ_k − φ_l)² = 2(n|φ|² − (Σφ)²), `lagrange`).
- Continuum: level pattern ½-fold (`contM_half_const`), zero-average pattern ¼-fold (`contM_half_zero`), quadratic form bound ∫φ·Mφ ≤ ½∫φ² for continuous φ (`contM_half_rayleigh`). The continuum *equality case* (only level patterns) is **not proved in Lean**; it follows on paper from ∫φ·Mφ = ¼∫φ² + ¼(∫φ)² and ∫(φ − ∫φ)² = ∫φ² − (∫φ)².

**3. Uneven split. TRUE, including "μ is the largest value", for both lattice and continuum.**
- Continuum, 0 < p < 1, p ≠ ½, with a = (1 − p)², b = p², c = p(1 − p), E = exp((b − a)/c) (`tExp`, `muC`): μ = (bE − a)/(E − 1) lies above both a and b (`muC_gt`); (μ − a)/(μ − b) = E (`muC_ratio`); μ solves c·∫₀¹ dρ/(μ − m(ρ)) = 1 (`muC_secular`); the pattern 1/(μ − m) is returned μ-fold at every ρ ∈ [0, 1] (`contM_eigen`); and for every continuous φ, ∫φ·Mφ ≤ μ∫φ² (`contM_rayleigh`, which needs only μ > a, μ > b and the secular equation). So μ is the largest value of the quadratic form over continuous patterns, attained by 1/(μ − m). The proof is one line of algebra: c(∫φ)² ≤ ∫(μ − m)φ², from 2tφ ≤ (μ − m)φ² + t²/(μ − m) with t = c∫φ.
- The limit: μ → ½ as p → ½ (`muC_tendsto`, on the punctured neighbourhood of ½).
- Lattice, 0 < p < 1, every n ≥ 1 (`lattice_top`, from the general `rk1_top`): there is μ_n with c/n·Σ_k 1/(μ_n − m(ρ_k)) = 1, max_k m(ρ_k) + c/n ≤ μ_n ≤ max_k m(ρ_k) + c; the pattern 1/(μ_n − m(ρ_k)) is positive and returned μ_n-fold; μ_n bounds the quadratic form; every eigenvalue is at most μ_n.
- Lattice against continuum (`lattice_le_cont`, via `midpoint_sum`, `cell_midpoint`, `rk1_bound_of_secular_le`): for p ≠ ½ every lattice value is at most the continuum μ (the midpoint rule underestimates the integral of the convex function 1/(μ − m)). At p = ½ the lattice value is exactly ½ for every n.
- Numbers (`numerics/check.log`): μ = 0.513731, 0.559957, 0.810110 at p = 0.6, 0.7, 0.9; the lattice gives 0.513726 / 0.559926 / 0.806273 at n = 60 and 0.513731 / 0.559956 / 0.809542 at n = 300, always below μ. μ is symmetric under p ↔ 1 − p.

**4. Through C-044. TRUE for the lattice; the continuum is outside C-044's theorems and nothing is claimed there.**
- General form (`weighted_switch_iff`): finite places X (non-empty) and patches S; shares K ≥ 0; place areas a > 0; patch weight w0 ≥ 0 and share σ ≥ 0 at every patch; a surface pattern ψ whose returns are positive at every place (Σ_s K x s ψ s > 0); ψ an eigenvector of the surface Gram w0·Σ_x a·K·K with value μ; a response g in C-044's class `Response g γ` (non-decreasing, zero at zero, bounded, g(y)/y strictly decreasing, slope γ at zero). Then the undriven place loop `loopMap (placeT K a w0 σ) 0 g` has a non-negative, non-zero state **exactly when γ·σ·μ > 1**. It is `SurfaceLoop.switch_on_iff` with left vector a·(Kψ) and right vector Kψ, both exact eigenvectors of the place round trip with value σμ (`push_eig`).
- The cone (`cone_switch_iff`): places = the lattice cells in the triangle (`Place n`), K = `coneK p`, a = `coneA` (1 or ½), w0 = 1/n, n > 0, 0 < p < 1, σ ≥ 0: there is μ_n (the lattice top of statement 3, with its positive pattern and its bound) such that a self-sustained state exists exactly when γ·σ·μ_n > 1. At an even split (`cone_switch_half`): exactly when **γ·σ > 2**, for every n.
- So the brief's "γ·s·μ = 1" is the boundary; the statement proved is strict (> 1 for a state; at = 1 there is none). The continuum version "γ·σ·μ > 1 with the continuum μ" is not a theorem here; what is proved is that the lattice threshold gain 1/(σμ_n) is never below the continuum value 1/(σμ) (`lattice_le_cont`), and equals 2/σ at the even split.

**5. The first pattern to light. TRUE.** Level at an even split (`pattern_half`); with p > ½ the pattern 1/(μ − m(ρ)) strictly rises from A to the rim (`pattern_lt`), with p < ½ it strictly falls (`pattern_gt`); on the lattice the same along the cells (`lattice_pattern_strictMono`, `lattice_pattern_strictAnti`, using `mid_strictMono`). The ratio rim to A is (μ − a)/(μ − b) (`pattern_ratio`), which for the continuum μ is E = exp((2p − 1)/(p(1 − p))) (`muC_ratio`): 6.72 at p = 0.7 (the brief's 6.7), 7251 at p = 0.9. On a lattice the end-cell ratio is smaller and converges slowly when E is large (912 at n = 300, p = 0.9).

**6. How this sits with C-054. TRUE, exact.** C-054's arrival line under uniform sending is the round trip applied to the level pattern, because every place hears exactly 1 back from a level pattern: M·1 = `sharpDensity` p ρ = pρ + (1 − p)(1 − ρ) (`contM_one`). And that line is m plus a constant: pρ + (1 − p)(1 − ρ) = m(ρ) + p(1 − p) (`sharpDensity_eq`); equivalently m is the arrival line with each part weighted again by its own share (p·pρ + (1 − p)·(1 − p)(1 − ρ)). On the lattice, the arrival per unit length at cell k is exactly the line at the midpoint (`lattice_arrival`), and the round trip applied to the level pattern gives the same (`lattice_ones`).

**7. Limits.**
- *Flat-slice count.* Everything above counts places in one flat slice.
- *Round the axis* (places uniform in volume, returns per unit area of surface, C-054 item 6's count; constants per unit angle). **Form proved** (`contM3_form`): (M₃φ)(ρ) = [(p²ρ² + (1 − p)²(1 − ρ²)/2)·φ(ρ) + p(1 − p)·(ρ∫₀^ρ φ + ∫_ρ^1 xφ(x)dx)] / (√2ρ); applied to the level pattern it is C-054's per-area arrival (`contM3_one`). **Proved**: the part that returns a pattern to its own patch, (p²ρ² + (1 − p)²(1 − ρ²)/2)/(√2ρ), grows without bound toward A whenever p < 1 (`contM3_diag_unbounded`). **Argued, not in Lean**: since the rest of the round trip is non-negative on non-negative patterns, a pattern concentrated near A comes back with arbitrarily large strength, so round the axis the round trip has no largest value and in the continuum every positive gain switches on. Numerically on a lattice (`numerics/axis.log`) the largest value grows in proportion to the number of cells (2.56, 5.03, 10.01, 20.01 at n = 10, 20, 40, 80, p = ½) and the lit pattern piles up at A. At p = 1 (nothing across) it stays bounded. Which count is right is the same open question C-054 left: what a "unit of surface" and a "uniform" spread of places are.
- *Sharp casting only.* Under even smearing (each place's sending spread evenly over its strip, C-054 item 2) the round trip is an integral operator with the positive symmetric kernel k(ρ, σ) = ln[M(1 − m)/(M − m)], m = min(ρ, σ), M = max(ρ, σ) (derived on paper from ∫∫ over places with down point ≥ M and across point ≤ m of 1/(x − y)²; logarithmic on the diagonal). **Not in Lean.** Checked numerically: the kernel against a direct double integral, and its row integral against the entropy curve of C-054 item 2 (as it must be: the round trip of the level pattern is the arrival). Its largest value is about 0.60 (0.5999, 0.6007, 0.6011 at 100, 200, 400 cells; crude treatment of the diagonal), with a pattern that vanishes at A and the rim and peaks mid-height. It does not depend on p.
- *p = 0 or 1.* Not covered: the rank-one part vanishes, the round trip is multiplication by m, and its top pattern sits at one end only, which C-044's two-vector theorem (positive left vector) does not reach.

**8. Anything false in the brief's derivation. Nothing false; one clarification.** The continuum form, the even-split values, the formula for μ, μ > max(a, b), the eigen-pattern and the ratio are all correct. The brief's numerical lattice is a different, coarser one: its 0.4917 at p = ½ and n = 60 is exactly (n − 1)/(2n) = 59/120, which is what a lattice *without the diagonal places* gives (checked: 1/4, 1/3, 0.491667 at n = 2, 3, 60). That lattice reproduces all of the brief's numbers: 0.4917, 0.5516, 0.7979 at p = 0.5, 0.7, 0.9 and the rim-to-A ratio 6.37 at p = 0.7 (`numerics/brief_lattice.py`, `brief_lattice.log`). With the diagonal cells weighted by their exact area (½) the even split gives exactly ½ for every n, and the uneven values sit much closer to μ (0.559926 against 0.5516 at p = 0.7, n = 60). The brief's ratio 6.4 against 6.7 is lattice error of the same kind (6.645 at n = 300 with exact weights).

## What this does not establish

- Nothing about real expression: every place sends the same, and every patch sends back the same share. Non-uniform places or shares change m and c and are not treated.
- Only the largest value and its pattern; the rest of the spectrum for p ≠ ½ is not described (for p = ½ it is: only ¼ besides ½).
- The continuum threshold through C-044 is not a theorem (C-044's loop is finite); only the lattice instance and the lattice-below-continuum comparison are.
- Round the axis: the "no largest value" conclusion is argued, not proved; the smeared operator is numerical only.
- The constant 2 at an even split is a property of this encoding (sharp casting, uniform area, flat slice). It is not proposed as a meaning of anything.

## How to check

```sh
cd theory/proofs/lean
lake build Obelisk.ConeSwitch
lake env lean check/ConeSwitchAxioms.lean
python3 -I records/runs/20261112-cone-switch/numerics/check.py    # from the repository root; exact lattice cases, numbers, smearing
python3 -I records/runs/20261112-cone-switch/numerics/axis.py     # round the axis on a lattice
```

## Build receipt

- Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b); Mathlib `5ed2965256430c3649e86755f9576b54eca72435` (built locally; nothing downloaded, no cache fetch, `OBELISK_FETCH_CACHE` not set).
- Repository HEAD at the final build: `7e0f00b85c1faa748cff92c03ba8a7ddcdf4aaa7` (branch `claude/session-e13cf057-20261111`); the new files are uncommitted. Neither `SurfaceLoop.lean` nor `ArrivalProfile.lean` changed between the brief's commit `fb233de6` and this HEAD.
- `lake build Obelisk.ConeSwitch` (06:06:58Z to 06:07:04Z, 2026-11-12): exit 0, "Build completed successfully (8951 jobs)". No warning in `ConeSwitch.lean`; the log's 43 warnings are replayed from the existing modules `Interior`, `CircleSegment`, `Cells`. Log `build.log`, sha256 `7fd5953bdad669d6a1ca9561d9473d8e9793a940ea7edb665b4db1904fddb3c6`.
- `lake env lean check/ConeSwitchAxioms.lean`: exit 0; 118 declarations, every declaration the module adds (environment scan, auxiliaries included; no `_redArg`/`_boxed` found): 102 use [propext, Classical.choice, Quot.sound], 2 use [propext, Quot.sound], 13 use [propext], 1 uses none. No `sorryAx`. Log `axioms.log`, sha256 `9d4071ab050f8741ff3747f8db13e7606982c7cf58b65f8318311812195d593e`.
- No `sorry`, `admit` or `axiom` in the module; no comment or docstring line begins with the word `import`. Files: `theory/proofs/lean/Obelisk/ConeSwitch.lean` (1048 lines, sha256 `c52ea0c5…2ad14`), `theory/proofs/lean/check/ConeSwitchAxioms.lean` (sha256 `adc0f7ea…6116c`).
- Numerics (pure Python, no packages): `numerics/check.py` / `check.log` (sha256 `4aff91fc…a480` / `205fdd2e…496a`), `numerics/axis.py` / `axis.log` (`a0f11ad9…213b` / `8eb13b63…74c4`), `numerics/brief_lattice.py` / `brief_lattice.log` (`e9a483cf…c025` / `26b04ba8…1b83`).

## Not done

- The step in `theory/proofs/reproduce.sh` (the brief forbids editing existing files). Proposed lines for the lead, like the other outside-the-core modules: `lake build Obelisk.ConeSwitch` then `lake env lean check/ConeSwitchAxioms.lean`.
- A conjecture record (C-0xx) is for the lead to write; nothing in `theory/` other than the two new Lean files was touched.
- In Lean: the continuum equality case at p = ½; "no largest value round the axis" beyond the unbounded diagonal; everything about even smearing.

STATUS: done, not run: reproduce.sh step not added (existing file); continuum equality case at an even split, the round-the-axis unboundedness of the whole round trip, and the smeared round trip are paper or numerical only
