# What occupies the space: a cell, read from A

```text
run: 20261022-what-occupies
status: PROPOSAL. Nothing here is adopted. Will holds adoption authority.
touches (read only): theory/THEORY.md §4, §8; theory/CURRENT-POSITION.md §2, §2a;
  theory/formalization/RULES.md §A (A10, A13), §E (T18–T32);
  theory/proofs/lean/Obelisk/{Core,Interior,CircleSegment}.lean
evidence (not premises): .arkenos/runs/20261021-kernel-excitation-study/README.md;
  .arkenos/runs/20261021-cell-scale-unitization/; .arkenos/runs/20261022-agency-adviser/SYNTHESIS.md;
  .arkenos/runs/20261021-pure-concept-map/A-cells-excitement-discussion.json; theory/conjectures/C-037
edits: none to theory, Lean, or the main checkout. No commits.
```

## 0. The hinge, answered in four lines

1. **A cell is a labelled occupant of A's space read in polar coordinates at A.** One object carries a label, a direction from A (tilt α and azimuth θ), a distance from A (s), and a declared activation weight. Position (a), identity (c) and relations (d) need nothing beyond the label and the cone; the activation share (b) is the one datum the cone cannot supply.
2. **Relations come from the pairing for free, and they are exactly the geometry.** The table of pairings B among the cells and three cone landmarks is a complete invariant of the configuration (Gram matrix). The sign pattern of that table, cell against cone point, is what carves the interior. So "network = geometry" holds, verbatim, at the level of configuration.
3. **But that network is static, symmetric and position-determined.** It cannot carry coupling, influence, or memory. Those are not a *new* second structure: the theory already keeps them out of the geometry and in the transition law (TC-016, TC-018, S27). The cone is the configuration space; it was never the full state space, and cells do not change that.
4. **Free height breaks one adopted bridge.** With height free, the interior reads a cell by its *direction from A* and the exterior drawing rules read it by *distance from the cone surface*. These two readings cross. A single cell moving (no appearance, no cessation) can raise the interior residual while the hull gap falls. T28 ("strictly opposite changes need a mixed window") dies; T27's exterior two-routes law dies for the hull and shadow rules; every interior-only result survives once "further out on the content ray" is replaced by "larger tilt from A".

Everything below is the derivation.

## 1. Before and after: the picture

Work in the vertical half-plane at one azimuth θ. Horizontal axis r (distance from the vertical axis), vertical axis h (height). The cone's lateral surface is the line r = 1 − h from (1, 0) to A = (0, 1). Occupants live at or beyond that line, never at A.

**Before (content fixes the ray; A10).** A content was a horizontal spoke at fixed (h, θ). Its expression slid outward along the spoke. Two families of level curves mattered:

- *Interior effect.* The carved region of a point p depends only on the direction of p seen from A (T18: only `Cdir` matters). Level curves of the interior share are the straight rays fanning out of A. Tilt from the axis: tan α = r / (1 − h). The surface is α = 45°; the base rim is α = 45° too; height 1 is α = 90°.
- *Exterior effect.* The hull and shadow rules grow with distance from the surface; their level curves run roughly parallel to the 45° line.

A horizontal spoke crosses both families in the same sense: sliding out raises tilt *and* raises departure. That coincidence is why T22 (ray dominance), T24 (two routes) and T27–T28 (inside/outside agreement) all held with one notion of "moved out".

**After (height free; nothing inside the cone).** A cell roams the region r ≥ 1 − h of the half-plane. The two families are now distinguishable by a single move:

- Move *up at fixed r*: (0.9, h=0.5) → (0.9, h=0.7). Tilt 60.9° → 71.6°; departure 0.40 → 0.60. Both readings rise. Looks like "before".
- Move *along a ray from A*: tilt fixed, s changes. Interior share **constant**; departure d = s(sin α − cos α) changes linearly; hull gap changes. The interior is blind to this move.
- Move *inward along the surface's normal direction while climbing*: (3.0, h=0) → (0.5, h=0.9). Tilt 71.6° → 78.7°, so the interior residual **rises** (0.292 → 0.374, §5). Departure 2.0 → 0.4 and the hull tent shrinks from ≥ 0.48 to ≈ 0.12, so the exterior gap **falls**. One cell, one move, opposite signs.

The picture is two coordinate systems on the same half-plane: polar at A (what the self-dual pairing sees) and normal-to-surface (what the candidate drawing rules see). Content rays kept them aligned. Cells with free height let them separate. That separation is the whole content of this run.

## 2. Formal definition (proposal)

Fix an invocation with axiom A at the apex. Write `fromA p = (x_p, 1 − h_p)` as in D11.

**Cell.** A cell is a quadruple `(i, p_i(·), w_i(·), θ_i)`:

| part | type | role | supplied by |
|---|---|---|---|
| `i` | label | identity across moments (c) | application declaration, as "content identity" is today |
| `p_i(t)` | point of the slab with `departure ≥ 0`, not the apex | position (a) | observation under declared coordinate rules |
| `w_i(t)` | real in [0, 1], or missing | activation share (b) | application measurement; never geometric |
| `θ_i` | angle | the local/global–input/output trait, constant per cell (optional stipulation) | application |

Read `p_i` in polar coordinates at A: `s_i = ‖fromA p_i‖` (distance from A), `α_i = atan2(‖x_i‖, 1 − h_i)` (tilt from the axis, in [45°, 90°]), `θ_i` (azimuth). The old pair (h, d) is recoverable: `h = 1 − s cos α`, `d = s (sin α − cos α)`, and relative departure `ρ = d/(1 − h) = tan α − 1`. "Nothing inside the cone" is `α ≥ 45°`; "on the surface" is `α = 45°`.

**Configuration** at a moment: the finite set `{p_i(t)}`. Unchanged from today except that A10 (content fixes the ray) is dropped and A13 is restated as `α ≥ 45°`, `s > 0`.

**Relation (d).** For cells i, j: `B_ij = ⟨fromA p_i, fromA p_j⟩`. The Lean `pair` is already total and symmetric (`pair_comm`, `opp_symm`), so cell–cell opposition `B_ij < 0` is a defined relation today; nothing is added. In angles: `B_ij = s_i s_j (sin α_i sin α_j cos(θ_i − θ_j) + cos α_i cos α_j)`.

**Dual interior.** `I(σ) = cone ∩ ⋂_i {q : B(q, p_i) ≥ 0}` — D14 verbatim, with "expression" read as "cell". `IRV`, `ι` as D15.

**Activation.** `L2(W)` is received (S44). An application *may* declare `L2 = Σ w_i a_i / Σ w_i` over cells with capacities `a_i`; the unitization check shows the weighted fraction is the only form invariant under representation-only subdivision. The theory still does not compute it. See §6 for the geometric temptation and why it is a separate decision.

## 3. What the pairing derives, and what it cannot

**Theorem-shaped claim (checkable by hand, §5).** Let `n₀ = (0,0,0)` (base centre), `n_g = (1,0,0)` (global pole on the rim), `n_o = (0,1,0)` (output pole on the rim). Then for any finite configuration the table

```
B(n₀, p_i) = 1 − h_i            B(n_g, p_i) = x_i + (1 − h_i)
B(n_o, p_i) = y_i + (1 − h_i)   B(p_i, p_j) = ⟨fromA p_i, fromA p_j⟩
```

determines every `p_i` exactly: the first three rows give `(x_i, y_i, h_i)` by subtraction. So the pairing table *is* the configuration. The cell–cell block alone fixes it up to a rotation about A; the three landmarks fix the frame. A itself is never a node: `fromA A = 0` pairs to zero with everything, which is the formal shape of "A is only the origin of the pairing; nothing computes A" (S41, E4).

**What the interior uses of this.** `I(σ)` depends only on the *signs* of `B(q, p_i)` for cone points q, and on each cell separately: `I(σ) = ⋂_i I({p_i})` (the Lean `exprInterior_eq_iInter`). There is no pairwise term. Two cells interact in the interior only by union of carved regions. A relation between cells therefore affects the interior only through their two positions.

**What it cannot carry.** Anything that is not a function of the two positions at that moment: coupling strength (C-037's K), direction of influence, history. The pairing is symmetric, so no asymmetry; it is a function of the configuration, so no trace. These belong, by rulings already in force, to the transition law and to the parts of state outside configuration (TC-016, TC-018). Hence:

> The cone alone is not the state space. That was already the theory's position (state ⊋ configuration). Cells do not force a *second geometric structure*; they force a non-geometric datum per cell (the weight `w_i`) and leave dynamic relations where TC-018 already put them.

## 4. Each interior result under free height

Dominance today is `RayDom p q := q.2 = p.2 ∧ ∃ c ≥ 1, q.1 = c • p.1` (same height, further out). The 2-D replacement:

**TiltDom p q :⇔ same azimuth and `tan α_q ≥ tan α_p`**, i.e. `‖q.1‖ (1 − p.2) ≥ ‖p.1‖ (1 − q.2)` with `q.1 = c • p.1`, `c > 0`.

*Why it is the right replacement.* For a cone direction v (tilt γ ≤ 45°, azimuth ψ) and a cell direction u (tilt α ≥ 45°, azimuth θ):
`⟨v, u⟩ = sin γ sin α cos(ψ − θ) + cos γ cos α`.
Its derivative in α is `sin γ cos α cos(ψ − θ) − cos γ sin α ≤ sin γ cos α − cos γ sin α = sin(γ − α) ≤ 0` because `γ ≤ 45° ≤ α`. So every pairing with a cone point is non-increasing in tilt; the carved half-spaces nest. RayDom is the special case (same h, larger r ⇒ larger α). Numerically checked on a 60³ grid: the carved set of (0.9, 0, 0.5) is a strict subset of that of (0.9, 0, 0.7) (9 372 ⊂ 16 510 cells, zero in the difference the other way).

| ID | result | verdict | note |
|---|---|---|---|
| T18 | `I(σ) = cone ∩ Cdir(σ)*` | **survives unchanged** | already direction-only; it is the engine of this run |
| T19 | `0 ≤ ι ≤ 1` | survives | positional |
| T20 | `IRV = 0 ⇔ all departures 0` | survives | `departure = 0 ⇔ α = 45°`; no ray assumption used |
| T21 | one cell ≤ ½; depends on ρ only | survives | `ρ = tan α − 1`; circle-segment formula unchanged |
| T22 | ray dominance | **needs 2-D replacement** | TiltDom as above; RayDom becomes a corollary |
| T23 | only the outermost expression per content counts | **dies as stated; becomes vacuous** | a cell has one point per moment, so there is no "outermost" to choose. Across moments the surviving content is "largest tilt wins", a corollary of TiltDom |
| T24 | interior two routes (appear / move out; cease / move in) | survives **with "move" redefined as tilt change at fixed azimuth** | the Lean proof chain `outerLE_of_no_shrink → dominated_of_outerLE → exprInterior_dominated` goes through with TiltDom. If azimuth is also free, a third route "turned" is needed, or use T25 instead |
| T25 | direction-containment certificate | **survives unchanged** | fully general; the natural replacement for T24 if azimuth is free |
| T26 | surface opposes nothing behind it | survives | |
| T27 | exterior two routes under hull / shadow | **dies** | hull and shadow are RayDom-respecting, not TiltDom-respecting: §5 shows a pure move that lowers the hull gap while raising tilt. A new "A-centred" drawing rule would be needed to restore it |
| T28 | opposite residual changes need a mixed window | **dies** | counterexample in §5: one cell, one move, no appearance or cessation |
| T29 | hull/shadow: `gap = 0 ⇔ IRV = 0 ⇔ all departures 0` | survives | zero sets are positional |
| T30 | `vol(S Δ Ī) = gap + IRV` | survives | positional |
| T31 | H1 ⇔ IRV never zero (hull/shadow) | survives | positional |
| T32 | cylinder counterexample | survives | |
| E5 | input opposes output at A's level | survives | direction-only |
| A10 | content fixes the ray | **withdrawn by stipulation** | replaced by: a cell may keep its azimuth (optional) |
| A13 | expressions outside the cone, apex reserved | survives as `α ≥ 45°, s > 0` | |

Summary: everything the self-dual pairing proves on its own survives, with one definition swapped. Everything that *bridged* to the exterior through a shared notion of "moved out" dies, because that notion split in two.

## 5. Worked example a skeptic can check by hand

Units: height and horizontal distance in the cone's unit. Pairing `B(q, p) = x_q x_p + y_q y_p + (1 − h_q)(1 − h_p)`.

**Cells.** `c₁ = (0.9, 0, 0.5)` at azimuth 0° (global); `c₂ = (0, −0.9, 0.5)` at azimuth 270° (input). Both have departure `0.9 − 0.5 = 0.4`, tilt `atan(0.9/0.5) = 60.9°`.

**Step 1: the pairing table recovers the positions.**

| | base `(0,0,0)` | global pole `(1,0,0)` | output pole `(0,1,0)` | self |
|---|---|---|---|---|
| c₁ | 0.5 | 1.4 | 0.5 | 1.06 |
| c₂ | 0.5 | 0.5 | −0.4 | 1.06 |

Read off: `1 − h = 0.5`, `x = 1.4 − 0.5 = 0.9`, `y = 0.5 − 0.5 = 0` for c₁; `x = 0`, `y = −0.4 − 0.5 = −0.9` for c₂. `B(c₁, c₂) = 0 + 0 + 0.25 = 0.25 > 0`: not opposed (angle at A is 76°). c₂ pairs negatively with the output pole: input opposes output (E5).

**Step 2: one cone point, one move.** Move c₁ up at fixed r: `c₁' = (0.9, 0, 0.7)`. Cone point `Q₂ = (−0.2, 0, 0.5)` (inside: 0.2 ≤ 0.5).
`B(Q₂, c₁) = −0.18 + 0.5·0.5 = +0.07` (not opposed). `B(Q₂, c₁') = −0.18 + 0.5·0.3 = −0.03` (opposed). The move carved Q₂ out. Any point c₁ opposes, c₁' also opposes (TiltDom); check `Q = (−0.4, 0, 0.4)`: `−0.36 + 0.30 = −0.06` and `−0.36 + 0.18 = −0.18`.

**Step 3: shares by the proved circle-segment formula** `ι = (arccos a − a√(1 − a²))/π`, `a = (1 − h)/((1 − h) + d)`.
c₁: `a = 0.5/0.9 = 0.5556`, `ι = (0.9818 − 0.4620)/π = 0.1655`.
c₁': `a = 0.3/0.9 = 1/3`, `ι = (1.2310 − 0.3143)/π = 0.2918`.
Same `d` at two heights would give 0.1655 (h = 0.5) vs 0.2358 (h = 0.7): the intended height dependence of TC-019, now read as tilt.

**Step 4: the bridge-breaking move.** `P = (3, 0, 0)` → `P' = (0.5, 0, 0.9)`, one cell, same azimuth.
Tilt 71.6° → 78.7°; `ρ` 2.0 → 4.0; `ι` 0.2918 → 0.3735. **Interior residual rises.**
Hull gap at P: the hull contains the tetrahedron with vertices P, (0, 1, 0), (0, −1, 0), apex; its volume is |det| /6 with rows (3,0,−1), (0,1,−1), (0,−1,−1) from the apex: `|3·(−1·−1 − (−1)·1)|/6 = 1`. At most the half-cone `π/6 = 0.524` of it lies inside the cone, so **gap(P) ≥ 0.476** (Monte Carlo, 300 000 samples: ≈ 0.53). Hull gap at P': Monte Carlo ≈ 0.116; by hand, every hull point `(1 − t)c + tP'` has departure ≤ 0.4t and height ≥ 0.9t, which already confines the tent to a thin shell near the apex. **Exterior gap falls** by more than 0.3 while the interior share rises by 0.08. No cell appeared or ceased. T28 fails; T27's hull clause fails.

## 6. The best rival

**Rival: a cell is a ray from A.** Identity = fixed direction `(α, θ)`; the only moving coordinate is `s`, distance from A. This satisfies the stipulations literally: height changes as the cell moves (`h = 1 − s cos α`), it is never inside the cone (`α > 45°` keeps the whole ray outside), and identity is *geometric*, read off A with no label.

What it buys: the interior becomes a pure census of occupied directions (T18), constant unless a cell appears or ceases; T24 reduces to "appear/cease" only; T25 is exact. "Network = geometry" is strongest here: the cell–cell block of the pairing is fixed for the cells' lifetimes and the configuration changes only in the diagonal scale `s_i`.

What it costs: (i) two cells in one direction are indistinguishable, so applications with many like cells cannot use it; (ii) the interior cannot see any motion at all, so the companion quantity `ι` becomes a count, not a geometry of degree; (iii) it answers the open question in the concept-map record ("can a cell be more excited at unchanged departure?") by fiat: along a ray from A, departure *does* change with `s`, so the rival makes excitement = distance from A with no further choice. That is a substantive adoption, not a tidy-up.

Verdict: the rival is the right *special case* for applications with distinct directions per cell, and is what the strongest candidate becomes when the label is read off the direction. It is not the general unit.

**Second rival (recorded, not recommended): a cell with extent** — kernel-excitation proposal 2. It is a new geometric input (overlap, boundary, aggregation rules) and every point-based theorem would need rechecking. The kernel study itself concluded that extent, mass and energy answer different questions from activation. Nothing in the hinge question needs extent.

**On (b), the geometric temptation.** Polar reading at A offers two scalars the interior and exterior treat differently: direction (what the interior accounts) and distance `s` (what only the exterior sees). It is tempting to read "excitement with respect to A" as `s`, or as `ρ`. The current rulings forbid the consequence: L2 would then be computed from the configuration, and `V = L2·L3` would be a function of geometry alone. This run keeps `w_i` declared and records the temptation as a separate decision for Will: *form = direction, degree = distance from A* is available in the geometry, but adopting it changes S44.

## 7. What would falsify the proposal

- **A relation that is needed for a reading and is not a function of two positions.** If any application needs, inside the State Law or L3, a cell–cell term that is asymmetric or history-dependent, then "network = geometry at configuration level" is false, not merely incomplete. (Expected not to happen: readings use the gap, which is configuration-only by TC-018.)
- **TiltDom failing for some cone point.** The derivative argument in §4 uses only `γ ≤ 45° ≤ α`. A cone point with tilt above 45° (impossible by D1) or a cell with tilt below 45° (inside the cone, excluded by stipulation) would break nesting. If Will ever allows cells inside the cone, every row of §4 must be redone.
- **A dominance-respecting exterior rule under TiltDom.** If a candidate drawing rule is found that is monotone in tilt at fixed azimuth *and* satisfies A5–A8, then T27–T28 return and the claim "free height breaks the bridge" is only a claim about hull and shadow. The natural candidate is an A-centred sector rule (union of cone with, per cell, the fan from A between the surface and the cell, cut at the cell's distance `s`). It is not examined here.
- **Will rejecting the label.** If identity must be geometric, the strongest candidate collapses to the rival, and the general theory must then forbid two cells in one direction.

## 8. Smallest next proof and smallest next measurement

**Proof (Lean, two lemmas, no file edits here; names are suggestions).**

1. `exprInterior_scaleA`: for `c > 0` and `q` with `fromA q = c • fromA p`, `exprInterior {q} = exprInterior {p}`. One line from `pair_smul_right`. This states "the interior sees only the direction from A" at the level of a single point and is the fact behind every survival in §4.
2. `exprInterior_tiltDom`: with `TiltDom p q` as defined in §4, `exprInterior {q} ⊆ exprInterior {p}`. Proof: reduce by (1) to unit directions, then the inequality `sin(γ − α) ≤ 0`. Then re-derive `interior_two_routes` with `TiltDom` in place of `RayDom`; `exprInterior_dominated` is the only place the dominance notion enters.

Both are consistent with the current adoption status: they add no definition and adopt nothing. The negative half (hull is not TiltDom-respecting) is the §5 example and needs no proof beyond the volume bound given.

**Measurement (viewer, hard-max shadow rule, no theory change).** Take one cell at azimuth 0°. Move it on two paths and log `ι` (companion quantity) and the gap: (a) straight down a ray from A, `s` from 0.3 to 1.2 at tilt 70°; (b) along the arc of constant `s = 0.9` from tilt 50° to 85°. Prediction: on (a) `ι` is constant to numerical precision while the gap grows; on (b) `ι` grows monotonically while the gap is not monotone. A viewer that cannot produce (a) flat is not computing the ruled pairing.

## 9. Separation of proposal from adopted material

Adopted and untouched by this run: the pairing, dual interior, `ι`, T18–T32 as proved for the current axioms; the State Law; L1, L2 received, L3, V; A as apex and origin; "ι is never a reading"; TC-016, TC-018, TC-019.

Proposed here, awaiting Will: the cell quadruple (§2); `TiltDom` as the 2-D replacement for ray dominance (§4); the verdict table (§4); the reading of "network = geometry" as the Gram-matrix statement (§3) and its limit; the classification of the activation share as the sole non-geometric datum (§2, §6); the two lemmas and the viewer check (§8).

Withdrawn only if Will adopts the stipulation "height free": A10 and, with it, T23 and the exterior bridges T27–T28 under hull/shadow. Nothing is withdrawn by this document.

---

## 10. Follow-up: the A-centred drawing rule, defined and tested

Status: PROPOSAL, same limits as §0–§9. Nothing adopted; no theory or Lean edits; no commits.

### 10.1 Definition: the fan rule

Let `Cdir(σ)` be, as in T18 and D16, the closed convex cone at A generated by the reference cone's A-vectors and the cells' A-vectors `fromA p_i`. Define

```
S_fan(σ) := { q : 0 ≤ h_q ≤ 1 and fromA q ∈ Cdir(σ) }
```

the fan of directions from A spanned by the cone and the cells, cut at the base plane. It is a drawing rule in the sense of §4 of THEORY.md: configuration in, enclosing region out.

**Equivalent form (hand-checkable).** For a cell `p` at tilt `α < 90°` and azimuth `θ`, let `q*(p)` be where the ray from A through `p` meets the base plane:

```
q*(p) = (R cos θ, R sin θ, 0),   R = tan α = r_p / (1 − h_p) = 1 + ρ_p.
```

Then `S_fan(σ) = conv( C ∪ { q*(p_i) } )`: **the fan rule is the hull rule applied to the cells' central projections from A onto the base.** Proof sketch: `q*` lies in the fan, so one inclusion is convexity; for the other, write a fan point as `a·v + b·u` with `v` in the reference cone and `u` the cell direction, and split it as `λ·(v/v_z) + μ·q* + (1−λ−μ)·A` with `λ = a v_z`, `μ = b cos α`, where `v/v_z` is a base-disk point and `λ + μ ≤ 1` because the depth is at most 1.

**Single-cell closed form.** The section of `conv(C ∪ {q*})` at height `h` is `(1−h)` times the planar hull of the unit disk and a point at distance `R`. That planar hull exceeds the disk by `√(R²−1) − arccos(1/R)`. Integrating `(1−h)²` gives

```
gap_fan(α) = (1/3) · ( √(R²−1) − arccos(1/R) ),   R = tan α ≥ 1.
```

For comparison the proved circle-segment share in the same variable is `ι(α) = ( arccos(1/R) − √(R²−1)/R² ) / π`. Both are functions of `R` alone.

### 10.2 Check (1): the state-space requirements A5–A8

| req | holds? | why |
|---|---|---|
| A5 cone ⊆ S | yes | `C ⊆ conv(C ∪ ·)` |
| A6 every cell ∈ S | yes | `p = (1−h_p)·q*(p) + h_p·A`, and `A, q* ∈ S_fan`, so `p` is on a segment inside the convex set |
| A7 heights in [0,1] | yes | by construction, the fan is cut at `h = 0`; A-vectors have depth ≥ 0 so `h ≤ 1` |
| A8 finite, measurable | **yes iff every cell has `h < 1`** | convex hull of a compact set is compact; a cell at height 1 off the axis (tilt 90°) has no base projection, the fan is a half-space slab, volume infinite |

So the fan rule is admissible on configurations with all cells strictly below A's level. That is the same domain as the proved circle-segment formula ("height below 1") and as the `iotaE_top_half` boundary case. A cell at height 1 makes the gap unreadable: under the State Law the window is **Unsigned**, not a reading. A cylinder cutoff would remove the pole, which is Will's own remark at Q20c ("the cylinder itself is a chosen cutoff"); it is not added here because its radius would be a parameter the theory has not ruled.

### 10.3 Check (2): monotone under TiltDom; T27/T28 restored

`TiltDom p p'` (same azimuth, `α' ≥ α`) means `q*(p')` is further out on the *same horizontal ray* of the base plane as `q*(p)`: `RayDom q*(p) q*(p')` at height 0. The hull rule is RayDom-respecting (`hull_domResp`, proved). Hence `S_fan(σ) ⊆ S_fan(σ')` and `gap_fan(σ) ≤ gap_fan(σ')` whenever every cell of σ is tilt-dominated by a cell of σ' with the same azimuth. **The fan rule is TiltDom-respecting**, and the Lean proof is the existing `hull_domResp` composed with the base projection.

Consequences, all under the fan rule:

- **T27 restored**: gap falls ⇒ some cell ceased or its tilt fell; gap rises ⇒ some cell appeared or its tilt rose (same proof chain as `two_routes`, with TiltDom for RayDom).
- **T28 restored, and strengthened**: both residuals are monotone in tilt and both depend on the configuration only through `Cdir(σ)`. For one cell they are functions of the same scalar `R`, so they cannot move in opposite directions at all; for many cells, opposite strict changes require a mixed window.
- **T25 extends to the outside**: `places(σ) ⊆ Cdir(σ') ⇒ S_fan(σ) ⊆ S_fan(σ') ⇒ gap_fan(σ) ≤ gap_fan(σ')`. The direction-containment certificate orders the exterior gap too, with no azimuth restriction. This is the general replacement for T24/T27 if azimuth is also free.
- **T29–T31 hold** as for the hull rule (zero sets agree; total gap; H1 ⇔ IRV never zero), since `S_fan ⊇ C ⊇ I`.
- **Interior and exterior are one object**: `I(σ) = C ∩ Cdir(σ)*` and `S_fan(σ) = Cdir(σ) ∩ slab`. The accounted inside is the dual cone, the enclosing outside is the cone itself. This is "network = geometry" in its strongest available form: both residuals are determined by the set of occupied directions at A.

### 10.4 Check (3): what the fan gap measures, and L3 under it

- It is a function of **tilt and azimuth only**. It is blind to distance from A (`s`), and so to absolute departure `d` and height `h` separately. Equal relative departure `ρ = d/(1−h)` at any height gives equal gap. TC-019's intended height dependence becomes total under this rule.
- A cell moving **along its ray from A** (changing `s`, `d`, `h`, with `α` fixed) gives raw change 0 and `L3 = 0` exactly, while the hull gap moves (§10.5, row P′→P″).
- **Behaviour.** `gap_fan = 0 ⇔ all R = 1 ⇔ all cells on the surface`. It is strictly increasing in each cell's tilt, continuous, and `~ R/3` as `R → ∞`.
- **State Law.** Nothing structural changes: `L3 = n(gap_start − gap_end)`, sign and zero as T5–T6, `V = L2·L3`. Two consequences: (i) because the gap is unbounded on the admissible domain, the cylinder candidate `n(x) = x/(2π/3)` of T10 no longer satisfies A11 (it leaves `[−1, 1]`); a saturating normalization such as `x ↦ x/(1+|x|)` is needed, and no formula is selected; (ii) a cell at height 1 at either endpoint makes that endpoint's gap unreadable, hence Unsigned.

### 10.5 The §5 move under both rules, side by side

Single cell at azimuth 0°. Closed forms: `gap_fan` as in §10.1; `ι` by the circle-segment formula; hull gap by Monte Carlo (200 000 samples; for a base-plane point the hull and fan gaps coincide, which the last two rows use as a check of the closed form).

| point | (r, h) | R = tan α | tilt | s | d | ι | gap_fan | gap_hull (MC) |
|---|---|---|---|---|---|---|---|---|
| P | (3, 0) | 3 | 71.6° | 3.16 | 2.00 | 0.2918 | **0.5325** | 0.535 |
| P′ | (0.5, 0.9) | 5 | 78.7° | 0.51 | 0.40 | 0.3735 | **1.1765** | 0.115 |
| P″ (same A-ray as P′) | (0.95, 0.81) | 5 | 78.7° | 0.97 | 0.76 | 0.3735 | **1.1765** | 0.226 |
| Q | (0.9, 0.5) | 1.8 | 60.9° | 1.03 | 0.40 | 0.1655 | 0.1716 | 0.088 |
| Q′ | (0.9, 0.7) | 3 | 71.6° | 0.95 | 0.60 | 0.2918 | 0.5325 | 0.161 |
| q*(Q) = (1.8, 0) | base projection of Q | 1.8 | 60.9° | — | 0.80 | 0.1655 | 0.1716 | 0.171 |
| q*(P′) = (5, 0) | base projection of P′ | 5 | 78.7° | — | 4.00 | 0.3735 | 1.1765 | 1.138 |

Hand check of P: `√8 = 2.8284`, `arccos(1/3) = 1.2310`, difference 1.5974, over 3 is 0.5325; the §5 tetrahedron bound ≥ 0.476 is consistent. Hand check of P′: `√24 = 4.8990`, `arccos(0.2) = 1.3694`, difference 3.5296, over 3 is 1.1765. (The last row's Monte Carlo is 3 % low because the sampling box for R = 5 is large; the Q row at R = 1.8 agrees to three figures.)

Readings of the two moves:

| move | ι | gap_fan | gap_hull | bridge |
|---|---|---|---|---|
| P → P′ (tilt up, departure down) | rises 0.292 → 0.374 | **rises** 0.53 → 1.18 | **falls** 0.53 → 0.11 | fan: intact; hull: broken |
| P′ → P″ (out along the A-ray) | constant | **constant** (L3 = 0) | rises 0.11 → 0.23 | fan: nothing happened; hull: gap grew |
| Q → Q′ (up at fixed r) | rises | rises | rises | both intact |

The same configuration change is a positive, a zero, or a negative L3 depending on the rule. That is the choice in §10.6, stated in numbers.

### 10.6 Recommendation

**Adopt the A-centred (fan) rule as the drawing rule to put to Will, and keep the bridge.** Reason: under the stipulations already in force for this run (cells with free height, nothing inside the cone, the A-centred pairing adopted, L2 received as activation), the fan rule is the only candidate under which the adopted interior results keep their outside links, it has an exact closed form a skeptic can check, and its one real cost (distance from A is invisible to L3) falls on exactly the coordinate that Will's own direction wants for *degree* rather than *form* (§6, concept-map record's open question). The architecture it yields is clean: direction from A → geometry, both residuals, L3; distance from A → whatever activation is declared to be; label → identity. Reversal trigger: if Will wants motion along a ray from A to count as measured change, the fan rule is wrong and the surface rule with a dropped bridge is right.

| | keep a surface-distance rule (hull/shadow), drop the bridge | adopt the A-centred fan rule, keep the bridge |
|---|---|---|
| T27, T28 | lost; outside links reduce to zero-set agreement (T29–T31) | restored; T25 also orders the outside gap |
| what L3 reads | absolute departure and distance from A, through the tent volume | tilt and azimuth only; relative departure |
| motion along an A-ray | measured change (gap moves) | L3 = 0 exactly |
| height dependence (TC-019) | partial: interior relative, exterior absolute | total: both relative |
| closed form, one cell | none known; Monte Carlo | exact: `(√(R²−1) − arccos(1/R))/3` |
| cells at A's level (h = 1) | finite gap | gap infinite; window Unsigned; or a cylinder cutoff parameter |
| normalization | T10 cylinder candidate usable as today | T10 candidate fails A11; a saturating `n` required (none selected) |
| drawing rule status (§12) | stays open, as the theory has insisted | a rule is selected: the largest single ruling in this area so far |
| viewer (hard-max shadow) | unchanged | must change to base-projection hull |
| the coordinate `s` | read by L3 | read by nothing in the theory unless activation is tied to it |
| "network = geometry" | interior only | both residuals are functions of `Cdir(σ)` |
| explanatory burden | why two residuals of one state can disagree in sign within one move | why a cell's distance from A is not geometric change |

Smallest next proof under this recommendation: `fan_eq_hull_of_baseProj` (the equivalent form in §10.1) and `fan_tiltDomResp` as `hull_domResp` composed with projection; then `two_routes` and `residuals_oppose_needs_mixed` re-instantiated with the fan rule. Smallest measurement: the §8 viewer check, now with the prediction that under the fan rule the gap, not only ι, is flat on path (a).

---

## 11. Follow-up: a distance-aware A-centred rule (the sector rule)

Status: PROPOSAL. Asked for by Will on 2026-10-22 ("Not done" to "is the A-centred line of rules done?", "Go ahead"). Same limits: no theory or Lean edits, no commits. Written after Will's answers of the same day: azimuth can change; a turned cell is the same cell; height may differ between moments; a cell level with A is another A; motion along a ray from A is measured change.

### 11.1 Why the fan rule is out and what replaces it

The fan rule (§10) reads direction only; its gap is constant along every ray from A (§10.4). Will's ruling that motion along a ray from A changes L3 excludes it as the rule L3 is built on. The repair is to keep the fan's direction reading and add the one coordinate the fan threw away: distance from A.

### 11.2 Definition

For a cell `p` with `fromA p = s·u` (`s = ‖fromA p‖`, `u` the unit direction from A), its **sector** is

```
Sec(p) := { q : 0 ≤ h_q ≤ 1,  fromA q ∈ Cdir({p}),  ‖fromA q‖ ≤ s }
```

the fan of directions spanned by the reference cone and `p` (as in §10), cut by the sphere of radius `s` about A instead of by the base plane. The **sector rule** is

```
S_sec(σ) := C ∪ ⋃_{i} Sec(p_i).
```

Picture: stand at A; each cell sweeps out the directions between the cone and itself, out to its own distance. The fan rule is the `s → ∞` limit, and for a cell on the base plane the two coincide (every ray of the fan reaches the base within distance `s`).

**One-cell closed form.** For `s ≤ 1` the ball never crosses the base plane, so the sector outside the cone is a solid angle times `s³/3`:

```
gap_sec(α, s) = (s³ / 3) · Ω(R),   R = tan α,
Ω(R) = √2 · arccos(1/R) + 2 · arcsin( √(1+R²) / (√2 R) ) − π.
```

`Ω(R)` is the solid angle of the "tent" the cell adds to the cone's 45° cap on the sphere of directions, by spherical trigonometry (two right spherical triangles with vertices at the axis, the cell direction and the tangency points, minus the cap sector between them). It is 0 at `R = 1` (on the surface), increasing, and tends to `π(√2 − 1)/2 ≈ 0.651` as the cell approaches A's level. Numerically checked against direct sampling on the sphere at R = 1.8, 3, 5 (0.131 / 0.281 / 0.406, sampling agrees to within its noise). For `s > 1` the sphere is cut by the base plane and the volume is numerical.

### 11.3 Check (1): A5–A8

| req | holds? | why |
|---|---|---|
| A5 cone ⊆ S | yes | by the union |
| A6 every cell ∈ S | yes | `p` has direction `u ∈ Cdir({p})` and distance exactly `s` |
| A7 heights in [0,1] | yes | by definition |
| A8 finite, measurable | **yes, unconditionally** | each sector lies in the ball of radius `s`; the set is closed. No infinite-gap case, so the rule is admissible even if cells at A's level were allowed |

The rule is also a closure operator on point sets in the slab (extensive, monotone, idempotent: a point inside a sector has a smaller sector), which is the shape the Lean `DomResp` machinery expects.

### 11.4 Check (2): monotonicity, with azimuth free and identity by label

Define **A-dominance**: `ADom p q :⇔ fromA p ∈ Cdir({q}) ∧ ‖fromA p‖ ≤ ‖fromA q‖` ("q covers p's direction and is at least as far from A"). Then `Sec(p) ⊆ Sec(q)`. Three facts:

- `RayDom p q ⇒ ADom p q` (same height, further out: both tilt and distance rise). So the sector rule is dominance-respecting **in the Lean's existing sense**, and `two_routes` would hold for it verbatim on the old `Placement`.
- `TiltDom p q ∧ s_p ≤ s_q ⇒ ADom p q` (F7 of the review gives the direction half).
- A-dominance needs no azimuth assumption: direction containment is a statement about `Cdir`, which is azimuth-aware.

**Two-routes law for labelled cells, azimuth free.** Compare records by cell label (Will: a turned cell is the same cell). If no cell ceased and every persisting cell `i` satisfies `ADom p_i(t₀) p_i(t₁)`, then `S_sec(σ₀) ⊆ S_sec(σ₁)` and the gap did not fall. Contrapositive:

> gap falls ⇒ some cell ceased, or some persisting cell **drew in** (its old direction is not in its new fan, or it came closer to A); gap rises ⇒ some cell appeared, or some cell **drew out**.

The interior has the same shape with the direction half only: IRV falls ⇒ ceased or **turned in** (old direction not in new fan); rises ⇒ appeared or **turned out**. Since turned-in implies drew-in, the interior's routes are a sub-case of the sector gap's routes. This is the replacement for T24 and T27 that survives Will's free-azimuth answer; the fixed-azimuth T24 of the review (F2) is its special case.

**T28 is replaced, not restored.** One cell can turn out while coming closer to A (§5's move: tilt 71.6° → 78.7°, `s` 3.16 → 0.51). Then IRV rises and the sector gap falls with no appearance or cessation. Any rule that registers distance from A, which Will's ruling requires, admits this. The correct statement is:

> strictly opposite changes of the two residuals require, in some cell, a **mixed move**: a direction that left the old fan together with a sector not contained in the new one (a turn out with a draw in, or the mirror), or an appearance paired with a draw in, or a cessation paired with a draw out.

That is a necessary condition on single cells, where T28 was a necessary condition on windows.

### 11.5 Check (3): what the gap measures; L3

- For one cell below the base-plane cut, `gap_sec = (s³/3)·Ω(tan α)`: a product of a **distance factor** `s³` and a **direction factor** `Ω`. Direction is bounded (`Ω < 0.651`); distance is not, until the slab cut. Equal departure at different tilts gives different gaps, as under the hull rule.
- Motion along a ray from A: gap scales as `s³` (below the cut). Will's ruling is met.
- Motion along the surface (`α = 45°`, any `s`): gap 0, as for every candidate.
- L3: sign and zero as T5–T6; the raw change is bounded for bounded configurations; whether the T10 cylinder candidate stays admissible depends on the domain condition it carries and is not checked here. A cell at A's level is excluded by Will's ruling, and even if present gives a finite gap.

### 11.6 Side by side: the §5 moves under hull, fan, sector

Single cell at azimuth 0°. `ι` by the circle-segment formula; hull by Monte Carlo (lead-verified in §10.5); fan by the §10 closed form; sector by the §11.2 closed form when `s ≤ 1`, Monte Carlo (150 000 samples) otherwise.

| point | (r, h) | R | s | ι | gap_hull | gap_fan | gap_sec |
|---|---|---|---|---|---|---|---|
| P | (3, 0) | 3 | 3.16 | 0.2918 | 0.535 | 0.5325 | 0.535 (MC; equals fan, base-plane cell) |
| P′ | (0.5, 0.9) | 5 | 0.51 | 0.3735 | 0.115 | 1.1765 | **0.0179** |
| P″ (same A-ray as P′) | (0.95, 0.81) | 5 | 0.97 | 0.3735 | 0.226 | 1.1765 | **0.1230** |
| Q | (0.9, 0.5) | 1.8 | 1.03 | 0.1655 | 0.088 | 0.1716 | 0.047 (MC) |
| Q′ | (0.9, 0.7) | 3 | 0.95 | 0.2918 | 0.161 | 0.5325 | 0.0801 |

Hand check of P′: `Ω(5) = √2·1.3694 + 2·0.8052 − π = 0.4054`; `s³/3 = 0.1327/3 = 0.04424`; product 0.0179. Hand check of P″: same `Ω`, `s³/3 = 0.9102/3 = 0.3034`; product 0.1230.

| move | ι | hull | fan | sector |
|---|---|---|---|---|
| P → P′ (turn out, draw in) | rises | falls | rises | **falls** (mixed move, §11.4) |
| P′ → P″ (out along the A-ray) | constant | rises | constant | **rises** ×6.9 (`s³`) |
| Q → Q′ (up at fixed r) | rises | rises | rises | rises |
| two cells at Q′, same azimuth → opposite azimuth (the review's F2 turn) | 0.306 → 0.611 | not computed | 0.5325 → 1.065 | 0.0801 → 0.1602 (tents disjoint: tangency half-angle 70.5° < 90°) |

The sector rule registers every move the hull registers, agrees with the interior wherever only direction changed, and differs from the hull in weighting: it reads distance from A cubed, the hull reads a tent volume to the surface.

### 11.7 What it costs, against the alternatives

| | hull / shadow (surface-distance, frame-free) | fan (direction only; excluded by Will's ruling) | sector (direction + distance from A) |
|---|---|---|---|
| registers motion along an A-ray | yes | no | yes (`s³`) |
| two-routes law with free azimuth and labelled cells | not available: hull is not monotone in tilt or in departure once height is free (review F1) | T24-style, direction only | yes, via A-dominance (§11.4) |
| relation to the interior's routes | none | identical | interior routes are a sub-case |
| T28 | fails, no replacement | holds for one cell | replaced by the mixed-move condition |
| closed form, one cell | none | exact | exact for `s ≤ 1` |
| A5–A8 | yes | fails at A's level | yes, unconditionally |
| convexity | hull convex; shadow not | convex | not convex (union of sectors) |
| frame | frame-free | A's frame | A's frame; it is the first candidate that reads the geometry in the same coordinates the pairing uses |
| selection cost | none, already candidates | a selection | a selection, and a new one |
| modelling commitment | tent to the surface | none beyond direction | distance from A enters as a cube: a cell twice as far from A counts eight times as much |

### 11.8 Recommendation and smallest next steps

Put the sector rule to Will as the **third candidate** beside hull and shadow, not as a selection. It is the only candidate examined that satisfies all of Will's rulings of 2026-10-22 at once and still has a two-routes law and a replacement for T28; what it changes is the weighting of distance, which is a modelling choice for Will (the `s³` is the geometry's own, not a parameter, but a rule reading `s` differently could be defined).

Lean, smallest first:
1. `sector_domResp`: `RayDom p q → Sec p ⊆ Sec q`, and hence `two_routes` for the sector rule on the existing `Placement`, with no new bookkeeping. This reuses the existing `DomResp` machinery once `Sec` is shown to be a closure operator.
2. `ADom` as a definition, `adom_of_rayDom`, `sec_mono_of_adom`, and `two_routes_cell_sector` on a labelled cell placement with free azimuth.
3. The mixed-move theorem as the T28 replacement, with the §5 move (P → P′) as its witness model: IRV 0.2918 → 0.3735 by the circle-segment formula, sector gap 0.535 → 0.0179 by the closed form (upper bound at P′ is exact; lower bound at P is the fan value, which the base-plane equality gives).

Viewer: add the sector rule beside the hard-max shadow and run the §8 paths; prediction: path (a) down an A-ray gives `ι` flat and sector gap rising as `s³`; path (b) at fixed `s` gives both rising with tilt.

---

## 12. Errata to §11 (2026-10-22, reported by the worlds-viewer-cells implementation; independently confirmed in records/runs/20261022-worlds-viewer-cells/REVIEW.md)

1. **§11.2, domain of the sector closed form.** `gap_sec = (s³/3)·Ω(R)` holds for `s ≤ √2`, not only `s ≤ 1`. For `s > 1` the ball exceeds the base plane only along directions inside the cone's own 45° cap, which contribute no gap; the tent directions (tilt > 45°) meet the base plane at distance `1/cos(tilt) > √2`. The `s ≤ 1` statement was conservative, not wrong. Verified numerically to ~1e-16 at s = 1.03, 1.19, 1.22 by `obelisk.polar` (branch worlds-viewer-cells), and confirmed by an independent Monte Carlo in REVIEW.md (agrees at s = 0.95, 1.2, 1.4; departs at 1.5, 1.8).
2. **§11.5 and §11.6, `Ω(5)`.** The hand value 0.4054 came from rounding `arcsin(√26/(5√2))` to 0.8052; it is 0.80540, so `Ω(5) = 0.40589`. The products quoted (P′ 0.0179, P″ 0.1230) are unaffected at the precision shown.
3. **§11.6 table, two cells at Q′, same → opposite azimuth.** The column headed ι gave 0.306 → 0.611, which are `irv` values (share × π/3), not shares. The shares are 0.2918 → 0.5836. The sector values 0.0801 → 0.1602 are correct.
4. **§11.6 hand checks.** `s³` at P′ is 0.13257 (s = 0.509902) and at P″ 0.90933 (s = 0.968814); the quoted products 0.0179 and 0.1230 are correct with `Ω(5) = 0.40589`. (The old hand check reached 0.1230 through a high `s³` and a low `Ω` that cancelled.)
5. **§11.8 item 3.** "IRV 0.2918 → 0.3735" are shares `ι`; `irv` is 0.3056 → 0.3911.
