# Packet: two cells never push apart (proved for any pair under tent, sector and sweep); close pairs meet before landing

```text
owner: researcher (Fable research session, worktree cranky-ritchie-6f2cda)   reviewer: starscream
tracker: #30     branch: claude/research-packet-905ad9     base: main 20830bb
occasion: Will, 2026-10-26: "find a bunch of stuff to work on autonomously". Closes the 2026-10-23
  review's #20 F6 ("whether clusters can form under this law was not tested beyond [one start]")
  and explains protocol criterion C11 ("neighbours never push apart", 72 starts, no violation).
law: W-030, the declared synthetic law for test worlds only (obelisk.flow). Nothing adopted.
numbers: scan.py, scan-output.txt (package closed forms, section volumes, quadrature; flow.velocity).
```

## 1. The answer in two paragraphs

Two cells never push each other apart, and this is now a theorem, not a scan result. Take any two cells, at any heights and any distances out, and turn one of them about the axis away from the other, keeping its own height and distance. Under the tent, the sector and the sweep the drawn region's volume can only grow or stay the same as the angle between them opens from 0° to 180°. So under the declared law, where each cell moves to shrink the region fastest, the sideways pull between two cells is always toward each other or nothing. The proof is one picture: at every height, each cell's slice of its region is a shape that bulges toward the cell's own direction and thins away from it; two such shapes overlap most when they point the same way, and the overlap shrinks, slice by slice, as one is turned away. The scan confirms it exactly: over 25 symmetric starts and 40 random asymmetric pairs, 3,315 angle steps under the three drawings, the volume never fell by more than rounding, and the package's sideways velocity was toward the neighbour at 60° in every one of 24 cases and zero once the regions no longer touch.

Expected before running: the union volume rises linearly from zero separation (S1; at (2, 0.6), slope 1.19 sector, 0.80 tent per radian), so the law's sideways pull does not vanish as two cells come together (azimuthal speed 0.60 sector, 0.40 tent at 0.01°) and two cells close in finite time. What the runs measure is whether closing beats landing, which depends on the starting angle, height and distance. How much they pull, and whether it amounts to a cluster, is the computed part, and here the answer reverses what the one start of #20 suggested. The pull is short-ranged: it is strongest when two cells are close together and fades to nothing once their regions stop touching, at an angle that runs from 50° for low cells near the cone to 180° for high, far cells. Two cells that start 60° apart at height 0.6 and distance 2.0 only drift to 55°, as #20 found; but two that start 30° apart or less close to under a degree well before either lands and then stay within about 0.1° of each other, at the integrator's resolution, until they land, under all three drawings (S6: starts of 3°, 5°, 10°, 15°, 20°, 25°, 30° all end at 0.00°–0.04° under the sector, 5°, 15°, 25° under the tent and the sweep likewise; a 40° start ends at 20°–26°). The closing is real motion, not the package's coverage convention: a pair 12.5° apart closes to half a degree before either cell covers the other (S5). In three-cell runs the two cells that started 12.5° or 1.2° apart met (under 0.1° apart) and then moved and landed together under the package's coverage convention while the third, 90° or more away, went its own way (S4). So under this law close pairs meet, by a rule that can be stated in one line: cells whose regions overlap enough pull together faster than they fall, and cells whose regions barely touch do not. What "enough" is, in angle, depends on height and distance; at height 0.6 and distance 2.0 it lies between 30° and 40° under the sector and between 25° and 40° under the tent and the sweep (30° not run for those two); it has not been mapped at other heights or distances.

## 2. Findings

### T1. Two cells never push apart. [proved]

**Statement.** Let p₁, p₂ be any two cells (heights h₁, h₂ in [0, 1); distances out r₁, r₂; any azimuths). Let p₂(α) be p₂ rotated about the axis so that the angle between the cells' azimuths is α. Under each of the tent, the sector and the sweep, the volume of K ∪ W(p₁) ∪ W(p₂(α)) is non-decreasing in α on [0°, 180°]. Hence the azimuthal component of the law's pull on either cell is never away from the other.

**Proof.** Work slice by slice at height z. Each slice of a cell's region is star-shaped about the axis with a radial function ρ(θ) (the regions module's own representation: "every section contains disc(0, a) and is convex, hence star-shaped about the axis", and for the sector the fan's slice cut by a centred disc). Three facts:

1. *Each slice's radial function is symmetric about the cell's azimuth and non-increasing in the angular distance from it.* Tent and sweep: the slice is the convex hull of the cone's disc and a second disc centred on the cell's ray, equivalently the union of discs disc(μ p_xy, a − μt) over μ ∈ [0, μ_max]. Each such disc, centred at distance c on the ray with radius b, has radial function c·cos φ + √(b² − c² sin² φ) in the angle φ from the ray (restricted to |φ| ≤ arcsin(b/c) when c > b), whose derivative is −c sin φ·(1 + c cos φ/√(b² − c² sin² φ)) ≤ 0 on [0, π] because b² ≥ c² sin² φ + c² cos² φ whenever the disc contains the origin, and the restricted range lies in [0, π/2] otherwise. The hull's radial function is the pointwise maximum of these, and a maximum of symmetric non-increasing functions with one common peak direction is symmetric and non-increasing. Sector: the slice of the fan cone(K ∪ {p}) at height z is the hull of the cone's disc and the point where p's ray from A meets that height (FINDINGS §10.1's equivalent form, applied at the slice), again a hull of a disc and a point on the ray; the ball about A cuts it by a disc centred on the axis, which replaces ρ by min(ρ, constant) and keeps the property.
2. *Superlevel sets are arcs.* By 1, for each level s the set {θ : ρᵢ(θ)² ≥ s} is an arc centred on cell i's azimuth, of half-width aᵢ(s) ∈ [0, π], or the whole circle.
3. *The overlap of two centred arcs is non-increasing in the angle between their centres.* Arcs of half-widths a, b ∈ [0, π] with centres α ∈ [0, π] apart overlap in length min(2a, 2b, max(0, a + b − α) + max(0, a + b + α − 2π)). The cap applies when one arc contains the other (|a − b| ≥ α). If a + b + α ≤ 2π the second term is 0 and the first is non-increasing in α; if a + b + α > 2π the sum is 2(a + b) − 2π, constant. A minimum of constants and a non-increasing function is non-increasing.

Now the area of the two slices' intersection is ½∫ min(ρ₁², ρ₂²) dθ = ½∫₀^∞ |{θ : ρ₁² ≥ s} ∩ {θ : ρ₂(α)² ≥ s}| ds (layer-cake), each term non-increasing in α by 2 and 3. The union's area is A₁ + A₂ − (intersection), so it is non-decreasing in α at every height; integrate over height. The cone's part is common to all α. ∎

**Check of fact 1** (check_unimodal.py): radial functions by bisection on the package's membership tests, 5 cells × 6 heights × 3 drawings, 60 angular steps each: 5,400 non-increasing checks, 0 violations beyond 10⁻⁹, symmetry about the cell's azimuth exact to the bisection.

**Remarks.** (a) The proof uses nothing about the drawings except that every slice is star-shaped about the axis with a unimodal radial function peaked at the cell's azimuth; any drawing with that property has the same theorem. (b) It is a statement about two cells. With three or more, a cell's region may overlap two neighbours on opposite sides, and the argument above does not apply as it stands; the three-cell runs below (S4) are computed evidence only. (c) Protocol C11's 72/0 (and C12(a), separations never rising) are instances of this theorem for the two-cell starts of the protocol.

### S1, S2. The scan: union volume against the angle. [computed; matches T1]

S1: 25 symmetric starts (height 0.1 to 0.9, distance out 0.4 to 3.0), angles 10° to 180° in 10° steps, three drawings: **0 push-apart steps in 1,275**; the largest "fall" found is −1.7·10⁻⁵, i.e. a rise, within the section quadrature's accuracy. The angle at which the union first equals the sum of the two cells alone (regions no longer touching), tent column: 50° at (1.0, h 0.1); 90° at (1.0, 0.3), (0.7, 0.5), (0.4, 0.7); 120°–150° for mid heights and distances; 170°–180° for height 0.9 at any distance and for far cells at height 0.7. S2: 40 random asymmetric pairs (heights 0.05–0.95, distances out up to 3.0, independently drawn), same test: **0 push-apart steps in 2,040**.

### S3. Second method: the package's sideways velocity. [computed; matches T1]

`obelisk.flow.velocity` for cell 2 at 60°, 120° and 170° from cell 1, same height and distance, 8 starts × 3 drawings: at 60° every value is negative (toward the neighbour), from −0.0035 (sector, (0.7, 0.5)) to −0.32 (sweep, (0.7, 0.9)); at 120° negative or zero; at 170° zero to five decimals except for height 0.9 (−0.00005 to −0.00016), where the regions still just touch. For scale, the inward-and-down pull at these starts is 0.3–1.0, so the sideways pull is a few percent to a third of it, largest for high cells near the apex under the sweep.

### S4. Three cells: the close pair merges, the far cell goes alone. [computed]

The four-cell runs first written into scan.py were too slow (four-cell section volumes at every gradient step) and were abandoned; `s4.py` runs three cells instead, appended to `scan-output.txt`. Three cells at height 0.6 and distance 2.0, azimuths drawn within 150°, 150 steps of at most 0.04, sector and tent: seed 1 (20.2°, 114.6°, 127.1°) and seed 2 (8.5°, 142.2°, 143.4°). In all four runs the two cells that started 12.5° or 1.2° apart met (under 0.1° apart) and then moved and landed together under the package's coverage convention, ending at the same point to three decimals (seed 1 sector: both at r 1.256, height 0, azimuth 120.7°; tent: 1.284, 0, 120.6°), still above the surface and sliding along the floor together, while the far cell lands on the rim alone (r 1.000, height 0). The separation series is not monotone at the scale of the step (rises of up to 0.7° in S5, up to 2.2° in a rerun at max_step 0.04) once the pair is nearly coincident (coverage alternates between them and the finite-difference gradient wobbles); the merge itself is not in doubt.

### S5. The merge is motion, not the coverage convention. [computed]

Seed 1's close pair traced step by step, with and without the third cell, sector and tent (`s5.py`): the separation falls from 12.5° to 0.53° by t = 0.48 under the sector (0.73° by t = 0.93 under the tent) while neither cell is covered by the other and both still have departure above 1.1. Coverage first appears later (sector, step 24, departure 0.84). The third cell, 94° away, changes nothing visible. So the pair closes under its own mutual pull, which is largest at small separations because the union volume rises steepest there (S1: at 10° apart the union is 0.59 against 0.94 for two lone cells under the tent).

### S6. The starting angle below which closing beats landing. [computed]

Pairs at height 0.6, distance 2.0, 150 steps of at most 0.04 (no pair lands within the run; the end state is on the floor sliding inward):

| start | sector end | tent end | sweep end |
|---:|---:|---:|---:|
| 3° | 0.02° | | |
| 5° | 0.00° | 0.00° | 0.00° |
| 10° | 0.03° | | |
| 15° | 0.04° | 0.04° | 0.02° |
| 20° | 0.04° | | |
| 25° | 0.04° | 0.02° | 0.00° |
| 30° | 0.00° | | |
| 40° | 24.5° | 20.3° | 25.6° |
| 60° | 55.3° | | |
| 90° | 89.2° | | |

The threshold at this height and distance lies between 30° and 40° under the sector and between 25° and 40° under the tent and the sweep (30° not run for those two); it has not been mapped at other heights or distances. After first coming within a degree, no pair separated again by more than about 2° (max_step 0.04; about 0.6° at max_step 0.01), and every pair under 30° (sector; 25°, tent and sweep) ends under 0.04° apart. S4–S6 use max_step 0.04, eight times the package default and four times the protocol's two-cell setting; with surface_fraction 0.1 and 150 steps no pair can land within the run (departures about 10⁻⁴ at the cap); run to landing, the sector's 40° and 60° pairs land 24.45° and 55.34° apart (review).

## 3. What this establishes and what it does not

- For two cells the "attraction" of #20 W3 is a theorem under all three drawings and for every pair: two cells only ever drift together, never apart.
- Under this law close pairs meet before landing (computed): pairs starting within about 30° (sector; 25° tested for tent and sweep) at height 0.6, distance 2.0 close to under a degree before either is covered or lands. After contact the law is not differentiable, and the joint motion is the package's convention. #20's picture sentence 'Two neighbours turn slightly toward each other on the way down and land apart' holds for its 60° start; for starts of 30° or less (sector; 25° or less for tent and sweep) at the same height and distance, the two meet before landing. #20 W3's limited statement stands as written.
- For three or more cells nothing is proved here; the three-cell runs are evidence at two starts. Whether a merged pair behaves as one cell afterwards depends on the package's coverage convention (the covered cell is held; coverage alternates), which is a declared package choice, not the law.
- The theorem is about the drawn region's volume; it says nothing about the interior share, which is blind to distance.
- Nothing is adopted; the law is W-030's declared synthetic law for test worlds.

## 4. Candidate Lean statement (for alpha-trion; not written)

`union_volume_mono_in_azimuth`: for p₁, p₂ with p₂ rotated by α about the axis, and W any of the three drawings, the volume of K ∪ W(p₁) ∪ W(p₂(α)) is monotone on [0, π]. The clean route is the layer-cake and arc-overlap lemma (fact 3) with the slice radial-function unimodality (fact 1) as the only geometric input; fact 1 for the hull of two discs is elementary trigonometry.

## Reproduce

```bash
python3 -u records/runs/20261026-attraction-map/scan.py      # S1-S3 (its S4 block is superseded; stop it there)
python3 -u records/runs/20261026-attraction-map/s4.py        # S4, three cells, about 10 minutes
python3 -u records/runs/20261026-attraction-map/s5.py        # S5, about 4 minutes
python3 -u records/runs/20261026-attraction-map/s6.py        # S6, about 20 minutes
python3 records/runs/20261026-attraction-map/check_unimodal.py
```

`/usr/bin/python3` (3.9.6) produced the committed outputs; under Python ≥ 3.12 the post-contact digits differ (review F3). `scan.py`'s S4 block is not run.

## Review

Starscream, 2026-10-26, as part of the set review of #30, #31 and #32 (`records/runs/20261026-research-packet-review/review.md`): pass with changes. Every required finding is applied above as worded; the list is in `records/runs/20261026-research-packet-review/errata-applied.md`. The review's own reruns and adversarial cases are recorded there. Nothing is adopted; the set goes to main only on Will's word.
