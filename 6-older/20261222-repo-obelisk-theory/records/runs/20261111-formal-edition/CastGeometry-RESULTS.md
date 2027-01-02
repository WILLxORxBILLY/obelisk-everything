# Cast geometry in Lean: G1, G2, G3, G5, G8, G9, G11

tracker #160. Agent-written (Claude Code, alpha-trion, session e13cf057), 2026-11-11. Nothing
here is adopted. The statements come from another session's scratch candidate
(`records/runs/20261111-surface-rule-change/input/handover/swarm/assemble/THEORY-CANDIDATE.md`,
Part 2, sections 2.1 and 2.3 A). Proving them in Lean does not adopt them. Will's right-angle
wording is on record as a statement, not a ruling. Whether a cast may land on "nothing" is open
by his word, so every result below is an iff or an implication, and no point is excluded.

Files (uncommitted, in the shared checkout):
- `theory/proofs/lean/Obelisk/CastGeometry.lean` (384 lines). This is a new module outside the
  build root: it is not imported by `Obelisk.lean` and is not registered in any checker.
- `theory/proofs/lean/check/CastGeometryAxioms.lean` (axiom report, 43 declarations)

## The picture first

Take a place at height 0.6, distance 0.7 from the axis. Its arm straight down lands on the surface
at height 0.3 (`drop_lands`). Its arm straight across lands at radius 0.4, at height 0.6
(`across_lands`). Both arms are 0.3 long, which is its departure 0.7 + 0.6 − 1 (`place_arms`).
Now tilt the cone, which is a counterfactual only, since 45 degrees is settled. Say radius
0.5 (1 − h). The same place's arm across becomes 0.7 − 0.2 = 0.5, and its arm down becomes
0.6 − (1 − 1.4) = 1.0, twice as long. That is cot a = 2 (`down_eq_inv_mul_across`). The arms are
equal only for the 45-degree cone (`arms_equal_iff_angle`). Turning to the surface: the point at
radius 0.4 (height 0.6) is lit by every place in its direction with radius at least 0.4 and height
at least 0.6 (`mem_strip_iff`). A place in another direction never shares any surface below A with
it (`strips_disjoint`). None of this changes the surviving shape. These are facts about the fixed
cone and the two arms. They are not a new rule.

## Results

| Item | Standing | Lean theorem(s) | Hypotheses, in plain words |
|---|---|---|---|
| G1 Landing | proved as stated | `drop_meets_iff_of_onOrOutside`, `across_meets_iff_of_onOrOutside`, `drop_lands`, `across_lands`, `acrossPt_coords` | The point is on or outside the cone. The arm down meets the surface iff the radius is at most 1. The arm across meets it iff the height is in [0, 1]. Each arm meets the surface in exactly one point: (r, 1 − r) going down, and (1 − h, h) on the place's own side going across. |
| G2 Equal arms | proved as stated, slightly strengthened | `place_arms`, `across_length`, `departure_le_height_of_drop`; reuses `RightAngleLaw.downArm`, `arms_equal`, `arm_eq_departure`, `law_bound`, `departure_le_height_of_law` | The arm down always has length r + h − 1. The arm across has that length once it lands. Only the arm across needs to land here, where `RightAngleLaw.acrossArm` assumed both. For a place whose arms both land, each arm equals `Place.departure` and departure ≤ height. Departure ≤ height needs only the arm down to land. |
| G3 Only at 45 degrees | proved after correction | `down_eq_inv_mul_across`, `down_eq_cot_mul_across`, `arms_equal_iff_slope_one`, `arms_equal_iff_angle`, `surfaceK_one` | Counterfactual cone with apex at height 1 and slope k = tan a, with 0 < a < π/2. Wherever both arms meet that cone's surface, down = cot(a) × across. **Correction:** "at every outside point" becomes "wherever both arms land on the tilted surface". "Equal only at 45 degrees" needs the arm across to be longer than zero. On the surface itself both arms are zero, so they are equal at every angle. |
| G5 Receiving quarter-plane | geometric part proved as stated; profile proved in reduced form | `mem_strip_iff`, `mem_strip_and_law_iff`, `receiving_rectangle_area`, `uniform_profile`, `uniform_profile_max`, `uniform_profile_in_height` | s is a surface point at radius ρ. It lies in p's strip iff p is in s's direction, at radius ≥ ρ and height ≥ 1 − ρ. This needs no ρ > 0. At ρ = 0 the point s is A and every direction counts. If both arms must also land, the set is the rectangle ρ ≤ r ≤ 1, 1 − ρ ≤ h ≤ 1, of area ρ(1 − ρ) (needs ρ ≤ 1). Uniform profile: (∫ from ρ to 1 of r dr) × ρ = ρ(1 − ρ²)/2. This is the radius-weighted area per unit angle. It is not derived from a 3-D measure on the ambient space. It is at most its value at ρ = √3/3 for every ρ ≥ 0. The "ring-weighted" form (1 − (1 − t)²)(1 − t)/2 is shown only as the same expression in t = 1 − ρ. The p17 derivation that leads to it is not formalized. |
| G8 Directions | proved as stated, plus the checker's correction | `strips_meet_only_at_apex`, `strips_disjoint`, `cell_strips_disjoint`, `strips_share_apex_above` | Take two points at height ≤ 1 whose horizontal positions are not on one ray from the axis (so both are off the axis). A common strip point must be A, and then both points are at height exactly 1. If both are below height 1, the strips are disjoint, and that holds for any two cells. The bound is needed: two points at height 2 in opposite directions share A (a proved witness). Not formalized: the other half of the correction, wedge rays that cross the axis and reach the opposite generator. The strip here is the surface set itself, so wedge rays are not modelled. |
| G9 Bridge | identity proved as stated; square-root form proved after correction | `bridge`, `bridge_sqrt_iff`, `bridge_sqrt_iff_of_nonneg`; cites `WedgeLorentz.place_sep_sq` | The identity r² − (1 − h)² = d(d + 2(1 − h)) holds for all real r, h. With D = 1 − h and σ = √(r² − D²), σ² = d(d + 2D) iff \|D\| ≤ \|r\|. That is the stated r ≥ \|D\| only when r ≥ 0. **Correction:** for negative r the stated iff is false. For example, r = −5, D = 0 satisfies the equation while r ≥ \|D\| fails. A distance from the axis is never negative, so for places nothing changes. |
| G11 Slice ratio | proved, one input taken as a definition | `slice_eq`, `slice_volume`, `volumePerHeight_eq`, `generator_length`, `slice_ratio` | Height h < 1 (h in [0, 1] for the volume facts). Volume per unit height is the slice's area, π(1 − h)², from Mathlib's area of a disc. Slant length per unit height is √2, proved. Lateral area per unit height is set as circumference 2π(1 − h) × √2. The circumference is the classical formula, not derived from a surface measure. With these, the ratio is 2√2/(1 − h). |

## Assumptions and what this does not establish

- These are agent encodings. The arms, "on the cone" read as the slanted surface, and
  "on or outside" are `Obelisk.RightAngleLaw`'s, reused here. `strip`, `surfaceK`, `slice`,
  `lateralPerHeight` and `volumePerHeight` are new. A strip's "direction" is `SameRay` of
  horizontal positions, so A (on the axis) is in the direction of every place.
- Nothing here rests on a cylinder, the earlier angle test from A, drawn regions or moving
  places. No theorem of `RightAngleLaw` that mentions `cylinder` is used.
  A stale-encoding flag: `RightAngleLaw` still contains `law_iff`, `law_iff_cylinder`,
  `lawSolid_iff_cylinder`, `place_law_iff` and `cell_law_iff_inWall`, which are stated through
  `cylinder`. Will's later word was "No cylinder. No need for it" (W-092). That module's header
  already says so. I did not edit it.
- Nothing is named activation, L3 or density. No application motivated any definition, so no
  application leakage.
- Not established: the R-wedge strip theorem G4 and the mirror results G6 and G7, which were not
  in scope; the wedge-ray half of the G8 correction; a surface-measure derivation of the
  circumference in G11; a 3-D measure-theoretic derivation of the uniform profile in G5; that
  the profile's maximum is unique; and any physical meaning of the G9 identity (it is only an
  identity).

## How to check

```
cd /Users/will/Developer/obelisk/theory/proofs/lean
export PATH=$HOME/.elan/bin:$PATH
lake build Obelisk.CastGeometry
lake env lean check/CastGeometryAxioms.lean
grep -n "sorry\|admit\|^axiom" Obelisk/CastGeometry.lean   # expect nothing
```

No cache was fetched and nothing was downloaded. `OBELISK_FETCH_CACHE` was not set.

## Build receipt

- Toolchain: Lean 4.34.0 (`leanprover/lean4:v4.34.0`, commit 293d5d0c), with Mathlib pinned by
  `lake-manifest.json` (`rev = "v4.34.0"` in `lakefile.toml`).
- Checkout: HEAD `2ebf0a848f00c68395918949b3229418498e520d`, branch
  `claude/session-e13cf057-20261111`. The two new files are uncommitted.
- `lake build Obelisk.CastGeometry`: "Build completed successfully (8945 jobs)", exit 0.
  - The compiling run printed no warnings for `CastGeometry.lean`. The 43 warnings in the log
    come from dependency modules that were replayed: deprecations and linter notes in `Cells`,
    `CircleSegment` and others.
  - The receipt run was a no-op replay of the same content. Its log SHA-256 is
    `01b7cad00b914651046def5c38d6d7099c410591e38b786dfd010dcd3f91c2c5`.
- Axiom report: `lake env lean check/CastGeometryAxioms.lean`, exit 0. It covers every one of
  the 43 declarations the module adds, from an environment scan: 37 named, plus the generated
  `slice.eq_1`, `surfaceK.eq_1`, `volumePerHeight.eq_1`, `slice_eq._simp_1_2`,
  `lateralPerHeight._proof_1` and `RightAngleLaw.coneSurface.eq_1`.
  - 42 depend on [propext, Classical.choice, Quot.sound], and 1 (`lateralPerHeight._proof_1`)
    on [propext] alone.
  - None depends on `sorryAx` or on any other axiom.
  - The report output's SHA-256 is
    `3b9deebcdfaed34f6a26039e856795263bde5c944081e1826e592a57cad3a95b`.
- File hashes (SHA-256): `Obelisk/CastGeometry.lean`
  `de0c355b2277d1ac101717cfa24e8d5ec97c5f25186fa33d606bf72db7dc7b04`;
  `check/CastGeometryAxioms.lean`
  `45b7b5af64f4396300f611749abccf79fe43a7734fd7965788674fa7be4bf93e`.
- No step was added to `theory/proofs/reproduce.sh`, and the module was not registered in any
  checker. The coordinator's brief said not to edit any other file.
