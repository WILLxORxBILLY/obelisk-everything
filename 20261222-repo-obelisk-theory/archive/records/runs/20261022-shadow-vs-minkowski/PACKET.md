# Packet: a plain property separating the shadow from the Minkowski sweep, with a worked two-point example

```text
owner: researcher (Fable research session, worktree cranky-ritchie-6f2cda)   reviewer: starscream
tracker: #17     branch: claude/research-packet-905ad9     base: main 1a773e1
question: tracker #10 left shadow and Minkowski undivided (both satisfy the straight-pull property,
  R6 and D16). Is there a plain property one satisfies and the other violates, with a two-point
  example Will can judge as a picture?  Will, 2026-10-22: "go" on the follow-up list from the
  dispatching brief; this is its first item.
status: evidence for Will. Nothing adopted, selected or recommended. No theory, Lean or package
  file changed. Numbers: verify.py, verify2.py, search.py and their outputs beside this file.
```

## 1. The answer in two paragraphs

Yes. The property is: **lowering a cell straight down (same place on the floor, less height, still outside the cone) can never raise the gap**, with its mirror, raising a cell straight up can never lower it. The Minkowski sweep satisfies it for any number of cells, by a two-line proof: the point straight below a cell is the cell plus a vertical vector, every vertical vector lies in the cone's own bundle of directions, so the lowered cell lies in the old cell's sweep, and the sweep is hereditary. The shadow violates it with two cells. Take a cell o high and far, at (3, 0, 0.9), and a cell p at (2, 0, 0.6) tucked under o's tent, so that p adds nothing. Lower p straight down to (2, 0, 0.3). It pokes out from under o's tent and the gap rises by 0.026, against a gap of 0.948 for o alone (sections 0.9481 → 0.9744; targeted Monte Carlo of the new piece 0.0262 ± 0.0007). Under the Minkowski sweep the three configurations have the same gap to the last digit, because o's sweep hangs all the way to the floor. The sector rule says "no change" in this example too, but it is not on Minkowski's side: moving o to just beyond p on p's own line of sight, at (2.04, 0, 0.592), makes the sector gap rise as well (quadrature 0.7694 → 0.7745) while the shadow rises (0.4799 → 0.5253) and the Minkowski sweep is again unchanged. With one cell the shadow never violates the property (the closed form's derivative in depth at fixed floor position is −arccos(1/R)/3, strictly negative), and the sector did not violate it on a 570-point grid; the violations need a neighbour whose region covers the cell before the move and not after.

The second plain property runs the other way and is quantitative: **double a cell's distance from A along its line of sight, keeping its direction, and the shadow doubles the cell's own excess exactly.** The sector multiplies it by eight (when the doubled distance is at most √2, i.e. starting within 0.71 of A; less beyond, 7.15 in the example), and the Minkowski sweep by less than two, by a factor 2(3 − 6t + 4t²)/(3 − 3t + t²) that depends on the start depth t (1.90 at t = 0.05, 1.61 at the example's 0.2, 1.14 at 0.5). All three are one-cell closed forms already proved in the envelope evidence; this packet checks each against Monte Carlo and, for the shadow, against exact polygon sections. In Will's R7 words, all three rules "use distance from A as the way to measure"; they differ in the power: the shadow reads it to the first power, the sector to the third, the sweep to no fixed power. As with #10, the straight-down property is, for hereditary union rules, implied by a containment statement ("the vertical segment below each cell lies in its own region"), which is weaker than the sweep's construction but is a piece of it; the converse is conjectured (F4). So a "never" from Will excludes shadow and sector without by itself choosing the sweep over other rules that hang below the cell. A "can" keeps shadow and sector and excludes the sweep. Either answer narrows #8 by one.

## 2. Findings

Status marks: **proved**, **computed**, **conjectured**. Rules as in the envelope evidence §4: shadow W_sh(p) = conv(K ∪ {p}); Minkowski W_M(p) = ([A, p] + C) ∩ slab; sector Sec(p) = directions in cone(K ∪ {p}) out to ‖p − A‖. C is the vector cone at A (all directions within 45° of straight down). "Lowering straight down" means p′ = (x, y, h − δ) with p′ still outside K, i.e. r > 1 − h + δ.

### F1. The straight-down property holds for the Minkowski sweep, for any configuration. [proved]

**Picture.** Each cell's sweep is a 45° cone hanging from the cell to the floor, swept along the line from A to the cell. Whatever is straight below a cell is inside that hanging cone. So a lowered cell is already inside its old region, and its new region is inside the old one.

**Statement.** In depth coordinates from A, p′ = p + (0, 0, δ) with δ > 0, and (0, 0, δ) ∈ C. So p′ ∈ p + C ⊆ [A, p] + C, and p′ is in the slab, so p′ ∈ W_M(p). W_M is hereditary (evidence §4.4: q ∈ W_M(p) ⇒ W_M(q) ⊆ W_M(p), because C + C ⊆ C and [A, q] ⊆ [A, p] + C). Hence W_M(p′) ⊆ W_M(p), and for any other cells held fixed, K ∪ ⋃W ⊆ before, so the gap cannot rise. Mirror: raising p′ to p replaces W_M(p′) by W_M(p) ⊇ W_M(p′), so the gap cannot fall. Checked: `in_minkowski_of(P2, P)` is True (verify.py §1); with common random numbers the three configurations {o}, {o, p}, {o, p′} have identical hit counts (4875 of 100,000) under the sweep.

### F2. The shadow violates it with two cells; never with one. [proved for one; computed for two, with the containment argument]

**Picture (Example 1).** o = (3, 0, 0.9) is high and far. p = (2, 0, 0.6) sits under o's tent: at height 0.6, o's tent is a disc of radius 0.333 centred at distance 2.000 from the axis, and p is at distance 2.000. So p adds nothing. Lower p to p′ = (2, 0, 0.3). At height 0.3 o's tent is a disc of radius 0.667 centred at 1.000, reaching 1.667, and p′ is at 2.000, outside. p′'s own tent now pokes out below o's.

| configuration | shadow, sections | shadow, Monte Carlo (CRN) | Minkowski, MC (CRN) | sector, quadrature |
|---|---:|---:|---:|---:|
| {o} | 0.9481 | 0.9259 ± 0.0217 (1786 hits) | 2.5272 ± 0.035 (4875) | 2.0958 |
| {o, p} | 0.9481 | 0.9259 ± 0.0217 (1786) | 2.5272 (4875) | 2.0958 |
| {o, p′} | **0.9744** | **0.9507 ± 0.0220 (1834)** | 2.5272 (4875) | 2.0958 |

Closed form for {o}: shadow 0.9482, Minkowski 2.5696 (within 1.2σ of the MC). The rise, vol(T(p′) \ (T(o) ∪ K)): sections 0.0263, targeted Monte Carlo 0.0262 ± 0.0007. The sector is unchanged here because p and p′ are both inside Sec(o) (both directions lie in o's fan and both are nearer to A than o).

**One cell, proved.** From the evidence's closed form gap = t·E(R)/3 with R = r/t and E(R) = √(R² − 1) − arccos(1/R): d/dt [t E(r/t)] = E(R) − R E′(R) = E(R) − √(R² − 1) = −arccos(1/R) < 0. So lowering one cell at fixed r always lowers its gap. Finite differences agree to five digits at three points (verify.py §3).

### F3. The sector violates it with two cells too; not found with one. [computed, with the containment argument]

**Picture (Example 2).** Put the neighbour just beyond p on p's own line of sight from A: o₂ = (2.04, 0, 0.592), 2.080 from A against p's 2.040. p is inside o₂'s sector (same direction, nearer) and inside o₂'s tent (on the segment from A to o₂). Lower p to p′ = (2, 0, 0.3): now 2.119 from A, farther than o₂, so outside o₂'s sector; and at height 0.3 o₂'s tent reaches only 1.527, so p′ is outside the tent too.

| configuration | shadow, sections | shadow, MC (CRN) | Minkowski, MC (CRN) | sector, quadrature | sector, MC (CRN) |
|---|---:|---:|---:|---:|---:|
| {o₂} | 0.4799 | 0.4650 ± 0.016 (897) | 0.9321 ± 0.022 (1798) | 0.7694 | 0.7703 ± 0.020 (1486) |
| {o₂, p} | 0.4799 | 0.4650 (897) | 0.9321 (1798) | 0.7694 | 0.7703 (1486) |
| {o₂, p′} | **0.5253** | **0.5101 ± 0.016 (984)** | 0.9321 (1798) | **0.7745** | **0.7771 (1499)** |

Shadow rise 0.0454 (sections), sector rise 0.0050 (quadrature; the thin shell between radii 2.080 and 2.119 in p′'s directions). The Minkowski gap is unchanged by F1.

**One cell.** On a grid of 570 small straight-down moves (r from 1.1 to 4.0, h from 0.05 to 0.95, step 0.01 in height), the one-cell sector gap never rose (polar.py quadrature). This is computed, not proved: s rises and Ω(R) falls under the move, and no closed-form sign argument is given here.

### F4. What a "never" answer selects. [⇐ proved; ⇒ conjectured]

For a hereditary union rule, "lowering straight down never raises the gap, for every configuration" is implied by, and conjecturally equivalent to: for every cell p, the vertical segment from p down to the cone or the floor lies in W(p) ∪ K. (⇐: p′ ∈ W(p) and heredity give W(p′) ⊆ W(p). ⇒ would need, for every p′ below p outside W(p), a neighbour o with W(o) ⊇ W(p) and p′ ∉ W(o); whether one always exists is conjectured.) So the ⇐ half is proved and is what matters for Will: a rule that hangs a vertical segment under each cell satisfies the property. The Minkowski sweep hangs a full 45° cone, which is more than the property needs. A "never" therefore excludes shadow and sector and keeps Minkowski; it does not by itself distinguish Minkowski from other rules with a vertical hang, none of which is currently a candidate. Compare #10's review finding 1, where "never" to the straight pull turned out to be the shadow's construction as a lower bound.

### F5. Linearity in distance from A separates the rules quantitatively. [proved closed forms; computed checks]

**Picture.** One cell. Slide it straight out from A to twice the distance, same direction. Under the shadow its excess doubles exactly. Under the sector it grows eightfold (when the doubled distance is at most √2, i.e. starting within 0.71 of A; less beyond, 7.15 in the example). Under the Minkowski sweep it grows by less than double.

**Statement.** At fixed direction R, with t the depth and s = t√(1 + R²) the distance from A: shadow gap = t E(R)/3 is linear in s; sector gap = s³ Ω(R)/3 for s ≤ √2 is cubic; Minkowski gap = t E(R)(3 − 3t + t²)/3 is a cubic polynomial in t with no fixed homogeneity, and doubling t multiplies it by 2(3 − 6t + 4t²)/(3 − 3t + t²), which runs from 2 (t → 0) down to 8/7 ≈ 1.14 at t = 1/2, the deepest start whose double stays in the slab. Checked at q₁ = (0.8, 0, 0.8) and q₂ = A + 2(q₁ − A) = (1.6, 0, 0.6), R = 4:

| | q₁ (s = 0.825) | q₂ (s = 1.649) | ratio |
|---|---:|---:|---:|
| shadow, closed / sections / MC | 0.1703 / 0.1702 / 0.1654 ± 0.009 | 0.3406 / 0.3405 / 0.3370 ± 0.013 | **2.000** |
| Minkowski, closed / MC | 0.4156 / 0.4163 ± 0.015 | 0.6677 / 0.6687 ± 0.019 | **1.607** |
| sector, closed or quadrature / MC | 0.0665 / 0.0674 ± 0.006 | 0.4758 (quadrature; s > √2) / 0.4640 ± 0.015 | **7.153** (8 when the doubled distance is at most √2) |

This is a one-cell property. For several cells the shadow's union gap is not linear in any one cell's distance, because of overlaps.

### F6. Relation to the record. [computed from the record]

- Both properties are "second straight-line tests": #10 moved a cell toward the cone; this packet moves it straight down and straight out from A. The three moves together span the vertical section through A and the cell.
- Neither property is stated in the evidence file or FINDINGS; F1 is a one-step corollary of Minkowski heredity (evidence §4.4), F2's one-cell half of the shadow closed form (evidence §4.1), F5 of the three closed forms (§4.1, §4.3, §4.4).
- R6 (motion along a ray from A registers) and D16 (no bridge) are satisfied by all three rules in both examples. R7 ("distance from A is the way to measure") is where F5 bites: the rules agree on the coordinate and disagree on its power. Which power, if any, R7 means is Will's.
- Fins were not evaluated (#10 settled them as failing the straight-pull property).

## 3. Decisive cases for Will

**Case A, the tucked cell (Example 1).** A high, far cell casts a tent. A second cell sits under it and adds nothing. The second cell is lowered straight down, same spot on the floor, and pokes out below the tent. *Did the excess grow?* Never: Minkowski (shadow and sector out). It can: shadow (here) or sector (Example 2). Sharper form, as in #10: should every cell's drawn region hang straight down from the cell to the floor? Yes is the vertical hang that Minkowski has and shadow and sector lack.

**Case B, the same move read backwards.** The lower cell is raised straight up until it is tucked under the neighbour. *Can the excess shrink?* Never: Minkowski. It can: shadow and sector.

**Case C, twice as far from A (F5).** One cell, slid straight out from A to twice the distance, same direction. *Does its excess double, grow eightfold, or something in between that depends on where it started?* Double: shadow. Eightfold (when the doubled distance is at most √2, i.e. starting within 0.71 of A; less beyond): sector. In between, start-dependent: Minkowski.

## 4. Sources read

Repository only: `records/runs/20261022-what-occupies/evidence/envelope-rules-characterization.md` §2–§4 (closed forms and heredity for hull, union of hulls, sector, Minkowski; Theorem 2.2); `records/runs/20261022-what-occupies/FINDINGS.md` §10–§12; `records/runs/20261022-drawing-rule-straight-line/RESULTS.md` and `review.md` (branch claude/drawing-rule-straight-line); `package/src/obelisk/polar.py` (membership tests, one-cell closed forms, `sector_rule` quadrature); `package/src/obelisk/geometry.py` (`Place`). No external source.

## 5. Questions for Will (at most five)

Plain words throughout; the names of the three candidate drawings are the only shorthand. The *shadow*: each cell casts a straight tent down to the cone. The *sector*: each cell sweeps the directions between itself and the cone, out to its own distance from the apex. The *Minkowski* drawing: each cell hangs a copy of the cone from every point between the apex and itself, so its region reaches the floor straight below the cell.

1. **A cell lowered straight down.** Picture a cell high up and far out; it casts a region down to the cone. A second cell sits underneath that region, so it adds nothing of its own. Now lower the second cell straight down, same spot on the floor, until it pokes out below the first cell's region. Under the shadow the drawn region grows (here by about 0.026 on 0.95). Under the Minkowski drawing it cannot grow, ever, because whatever is straight below a cell is already inside that cell's own region. Under the sector it can grow too, when the first cell sits just beyond the second on the same line of sight from the apex. *When a cell is lowered straight down like this, should the drawn region ever be able to grow?* "Never" rules out the shadow and the sector. "It can" rules out the Minkowski drawing.

2. **A cell slid to twice the distance.** Picture one cell slid straight out from the apex to twice the distance, in the same direction. Under the shadow the region it adds exactly doubles. Under the sector it grows eightfold while the cell stays nearer the apex than the rim is, somewhat less beyond. Under the Minkowski drawing it grows by less than double, by an amount that depends on where it started (1.9 times near the apex's level, 1.1 times for a cell starting halfway down, which ends on the floor). *Should it double, grow eightfold, or grow by an amount that depends on where it started?*

3. **How strongly distance counts.** You said: "We can use distance from A as the way to measure and then triangulate our way to "3"". All three drawings use the cell's distance from the apex. They differ in how strongly: the shadow in proportion to the distance, the sector in proportion to the distance cubed, the Minkowski drawing in no fixed proportion. *Is "how strongly" part of what you meant by that sentence, or is it a separate choice you have not made yet?*

## 6. What this packet did not do

- Did not evaluate the fin family under either property.
- Did not prove the sector's one-cell behaviour under straight-down moves; a 570-point grid is computed evidence only.
- Did not prove the ⇒ half of F4 (that the many-cell property forces the vertical hang); only the ⇐ half, which is the half a "never" answer uses.
- Did not search for a property that the shadow satisfies and the Minkowski sweep violates in the "never" form; because W_M(p) ⊇ W_sh(p), every containment-derived "never raise" property of the shadow is inherited by the sweep, so the shadow-side separation is the quantitative F5. Whether a plain "never" property exists for the shadow against the sweep is **conjectured** not to.
- Did not build Lean statements; `minkowski` has no Lean definition, and `in_minkowski_of` in verify.py is this packet's own membership test, checked against the evidence's closed form at two points (within 1.2σ) and against the sweep's proved containments.
- Did not adopt, select or recommend a rule, a reading of R7, or a power of distance.

## Reproduce

```bash
python3 records/runs/20261022-shadow-vs-minkowski/verify.py 100000
python3 records/runs/20261022-shadow-vs-minkowski/verify2.py 100000
python3 records/runs/20261022-shadow-vs-minkowski/search.py 400
```

About 70 s, 100 s and 4 min; no third-party packages. The search found nothing above Monte Carlo noise in 400 random trials, which is why the examples were constructed by the section argument instead; `search-output.txt` is kept as a record of that.

## Review

Reviewed by starscream 2026-10-23 (pass with changes); required errata applied by the lead on the owner's behalf; see records/runs/20261023-research-packet-review/.

Later result (2026-10-26, `records/runs/20261026-lean-proofs/PACKET.md` T3, tracker #31): the converse in F4 is proved for the tent, the sector and the sweep. For these drawings, 'lowering a cell straight down never raises the gap, in any configuration' is equivalent to 'the vertical segment below each cell lies in its own region or the cone'. The same holds for #10's straight pull: 'never raises' is equivalent to 'each region contains the segments from the cell to the cone'. The one-cell sector straight-down claim in F3 and §6 is proved for cells within √2 of the apex (T1 there); beyond that it stays computed.
