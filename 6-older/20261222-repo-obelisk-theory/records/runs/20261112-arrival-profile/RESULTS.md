# Results: where on the surface the cast lands, and what that does to the surface (tracker #167)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream. Nothing here is adopted; no law is chosen; uniform sending is an example that isolates the geometry, not a claim about expression; nothing is read as or measures activation; no meaning is proposed for any held item or for the 45° angle.

Lean: `theory/proofs/lean/Obelisk/ArrivalProfile.lean` (new, outside the core build, header "ADDED candidate encoding, adopts nothing", imports `CastGeometry`, `InteriorStore`, `MediumWalk`, changes none). Axioms: `theory/proofs/lean/check/ArrivalProfileAxioms.lean`. Numerical checks: `numerics/`.

## The picture first

Take one slice through the axis. The surface runs from A (radius 0) down to the rim (radius 1). The places whose two arms both land fill a triangle beside the surface. Each sends one unit.

```
 height
  1 |A========*         top row: each sends across to A ... or near it
    |  \  places |
    |    \  here |      every place (r,h) owns the stretch of surface
    |      \     |      from radius 1-h (across point) to radius r (down point)
    |        \   |
  0 |          \ * rim
    +-----------+--> radius
    0           1
```

Before (sharp casting, even split): each place drops half its unit on the point straight below it and half on the point straight across. Every height of the surface gets the same, 1/2 per unit of radius, A and rim included. The surviving profile is flat.

After (full smearing): each place spreads its unit evenly along its own stretch. Now A and the rim get nothing, and mid-height gets most: the profile is −ρ ln ρ − (1 − ρ) ln(1 − ρ), the binary entropy curve, a dome with top ln 2 ≈ 0.693 at ρ = 1/2. The total is unchanged (1/2 in both cases); only *where* it lands changes. So the medium changes the shape of what the surface receives, not the amount, and through C-045's resting law the shape of the surface's hardness: flat under the first, a dome soft at both ends under the second.

Round the axis (statement 6), the dome does not survive as stated: with places uniform in volume and arrival read per unit area of surface, smearing gives a profile that is *not* zero at A (it tends to 1/√2 ≈ 0.707) and peaks near A (about 0.776 at ρ ≈ 0.17), not at mid-height; and the across part of sharp casting grows without bound toward A.

## Per statement

Notation: ρ is surface radius. C-045 calls hardness ρ too; here hardness is written H*. Every Lean theorem below is in namespace `Obelisk.ArrivalProfile`.

**Setting shared by all.** One half-plane; places = `region` = {r ≤ 1, h ≤ 1, r + h ≥ 1}, uniform in area, one unit each. `law_iff_region`: these are exactly the points satisfying `RightAngleLaw.Law` (both arms land, C-041 item 1). `volume_region`: area 1/2.

### 1. Sharp casting: TRUE, continuous version proved (no lattice needed)

`sharp_arrival` (hyps: 0 ≤ p ≤ 1, S measurable): the amount arriving in any set S of radii is ∫ over S ∩ [0,1] of p ρ + (1 − p)(1 − ρ). Built from `volume_down` (area of places whose down point is in S = ∫_S ρ) and `volume_across` (= ∫_S (1 − ρ)), proved by sections of the product measure; exactly the brief's two segments of lengths ρ and 1 − ρ. `sharpDensity_affine` (intercept 1 − p, slope 2p − 1), `sharpDensity_even` (p = 1/2 gives 1/2 everywhere).

### 2. Full smearing: TRUE

- `smear_rect` (0 ≤ ρ ≤ 1): ∫_0^{1−ρ} ∫_0^ρ db da/(a + b) = `binEntropy` ρ = −ρ ln ρ − (1 − ρ) ln(1 − ρ) (`binEntropy_eq_neg`). General form `rect_integral` (X, Y ≥ 0): (X + Y) ln(X + Y) − X ln X − Y ln Y.
- `smearArrival_eq`: the same in the places' own coordinates, ∫_{r=ρ}^1 ∫_{h=1−ρ}^1 dh dr/(r + h − 1). The rectangle is C-041 item 4's (`CastGeometry.mem_strip_and_law_iff`); `smear_kernel_mass` (d > 0): each place's density 1/d on its strip carries exactly one unit.
- Properties: `smear_ends` (0 at A and rim), `smear_symm`, `smear_strictConcave` (strict on [0,1]), `smear_max` (≤ ln 2, with equality iff ρ = 1/2), `smear_mid` (= ln 2), `smear_pos` (> 0 inside).
- What the Lean statement is: an iterated interval integral (inner over height), not a product-measure integral; the integrand's only singularity is the corner where the place sits on the surface (d = 0, one point of the outer integral). Numerics agree to 3 to 4 decimals at ρ = 0.1, 0.3, 0.5, 0.7, 0.9 (`numerics/num.out`).

### 3. The medium shows in the profile: TRUE as stated; the walk partly done, and one correction

- `sharpDensity_ends`: sharp casting gives 1 − p at A, p at the rim. `contrast`: it vanishes at A iff p = 1, at the rim iff p = 0, never at both; smearing vanishes at both.
- The two-heading walk (C-042) on a lattice of spacing 1/n, places strictly outside the cone, each sending one `MediumWalk.walk`: `latticeArrival_A` (exact: A receives pX Σ_{i<n} (1 − a)^i, only the all-across walks of the top row), `latticeArrival_rim` (pD Σ (1 − a)^j). Hence `latticeArrival_A_bounded` / `latticeArrival_rim_bounded` (0 < a ≤ 1, shares ≥ 0): at most pX/a and pD/a, *however fine the lattice*, whereas without switching `latticeArrival_A_sharp` / `_rim_sharp` give pX·n and pD·n. Since the lattice holds n(n+1)/2 places over n + 1 sites (about n/2 per site), any switching at all makes the rescaled profile go to zero at both ends. The growth of the other sites with n is shown numerically only (`numerics/walk.out`), not proved.
- **Correction to the picture.** "Full smearing" is not a member of C-042's walk family. For fixed a and fine lattice the walk's landing point concentrates at the *middle* of each strip (law of large numbers), and the profile tends to the tent 2 min(ρ, 1 − ρ) (numerics at n = 20, 60, 120: 0.80, 0.87, 0.90 at mid-height against 1; ends 0.083, 0.028, 0.014 against 0). Even-over-the-strip landing would need a switching chance depending on the departure (a = 1/3 at d = 2, 1 − 1/√2 at d = 3, and at d = 4 no single a gives it: best attempt 0.200, 0.194, 0.212, ...). So there are at least three distinct shapes: line (sharp), entropy dome (stipulated even smearing), tent (the walk's fine limit, not proved). All three vanish or not at the ends as the contrast says; the dome and the tent differ in the middle.

### 4. Totals agree: TRUE

`sharp_total_eq_region` (any 0 ≤ p ≤ 1: total = area of places, without computing), `sharp_total` (= 1/2), `integral_sharpDensity` (∫_0^1 the line = 1/2 for every real p), `integral_binEntropy` and `integral_smearArrival` (= 1/2), via `integral_mul_log_01` (∫_0^1 x ln x = −1/4). Not proved: that the smeared total equals the area *by exchanging the order of integration*; it is proved by computing both sides.

### 5. What the surface does with it: TRUE, plus concavity

C-045 item 1's rest H* = κI/(κI + λ) (`InteriorStore.plainRest`), with the steady light at ρ taken to be the arrival per unit radius there (`restAlong`); the amount per place is absorbed into κ (`plainRest_scale`). Hyps κ > 0, λ > 0.
- `plainRest_strictMonoOn` (strictly increasing for I ≥ 0), `plainRest_concaveOn` (concave), `plainRest_zero`.
- Smearing: `restSmear_ends` (H* = 0 at A and rim), `restSmear_symm`, `restSmear_lt_mid` (strictly less than at ρ = 1/2 for every other ρ in [0,1]), `restSmear_pos`, `restSmear_strictConcave` (the hardness profile is itself strictly concave).
- Sharp: `restSharp_even` (p = 1/2: the same hardness κ/2 ÷ (κ/2 + λ) at every height), `restSharp_strictMono` (1/2 < p ≤ 1: hardness strictly increases toward the rim; not linear).
- What this does not say: that light per unit radius in a half-plane is the right input to a per-patch law. Statement 6 shows the per-area reading changes the shape.

### 6. Round the axis: DONE for the stated reading; it corrects 2, 3 and 5 in three dimensions

Reading: places uniform in volume (weight r per unit angle); a ring of surface at radius ρ has area √2 ρ per unit angle and unit radius (`ringArea`).
- `lintegral_section_down` (S measurable): down casts arriving in S, per unit angle, = ∫_S ρ². Per unit area `down_perArea` (ρ > 0): p ρ/√2. The factor cancels, as the brief says.
- `lintegral_section_across`: across casts = ∫_S (1 − ρ²)/2. Per unit area `across_perArea_unbounded` (p < 1): tends to +∞ as ρ → 0⁺. All the places at height 1 − ρ send to one small ring.
- `smearArrival3_eq` (0 ≤ ρ ≤ 1): smeared, per unit angle, = −(ρ²/2) ln ρ − ((1 − ρ²)/2) ln(1 − ρ) + ρ(1 − ρ)/2 (`smear3Closed`). `smear3_perArea_at_A`: per unit area it tends to 1/√2 at A, **not zero**; `smear3_at_rim`: zero at the rim. Numerically its peak per area is about 0.776 at ρ ≈ 0.173; per ring it peaks about 0.508 at ρ ≈ 0.638.
- Totals `total3_down`, `total3_across`, `total3_across_value`: 1/3 per unit angle each, the volume of the places. The smeared 3D total (1/3) is numerical only.
- Consequence, stated as a research consequence, not proved as a composed theorem: under the per-area reading C-045's resting hardness under smearing is not zero at A and peaks near A, not at mid-height. The half-plane dome of statements 2 and 5 holds only for the half-plane reading (places uniform per area of the slice, arrival per unit radius).

### 7. What was false or loose in the brief's picture

- Not false: the strip, the cast points, the two segment lengths, the entropy closed form, the totals.
- Loose: "0 ≤ h ≤ 1" is implied by r ≤ 1 and being outside the cone (only h ≤ 1 is needed).
- Corrected: "full smearing" is not C-042's walk (statement 3, with the d = 4 counterexample to a single uniformising a); the walk's fine limit is a tent, numerically.
- Corrected: "zero at A, greatest at mid-height" fails round the axis under the per-area reading (statement 6).

## Assumptions, all agent constructions

Uniform places per half-plane area (statements 1 to 5) or per volume (6); one unit each; sharp split p fixed for all places; even smearing per unit radius; C-045 item 1's law with light = arrival per unit radius (5); the lattice walk counts only places strictly outside the cone and uses `MediumWalk`'s convention (no switch before the first step). None is Will's; none is adopted. No application motivated any definition.

## What this does not establish

That any of these media acts; that sending is uniform; which reading (half-plane or per area) matches the theory's patches; the walk's fine limit (tent) as a theorem; the walk's full lattice profile beyond the two end sites; the composed per-area hardness profile in 3D as a theorem; anything about activation.

## How to check

```
cd theory/proofs/lean
lake build Obelisk.ArrivalProfile
lake env lean check/ArrivalProfileAxioms.lean
python3 records/runs/20261112-arrival-profile/numerics/num.py    # pure Python, no packages
python3 records/runs/20261112-arrival-profile/numerics/walk.py
```

## Build receipt

- Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, commit 293d5d0c0c3f), Mathlib `5ed2965256430c3649e86755f9576b54eca72435` (tag v4.34.0, built locally; nothing downloaded, no cache fetch).
- Repository HEAD at build: `f07174391ccc1f8f44c6c008ace244f1a4ad60c9` (branch `claude/session-e13cf057-20261111`); the new files are uncommitted.
- `lake build Obelisk.ArrivalProfile`: exit 0, "Build completed successfully (8948 jobs)"; no warnings in `ArrivalProfile.lean` (the log's warnings are all in other, pre-existing modules). Log `build.log`, sha256 `cd8f4da43a5a701960b0d7ee3ffb7f4208a9b84040c91edc36d01daec8b7b1b0`.
- `lake env lean check/ArrivalProfileAxioms.lean`: exit 0; 142 declarations (every declaration the module adds, from an environment scan): 96 use [propext, Classical.choice, Quot.sound], 11 use [propext, Quot.sound], 34 use [propext], 1 uses none. Log `axioms.log`, sha256 `e1eee42735c48a70ecebc3e860c8f1c7c6fc3a3e42bd34e9c0f583422eefdf8b`.
- No `sorry`, `admit` or `axiom` in the module. File hashes: `ArrivalProfile.lean` 590ff272…9f57 (780 lines), `ArrivalProfileAxioms.lean` ce45ac66…a51.
- Not done: the step in `theory/proofs/reproduce.sh` (the brief forbids editing existing files). Proposed line for the lead: build `Obelisk.ArrivalProfile` and run `check/ArrivalProfileAxioms.lean`, like the other outside-the-core modules.

STATUS: done, not run: reproduce.sh step not added (existing file); walk's tent limit and 3D smeared total numerical only
