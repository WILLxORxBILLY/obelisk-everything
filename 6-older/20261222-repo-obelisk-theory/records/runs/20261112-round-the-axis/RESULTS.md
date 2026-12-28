# Round the axis: is there a threshold at all? Results (tracker #173)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner alpha-trion, reviewer starscream (not yet reviewed). Brief: `brief.md` in this folder. **ADDED candidate encoding, adopts nothing.** Nothing here is approved by Will; no way of counting is proposed for the theory; this says what each count implies. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle, or for A beyond the approved text; no law is chosen. No definition is motivated by Canonicle or any other application.

## The picture first

Take the cone's surface from the top point A (ρ = 0) out to the rim (ρ = 1) and cut it into n equal bands. Every place inside casts a share p straight down and a share 1 − p across, and each surface band sends back the same share σ of what reaches it.

*Before: in a flat slice* (C-057, `ConeSwitch`). Each band is a strip of the same length, and each place counts the same. At an even split the round trip's largest value is 1/2 for every n: the loop switches on exactly when gain times share passes 2, however finely the surface is cut. The first pattern to light is level.

*After: round the axis* (this module). The band at radius ρ is a ring whose area is in proportion to ρ, and a place counts in proportion to its distance from the axis (places uniform in volume). The band nearest A is a tiny ring, area about 1/(2n²), yet every place at the right height casts across onto it, at every distance from the axis; their total volume is about 1/(2n). Read per unit of area, what that ring receives and sends back is about (1 − p)²·n times what it sent. So:

```
            flat slice                          round the axis
  n     largest value  share on A-band     largest value  share on A-band
  10        0.5         level pattern         2.557           0.983
  20        0.5         level pattern         5.027           0.997
  40        0.5         level pattern        10.013           0.9993
  80        0.5         level pattern        20.006           0.9998
                                             (≈ n/4 at an even split)
```

The surviving shape changes, not only a number. In the slice there is a fixed threshold and the first pattern spreads over the whole surface. Round the axis there is no threshold: for any positive gain and any positive share sent back, a fine enough division of the surface sustains itself, and the pattern that does so sits on the one band touching A. If the bands within a fixed distance δ of A are left out, a threshold comes back for every n. With nothing cast across (p = 1) there is a threshold too, and the pattern that lights first sits at the rim.

## Reproduction first

`records/runs/20261112-cone-switch/numerics/axis.py` rerun unchanged: output `numerics/axis_reproduced.log`, byte-identical to `../20261112-cone-switch/numerics/axis.log` (sha256 `8eb13b63…74c4` for both). The four numbers are 2.5570, 5.0268, 10.0129, 20.0064 (rounded in the brief to 2.6, 5.0, 10.0, 20.0).

Exact small cases: `numerics/check.py` (pure Python, `fractions`) builds the lattice Gram form from its definition for n = 1..5 and p ∈ {0, 1/3, 1/2, 9/10, 1} and checks every entry against the closed form of statement 1, the quotient of the band nearest A, and the column sum used in statement 3: all exact. It then checks the proved bounds and the concentration against float power iteration for n = 10..160 (`numerics/check.log`): every computed largest value lies between the proved bounds, and every computed share lies within the proved bound where that bound is below 1.

## Convention (statement 1)

As in `ConeSwitch`: n equal cells, cell k named by its midpoint ρ_k = (k + 1/2)/n (`mid`); write q_k = k + 1/2 (`hq`). A place cell z = (i, j) (down point in cell i, across point in cell j) has area share `tri z / n²` (`tri`: 1 below the diagonal, 1/2 on it, 0 above). Round the axis, per unit angle, with the constants √2 and 2π dropped exactly as `axis.py` drops them:

- `vol z = tri z · ρ_i / n²` (places uniform in volume: area share times the radius, which is the down point's radius);
- `area k = ρ_k / n` (ring area of cell k);
- `gram3 k l = Σ_z vol z · castK z k · castK z l`, `latA3 k l = gram3 k l / area k`.

What plays the part of `1/n` in `ConeSwitch.latA` is `vol / area`. The overlap form is C-044's `loopM` with patch weight `wA = 1/area` (returns read per unit area) and share σ (`axisT`). `latA3` is not symmetric, but it is `S⁻¹G` with G symmetric and S = diag(area), so its values are those of `S^{-1/2} G S^{-1/2}`, the matrix `axis.py` iterates. Its "largest value" is the least λ with `quad G u ≤ λ Σ area_k u_k²` for all u (`IsAreaBound`); `lattice_top3` proves this least λ is attained as a value of `latA3` with a pattern.

Relation to the continuum: `diagAB_ringArea` shows `ConeSwitch.contM3`'s same-patch part equals `diagAB 1 1 p ρ / √2`, so the lattice here is √2 times the continuum normalisation of `contM3`; `Dg_eq_diagAB` shows the lattice same-cell part equals the continuum one at the midpoint less `(1 − p)²/(8n²ρ_k)`. The dropped constants rescale every threshold in γσ by a fixed factor and change no statement below about boundedness or growth.

## Results, statement by statement

Lean module `theory/proofs/lean/Obelisk/RoundTheAxis.lean` (new, 1463 lines, outside the build root, imports `ConeSwitch`, `SurfaceLoop`, `ArrivalProfile`, changes none). Every theorem below is proved with no `sorry` and kernel axioms within {propext, Classical.choice, Quot.sound}.

**1. The lattice round trip round the axis. TRUE, closed form proved.**
- `gram3_eq`: `n³·gram3 k l = [k = l]·diagE k + p(1 − p)·q_max(k,l)`, with `diagE k = p² q_k² + (1 − p)²(n² − q_k² − 1/4)/2`. Hypotheses: none (any n, any real p).
- `latA3_eq`: `latA3 k l = ([k = l]·diagE k + p(1 − p) q_max(k,l)) / (n q_k)`.
- `latA3_mid` (midpoint form): `latA3 k l = [k = l]·(p² ρ_k + (1 − p)²(1 − ρ_k² − 1/(4n²))/(2ρ_k)) + p(1 − p)·ρ_max(k,l)/(n ρ_k)`. Compare `contM3_form`: the kernel `p(1 − p)·max(ρ, x)/ρ` and the same-patch part `(p²ρ² + (1 − p)²(1 − ρ²)/2)/ρ`, up to √2; the lattice adds only the `−1/(4n²)` term.
- `latA3_zero`: the band nearest A, `latA3 0 0 = (1 − p)² n + (4p − 2p² − 1)/(2n)`. Hypothesis `0 < n`.
- Helpers: `col_mid` (`Σ_i tri(i,k)·ρ_i = (n² − q_k² − 1/4)/(2n)`), `tri_max`, `wgram`.

Unlike the flat slice, the off-diagonal part is not rank one (it is `ρ_max/ρ_k`), so there is no secular equation and no closed form for the largest value; statements 2 and 4 bound it instead.

**2. No largest value as the lattice is refined. TRUE, with the constant (1 − p)².**
- `lattice_lower` (hyp. `0 < n`; any p): every area bound λ satisfies `λ ≥ (1 − p)² n + (4p − 2p² − 1)/(2n)`. This is the Rayleigh quotient of the pattern on the band nearest A (`bound_ge_cell`).
- `lattice_upper` (hyp. `0 ≤ p ≤ 1`): `(1 − p)² n + p² + p(1 − p)·hsum n` is an area bound, `hsum n = Σ_{l<n} 1/(l + 1/2)`; `hsum_le`: `hsum n ≤ 2(1 + log n)`. Proof by Schur's test (`schur`) with the pattern `1/q_l`.
- `lattice_top3` (hyp. `0 < n`, `0 ≤ p ≤ 1`): the largest value μ exists as a value of `latA3` with a pattern, every value of `latA3` is ≤ μ, and μ lies between the two bounds. Existence is by maximising the form on the area-weighted unit sphere (`exists_top`, compactness plus a first-variation argument); no spectral theorem is imported.
- `bounds_over_n`: both bounds divided by n tend to (1 − p)², so μ/n → (1 − p)² (any real p for the limits; the sandwich itself needs `0 ≤ p ≤ 1`). At an even split μ ≈ n/4, matching 2.557, 5.027, 10.013, 20.006.
- `no_uniform_bound` (hyp. `0 ≤ p < 1`): for every Λ there is N with every area bound > Λ for all n ≥ N.
- `latA3_eigen_le`: every value of `latA3` lies at or below every area bound.

**3. So no gain is below threshold. TRUE.**
- `axis_switch_on` (hyp. `0 < n`, `0 ≤ p ≤ 1`, `0 ≤ σ`, `Response g γ`, and `1 < γ·σ·(1 − p)²·(n − 1/(2n))`): the undriven loop `loopMap (axisT n p σ) 0 g` has a non-negative non-zero fixed point. Proof: C-044's `switch_on` with the pattern equal to 1 on the column of places casting across onto the band nearest A, which the loop returns at least `σ(1 − p)²(n − 1/(2n))`-fold.
- `axis_switch_eventually` (hyp. `0 ≤ p < 1`, `0 < σ`, `0 < γ`, `Response g γ`): "an n beyond which" means: every n with `n > 2/(γσ(1 − p)²)` has such a state.
- `axis_no_switch` / `axis_no_switch_upper` (hyp. `0 ≤ p ≤ 1`, `0 ≤ σ`, `Response g γ`): no non-zero state while `γσλ ≤ 1` for an area bound λ, in particular the upper bound of statement 2. Both rest on `no_switch_of_surface`, a new general lemma: for any overlap loop `loopM K w σ · a` with positive place weights a and non-negative patch weights w, a bound on the surface form gives no switch (a weighted form of `SurfaceLoop.no_switch_quad`).
- Together: for p < 1 the onset in n lies between `2/(γσ(1 − p)²)` (enough) and the n where `γσ((1 − p)² n + p² + 2p(1 − p)(1 + log n))` first exceeds 1 (needed).
- Uses C-044's class `Response` as given (monotone, zero at zero, bounded, g(y)/y strictly decreasing, slope γ at 0).

**4. Where the pattern lives. TRUE, in a stronger form than suggested: the single band nearest A.**
- `concentrate` (hyp. `0 < n`, `0 ≤ p ≤ 1`, and a pattern u whose quotient is at least `Dg 0`, the same-band part of the band nearest A): `gapN n p · Σ_{k ≠ 0} area_k u_k² ≤ p(1 − p)·hsum n · Σ_k area_k u_k²`, with `gapN n p = p²/(2n) + (1 − p)²(n − 1/(2n)) − p² − (1 − p)² n/3`.
- `top_concentrates`: the leading pattern of `lattice_top3` satisfies that hypothesis, so the inequality holds for it.
- `share_bound_tendsto` (hyp. `p < 1`): `p(1 − p) hsum n / gapN n p → 0`. So the share of the leading pattern's area-weighted square on bands other than the one nearest A tends to zero; its share on that one band tends to one. The weight is `area_k·ψ_k²`, ψ the pattern as density per unit area (equivalently the squared entries of the symmetrised pattern). The bound is useful only once `gapN > 0` and the ratio is below 1: at p = 1/2 it is 0.76, 0.40, 0.22, 0.12 at n = 10, 20, 40, 80, against computed off-band shares 0.017, 0.0033, 0.0007, 0.0002 (`check.log`).
- Numerical observation, not proved: for p near 1 the band nearest A takes over only once (1 − p)² n passes about p²: at p = 0.9 the computed largest value is 0.79, 0.80, 0.81, 0.87, 1.61 at n = 10, 20, 40, 80, 160 and the A-band share 0.008, 0.008, 0.015, 0.57, 0.99. Before that crossover the round trip looks like the flat slice's (largest value near p², pattern toward the rim).

**5. All going down. TRUE, with the exact largest value and an exact switch.**
- `latA3_one`: with p = 1, `latA3 k l = [k = l]·ρ_k` (diagonal).
- `one_top` (hyp. `0 < n`): the largest value is exactly `1 − 1/(2n)` (the rim band, `one_eigen`), it is an area bound (`one_bound`), every value is at most it, and it is < 1. So the round trip is bounded by 1 for every n, with supremum 1 over n.
- `one_switch_iff` (hyp. `0 < n`, `0 ≤ σ`, `Response g γ`): a non-zero state exists exactly when `γσ(1 − 1/(2n)) > 1`.

**6. Which counts give a bounded round trip. TRUE for the same-patch part, as classified; the whole round trip NOT PROVED.**
- `diagAB a b p ρ = (p² ρ^{a+1} + (1 − p)²(1 − ρ^{a+1})/(a + 1)) / ρ^b` (places weighted by r^a, surface by ρ^b; real powers). `diagAB_integral` (hyp. `a > −1`, `ρ > 0`): it is `(p²ρ^a·ρ + (1 − p)²∫_ρ^1 r^a dr)/ρ^b`, the down share from the places whose down point is ρ plus the across share from those whose across point is ρ. `diagAB_flat`: (0, 0) gives C-057's `mLine`. `diagAB_volume`: (1, 1) gives `contM3`'s part (times √2, `diagAB_ringArea`).
- Near A, with some share across (p < 1, a > −1): `diagAB_unbounded`: unbounded (→ +∞ as ρ → 0⁺) whenever b > 0; `diagAB_bounded`: for b ≤ 0 it lies in `[0, p² + (1 − p)²/(a + 1)]` on all of (0, 1].
- Near A, all going down (p = 1): `diagAB_down`: it is ρ^{a+1−b}; `diagAB_down_bounded`: ≤ 1 on (0, 1] when b ≤ a + 1; `diagAB_down_unbounded`: → +∞ when b > a + 1.
- Near the rim: `diagAB_rim`: tends to p² as ρ → 1 for every (a, b) (any real p, a, b). The rim never makes it unbounded.
- So, with any share across, what decides is only how surface is measured: any surface measure that thins toward A like a positive power (b > 0, ring area being b = 1) makes the same-patch part unbounded at A, whatever the weighting of places (a > −1).
- What follows for the whole round trip: where the same-patch part is unbounded, so is the whole (on the lattice, the quotient of a single band is at least its same-band part, as in `lattice_lower`; proved here only for (a, b) = (1, 1)). Where it is bounded (b ≤ 0), a bounded whole round trip is plausible: the cross kernel is `p(1 − p) max(ρ, x)^a / ρ^b`, which for b ≤ 0 and a ≥ 0 is at most p(1 − p) after symmetrising, but this is argued, not proved, and no lattice for general (a, b) is encoded.

**7. What a cut-off near A does. TRUE.**
- `gramCut` (the Gram form with cells of midpoint < δ removed) and `cut_bound` (hyp. `0 ≤ p ≤ 1`, `0 < δ`): area bound `p² + (1 − p)²/(2δ) + p(1 − p)/δ` for every n.
- `cut_no_switch` (same, plus `0 ≤ σ`, `Response g γ`, `γσ(p² + (1 − p)²/(2δ) + p(1 − p)/δ) ≤ 1`): the loop `axisTcut`, in which the cells within δ of A send nothing back (`cutW`), has no non-zero state, for every lattice. This is a statement about the encoding, not a proposal to cut anything.

**8. Anything false. Nothing in the brief is false.** Two sharpenings: the growth constant is exactly (1 − p)² (statement 2), and the concentration holds on the single band nearest A, not only within a fixed distance (statement 4). One qualification the brief did not ask about: for p close to 1 the unbounded growth only shows once n is of order (p/(1 − p))², so a computation at modest n can look as if there were a threshold.

## Assumptions in force

Sharp casting; the triangle of places whose two arms land; equal cells named by midpoints; one half-plane per unit angle; constants √2 and 2π dropped; one share σ for every patch; C-044's `Response` class; overlap round trip `loopM`. "Largest value" means the least area bound, equal to the top value of the symmetrised matrix. All are agent encodings (C-044, C-054, C-057 lineage), none approved by Will.

## What this does not establish

- Nothing about the theory's choice of count. The results say what flat versus round-the-axis counting would imply; Will has approved neither.
- No continuum statement about the whole round trip round the axis beyond `ConeSwitch.contM3_diag_unbounded`; the lattice results are for midpoint cells only.
- The whole round trip for general (a, b) (statement 6) is not proved, nor is any lattice for (a, b) ≠ (1, 1).
- The concentration bound is far from sharp at moderate n; the sharp crossover for p near 1 is numerical only.
- Nothing about dynamics away from fixed points, about σ varying by patch except the cut-off, or about any smearing of the casting.

## Carriers and staleness

No carrier edited (`CLAIMS.jsonl`, `APPROVALS.jsonl`, conjecture records, `reproduce.sh` all untouched, as the brief requires). Candidate for the lead, not adopted: C-057's record and the `ConeSwitch` docstring describe the round-the-axis case as argued and computed; a dated note could point to `Obelisk.RoundTheAxis` for the proved version. Candidate step for `theory/proofs/reproduce.sh` (not added, since existing files are not to be edited):

```
echo "project-build: compiling the added round-the-axis module (tracker #173)"
lake build Obelisk.RoundTheAxis
echo "axiom-report: check/RoundTheAxisAxioms.lean"
lake env lean check/RoundTheAxisAxioms.lean
```

No stale encoding relative to a newer Will decision was found in what this module uses; nothing here touches activation, content identity or height.

## Build receipt

- Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b); Mathlib `5ed2965256430c3649e86755f9576b54eca72435`, built locally; nothing downloaded, no cache fetch, `OBELISK_FETCH_CACHE` not set.
- Repository HEAD at the final build: `e7fe2dca78c4e8cd3193b3c9d885643f865b3e1b` (branch `claude/session-e13cf057-20261111`); the new files are uncommitted. `ConeSwitch.lean`, `SurfaceLoop.lean`, `ArrivalProfile.lean` have no diff against HEAD.
- `cd theory/proofs/lean && lake build Obelisk.RoundTheAxis` (06:46:06Z to 06:46:09Z, 2026-11-12): exit 0, "Build completed successfully (8952 jobs)". No warning in `RoundTheAxis.lean`; the log's 43 warnings are replayed from existing modules (29 `Interior`, 9 `Cells`, 5 `CircleSegment`). Log `build.log`, sha256 `27453ffd2f107f77898d104ca3e7b63eff6124b4824f594e9a5dfe3a34f08f98`.
- `lake env lean check/RoundTheAxisAxioms.lean`: exit 0; 253 declarations, every declaration the module adds (environment scan of the module's constants, auxiliaries and equation lemmas included; no `_redArg`/`_boxed` found): 127 use [propext, Classical.choice, Quot.sound], 13 use [propext, Quot.sound], 113 use [propext], none uses anything else; no `sorryAx`. Log `axioms.log`, sha256 `c2e6cf2c74f7fb84c97c0e800313d8ccb5233e1197c61fb96d41c77c15b0bbf4`.
- No `sorry`, `admit` or `axiom` declaration in the module; no comment or docstring line begins with the word `import`. Files: `theory/proofs/lean/Obelisk/RoundTheAxis.lean` (sha256 `85c2d58d611c72d8bd652a6a9f4a0f0f4126b00d90a5fa3c4977a5def5360e12`), `theory/proofs/lean/check/RoundTheAxisAxioms.lean` (sha256 `007ae0bc915ca1f845f73fa69eee343fe5e714e528102f30e3a94572e3fec2b2`).
- Only the target `Obelisk.RoundTheAxis` was built; no `lake build` without a target; no external prover or remote search was used.
- Numerics (pure Python, no packages): `numerics/check.py` / `check.log` (sha256 `817411a3…5be5` / `cf9d9735…bfe9`); `numerics/axis_reproduced.log` (sha256 `8eb13b63…74c4`).

## How to check

```
cd theory/proofs/lean
lake build Obelisk.RoundTheAxis
lake env lean check/RoundTheAxisAxioms.lean      # every line: propext / Classical.choice / Quot.sound only
cd ../../..
python3 records/runs/20261112-cone-switch/numerics/axis.py      # the four numbers
python3 records/runs/20261112-round-the-axis/numerics/check.py  # exact small cases and bounds
```

## Not done

- Statement 6 for the whole round trip, and any lattice for (a, b) ≠ (1, 1).
- A sharp form of the concentration, and a proof of the crossover for p near 1.
- The `reproduce.sh` step and any carrier note (existing files not to be edited; candidates above).
- Review by starscream.

STATUS: done, not run: whole-round-trip classification for general (a, b) (statement 6 beyond the same-patch part); reproduce.sh step not added (brief forbids editing existing files)
