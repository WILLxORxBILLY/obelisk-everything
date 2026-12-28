Agent-written 2026-11-09 (strand S1 of the Obelisk survey ordered by Billy). Read-only survey; nothing in obelisk-theory was changed.

# S1: Obelisk as mathematics

Repository: `/Users/wrm/Developer/obelisk-theory`. Checked-out branch `research/cone-3d-dynamics-20261109`; `git diff --stat main -- theory origin` is empty, so every file cited below is identical to `main`. The branch's `research/handoffs/cone-dynamics-20261109/` was not opened. No Lean, lake, make, Python or build was run. Line numbers are from the working tree, which matches `main` for these files.

Abbreviations for paths:
- `L/` = `theory/proofs/lean/Obelisk/` (the build root's modules)
- `DR/` = `theory/formalization/draft/`
- `RT/` = `origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/lean-test/Obelisk/`
- `FD/` = `origin/origin-2026-09/founding-downloads/Archive/obelisk-proof-2026-09-20_072235/workstreams/`
- `PB/` = `origin/origin-2026-09/proof-bundle-and-session-seal/obelisk-session-seal-2026-09-23-v2/prior-seal/baseline/docs/research/obelisk-three-layer-reproof/proofs/`

## 0. What I read, and what I did not

Read in full: `theory/proofs/lean/Obelisk.lean`; `L/Core.lean`, `L/StateLaw.lean`, `L/Geometry.lean`, `L/Residual.lean`, `L/Coverage.lean`, `L/Model.lean`; all five drafts in `DR/` (StateProbability: every declaration and doc-comment, not every proof line); `FD/17-dynamics-certificate/DynamicsCertificate.lean`; `theory/THEORY.md`; `theory/PROOFS.md`; `theory/formalization/RULES.md`, `REVIEW.md`, `STATUS.md`; `theory/CONNECTED-RESEARCH.md` §8.

Read as every declaration statement plus every doc-comment, proof bodies skipped (an `awk` extraction of `/-- … -/`, `/-! … -/` blocks and declaration headers up to `:=`): all other 20 build-root modules (Interior, Consequences, CircleSegment, Lipschitz, RelDeparture, RelDepartureRecovery, Aperture, Arrangement, Boundary, DiminishingReturns, FiniteSandwich, Cells, CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep). For a few definitions whose body matters I read the body (cited where used).

Read as header doc-comment plus declaration names (and some statements): `FD/07`, `FD/10`, `FD/12`, `FD/15`, `FD/18`, `FD/21`; `PB/Core`, `PB/Dynamics`, `PB/Cone`, `PB/Semantics`, `PB/HeightComposition`, `PB/Joined`; `RT/Research.lean`, `RT/Deep/{L01Duality, L03Dynamics, L07Order, C10Attack, L05Stigmergy, L04Work, L09Windows (header)}`, `RT/Deep/{F1…F8, Breakthrough}` (headers only), `RT/Deep2/{G1…G8, P02DynamicsClass, P06L2Geometry, D05Attack, Breakthrough2}` (headers; P02 and P06 with declaration statements).

Partly read: `theory/proofs/CLAIM-MAP.md` (sections state-law-domain through circle-segment, attraction, reach-in-sweep, header-status; the rest only by heading); `theory/CLAIMS.jsonl` (all 285 rows by `jq`: counts by kind/status, and the full statement of every `conjecture`, `hypothesis` and `claim-map` row); `theory/claims-bindings.json` (head only); `theory/proofs/claim-map.json` (head only); `theory/formalization/GAPS.md` (status line and headings); `theory/formalization/LEAN.md` §4 drafts; `theory/conjectures/C-035…md`.

Not read: `theory/formalization/{ONTOLOGY.md, ONTOLOGY.json, SIGNATURE.md, SYNTAX.md, TRACE.md}`; the bodies of `RT/Deep/{L02*, L06, L08, L10, W4C*, F1Attack}`, `RT/Deep2/{D01–D04, D08, D09, P04Gauge, P07Stigmergy}` beyond file names; `FD/` workstreams other than 07, 10, 12, 15, 17, 18, 21; the historical `theory/formalization/lean/` duplicate beyond confirming which of its seven files differ from the live ones (Coverage identical; the other six differ, as TC-030 says). Reason: volume (the historical Lean is 27,910 lines in 74 files) and the brief's priority on the build root.

Build-root size: 26 modules, 12,087 lines, 952 `theorem`/`lemma` declarations (count per file in §C.0). No `sorry`, `admit` or `axiom` occurs in `L/` (grep). `theory/proofs/lean/check/` is 22 files of `#print axioms` lines (e.g. `check/Axioms.lean`, `check/CellEraUpdateAxioms.lean`) whose purpose is to make the build report each declaration's kernel axioms; expected output is only `propext`, `Classical.choice`, `Quot.sound` (header of `check/CellEraUpdateAxioms.lean`). The drafts in `DR/` are not imported by the root; `theory/formalization/LEAN.md` lines 86–99 gives the separate `lake env lean` command for each.

---

## A. The object model

Every primitive below is either a Lean `structure`, a `def` of a set/function, or an abbreviation. Mathematically, Obelisk's formal universe is: an abstract axiom type and space type tied by an injection; an ordered type of moments; a fixed solid in ℝ³; finite (or arbitrary) sets of points outside that solid; operators that "draw" a region around those points; Lebesgue volumes of differences of regions; and a four-valued verdict computed from per-window records. Nothing is a differential equation, a measure on histories, or a stochastic process in the build root.

### A.1 Core (`L/Core.lean`)

| Name | Exact Lean | What it is mathematically |
|---|---|---|
| `Spaces` (32–35) | `structure Spaces (Ax Sp : Type*) where space : Ax → Sp; axiomOf : Sp → Ax; axiomOf_space : ∀ a, axiomOf (space a) = a` | A section–retraction pair: `space` is injective with left inverse `axiomOf`. Nothing about geometry. |
| `Invocation` (44–47) | `structure Invocation (M Ax : Type*) [LinearOrder M] where axiomA : Option Ax; span : Set M; span_ordConnected : span.OrdConnected` | An order-interval of moments tagged with one axiom or none. **Never used by any other declaration in the build root** (grep). |
| `Agents` (68–73) | `structure Agents (M Agent Pattern : Type*) where target : Agent → M → Pattern; nestedIn : Agent → Agent → Prop; GoalDirected : Agent → Prop` | A time-indexed target map plus an arbitrary binary relation and an arbitrary predicate. No law, no link to cells. Doc-comment: "Nothing here says how cells move (W-050)… L2 is never computed from agents". Never used elsewhere. |
| `Configurations` (79–84) | `expresses : Expression → Content; moment : Expression → M; config : M → Set Expression; config_moment : ∀ s e, e ∈ config s → moment e = s` | A moment-indexed family of sets of expressions, each expression stamped with its moment and a content. Marked "older units" (TC-030). |
| `Configurations.HasState` (92) | `∃ e ∈ C.config s, C.expresses e = c` | Predicate. |
| `Dynamics` (107) | `def Dynamics (M St : Type*) := (M → St) → Prop` | **A predicate on state histories** (a set of trajectories). Doc: "the law that drives the change in the gap… Modelled only as a property of state histories; no law is selected." Never instantiated or used anywhere in the build root. |
| `Capacity`, `SuppliedWork`, `RequiredWork`, `Density` (111–116) | each `structure X where val : ℝ` | Four distinct wrapper types around a real, so "no equation between them can even be written" (doc 109–110). No laws, never used. |
| `H1_SurfaceAsymptoticLimit` (122) | `def H1_SurfaceAsymptoticLimit {M : Type*} (gap : M → ℝ) : Prop := ∀ s, 0 < gap s` | A predicate on a real-valued gap history: never zero. Never asserted. **Also never referenced by name by any other theorem** (the H1 theorems in Interior/Cells restate `∀ s, 0 < …` inline). |

### A.2 State Law objects (`L/StateLaw.lean`)

| Name | Exact Lean | Mathematically |
|---|---|---|
| `L2Val` (25) | `abbrev L2Val := Set.Icc (0 : ℝ) 1` | Subtype of [0,1]. |
| `Normalization` (28–32) | `toFun : ℝ → ℝ; map_zero : toFun 0 = 0; strictMono : StrictMono toFun; bounded : ∀ x, -1 ≤ toFun x ∧ toFun x ≤ 1` | Any strictly increasing ℝ → [−1,1] fixing 0. A parameter, never chosen. |
| `Window` (56–59) | `start : M; stop : M; lt : start < stop` | A pair t′ < t in a linear order. |
| `Window.Mem` (62–63) | `W.start < s ∧ s ≤ W.stop` | The half-open interval (t′, t]. |
| `WindowData` (66–79) | fields `W : Window M; axiomA : Option Ax; L1 : Ax → M → Bool; L2 : Option L2Val; gapStart : Option ℝ; gapStop : Option ℝ; cut : ∀ a, axiomA = some a → ∀ s u, W.Mem s → W.Mem u → L1 a s = L1 a u` | A record of one window: an optional axiom, an arbitrary Boolean operativity function, an optional activation value, two optional real numbers ("the gap shown by the record"), and the constraint that L1 is constant on the window. **The two gaps are arbitrary reals: nothing in the type ties them to any geometric volume.** |
| `Outcome` (82–86) | `inductive Outcome \| reading (l2 l3 v : ℝ) \| absent \| inoperative \| unsigned` | Four-constructor sum type; only `reading` carries numbers. |
| `Outcome.number` (89–91) | `reading _ _ v ↦ some v`, else `none` | |

### A.3 Geometry (`L/Geometry.lean`, `L/Residual.lean`)

| Name | Exact Lean | Mathematically |
|---|---|---|
| `Place` (40–45) | `height : ℝ; direction : Real.Angle; axisDist : ℝ; height_mem : height ∈ Set.Icc 0 1; dist_nonneg : 0 ≤ axisDist` | Cylindrical coordinates (h, θ, r) with h ∈ [0,1], r ≥ 0. |
| `coneRadius` (48) | `1 - h` | |
| `Place.Outside` (52–53) | `coneRadius p.height ≤ p.axisDist ∧ ¬ (p.height = 1 ∧ p.axisDist = 0)` | On or outside the lateral surface, not the apex. **Admits height 1 off the axis.** |
| `Place.departure` (56) | `p.axisDist - coneRadius p.height` | d = r − (1 − h), the horizontal distance to the lateral surface at the place's own height. |
| `globalDir, outputDir, localDir, inputDir` (60–63) | `0, π/2, π, −π/2` as `Real.Angle` | Labels. |
| `Placement` (85–88) | `expresses : Expression → Content; place : Expression → Place; outside : ∀ e, (place e).Outside` | Older-unit placement. Since TC-030 it has no ray field. |
| `Placement.OlderEncodingFixedRay` (101–103) | `∃ ray : Ct → ℝ × Real.Angle, ∀ e, (P.place e).height = (ray (P.expresses e)).1 ∧ (P.place e).direction = (ray (P.expresses e)).2` | The withdrawn A10, now a named hypothesis. |
| `CompatFn` (133–137) | `f : ℝ → ℝ; at_zero : f 0 = 1; anti : StrictAntiOn f (Set.Ici 0); pos : ∀ d, 0 ≤ d → 0 < f d` | Any positive strictly decreasing function on [0,∞) equal to 1 at 0. Parameter. |
| `Applicable` (158–159) | `∃ p : Place, p.Outside ∧ p.height = ray.1 ∧ p.direction = ray.2` | Older-unit predicate. |
| `Point` (176) | `abbrev Point := EuclideanSpace ℝ (Fin 2) × ℝ` | ℝ² × ℝ: horizontal plane times height. |
| `cone` (179) | `{p \| 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ 1 - p.2}` | The closed solid right circular cone, base radius 1 at h = 0, apex (0,1), 45° sides. A fixed global constant: **it does not depend on A or on anything else.** |
| `cylinder` (182) | `{p \| 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ 1}` | Candidate only. |
| `apexPt` (185) | `(0, 1)` | |
| `StateSpace` (`L/Residual.lean` 26–31) | `carrier : Set Point; measurable : MeasurableSet carrier; cone_subset : cone ⊆ carrier; slab : ∀ p ∈ carrier, 0 ≤ p.2 ∧ p.2 ≤ 1; finite : volume carrier ≠ ⊤` | A measurable finite-volume region in the slab containing the cone. **Does not require containing any cell/expression** (RULES A6 not encoded; A6 is reopened by W-029). |
| `StateSpace.residual` (38), `residualVolume` (41) | `S.carrier \ cone`; `(volume S.carrier).toReal - π / 3` | The exterior residual and its volume, "the gap". |
| `cylinderNorm` (Residual 70) | `x / (2π/3)` | Candidate normalization; not a `Normalization` (unbounded on ℝ). |

### A.4 Interior objects (`L/Interior.lean`, namespace `Obelisk.Interior`)

| Name | Exact Lean | Mathematically |
|---|---|---|
| `Plane` (66) | `EuclideanSpace ℝ (Fin 2)` | |
| `roundCone k` (69) | `{q : Plane × ℝ \| ‖q.1‖ ≤ k * q.2}` | Infinite round cone of slope k, tip at origin, in the "flipped" coordinates (horizontal, depth s = 1−h). |
| `pair` (73) | `inner ℝ y.1 q.1 + y.2 * q.2` | The Euclidean inner product on ℝ²×ℝ. |
| `dual K` (76) | `{y \| ∀ q ∈ K, 0 ≤ pair y q}` | The dual cone. |
| `fromA` (179) | `(p.1, 1 - p.2)` | Coordinates measured from A (depth below A). |
| `Opp p q` (183) | `pair (fromA q) (fromA p) < 0` | "Opposes": angle at A between the two directions exceeds 90°. |
| `slab` (189) | `{p \| 0 ≤ p.2 ∧ p.2 ≤ 1}` | |
| `trunc k` (192) | `{q \| q ∈ roundCone k ∧ q.2 ≤ 1}` | |
| `Excludes K p` (252) | `∃ y ∈ K, pair y p < 0` | |
| `dualIn C` (276–277) | `{q \| 0 ≤ q.2 ∧ q.2 ≤ 1 ∧ ∀ p ∈ C, 0 ≤ pair (fromA q) (fromA p)}` | Slab points that no point of C opposes. |
| `exprInterior P` (329–330) | `{q \| q ∈ cone ∧ ∀ p ∈ P, 0 ≤ pair (fromA q) (fromA p)}` | **The accounted (dual) interior**: cone points that no listed point opposes. An intersection of the cone with closed half-spaces through A, one per point. |
| `irv X` (427) | `(volume (cone \ exprInterior X)).toReal` | Interior residual volume (IRV). |
| `iotaE X` (430) | `irv X / (π / 3)` | Interior share ι ∈ [0,1]. |
| `IRV C`, `iota C` (469, 472) | same with `dualIn C` in place of `exprInterior` | The drawing-dependent versions. |
| `dirVec θ`, `toPoint p` (489, 500) | `toPoint p = (p.axisDist • dirVec p.direction, p.height)` | Place → Point. |
| `RayDom p q` (515) | `q.2 = p.2 ∧ ∃ c : ℝ, 1 ≤ c ∧ q.1 = c • p.1` | Same height, same azimuth, at least as far out. |
| `Dominated X Y` (518) | `∀ p ∈ X, ∃ q ∈ Y, RayDom p q` | |
| `pt`, `placesOf` (542, 545) | `placesOf P S = pt P '' S` | Image of a set of expressions. |
| `ExpressedIn, Ceased, Appeared, Persists, Inward, Outward, ShrinkEvent, GrowthEvent, OuterLE, Outermost` (553–592, 940) | bodies quoted in §C.4 | Bookkeeping predicates between two records S₀, S₁ (ADDED). |
| `towardA t q` (751) | `(t • q.1, 1 - t * (1 - q.2))` | Homothety about A with factor t. |
| `mirror` (838) | `(-q.1, q.2)` | |
| `drawn Dr X` (991) | `Dr (X ∪ cone)` for `Dr : ClosureOperator (Set Point)` | **A drawing rule is a closure operator on sets of points** (extensive, monotone, idempotent). |
| `gapOf Dr X` (994–995) | `(volume (drawn Dr X)).toReal - Real.pi / 3` | The gap of the drawn region. Note `toReal ⊤ = 0`, so an infinite drawn volume gives −π/3; theorems guard with `volume … ≠ ⊤`. |
| `Encloses Dr Y X` (998) | `X ⊆ drawn Dr Y` | |
| `DomResp Dr` (1027–1028) | `∀ p q : Point, 0 ≤ p.2 → p.2 ≤ 1 → RayDom p q → p ∈ drawn Dr {q}` | "Dominance-respecting" drawing rule. |
| `CdirFun X`, `Cdir` (1041–1054) | `{p \| ∀ r, (∀ x ∈ cone ∪ X, 0 ≤ pair (fromA r) (fromA x)) → 0 ≤ pair (fromA r) (fromA p)}`, packaged as `ClosureOperator.mk₂` | The closed convex cone of directions at A spanned by the cone and X (the bidual). |
| `shadowFun`, `shadowCl` (1164–1167) | `cone ∪ ⋃ p ∈ X, convexHull ℝ ({p} ∪ cone)` as a closure operator | The shadow (later "tent") rule. |
| `Reach q p`, `reachFun`, `reachCl` (1204–1218) | `‖q.1 - p.1‖ ≤ p.2 - q.2`; `X ∪ {q \| 0 ≤ q.2 ∧ ∃ p ∈ X, Reach q p}` | The straight-down 45° cone below each point. Witness only since W-040. |
| `shadowOf p` (1403) | `convexHull ℝ ({p} ∪ cone)` | One point's tent. |
| `tube R` (1512) | `{p \| 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ R}` | |
| `hullSpace`, `shadowSpace` (1749, 1759) | `StateSpace` with carrier `drawn (convexHull ℝ) X` resp. `drawn shadowCl X`, for finite X in the slab | Admissibility witnesses. |
| `q1`, `SCyl` (1850, 1866) | `(e0, 0)`; cylinder as a `StateSpace` | Counterexample data. |
| `plA`, `plB`, `MA`, `MB` (1941–1972) | model places/placements | Non-vacuity models. |

### A.5 Later geometric primitives

| Name | File:line | Exact Lean / meaning |
|---|---|---|
| `segA h d` | `L/CircleSegment.lean:28` | `(1 - h) / ((1 - h) + d)` |
| `baseCap a u` | CircleSegment 31 | `{y \| ‖y‖ ≤ 1 ∧ inner ℝ y u ≤ -a}` (circular segment of the unit disc) |
| `coneOver S` | CircleSegment 325 | cone over a base set with apex A |
| `relDepPlace ρ` | `L/Lipschitz.lean:32` | height 0, global direction, axis distance `|1+ρ|` |
| `aOf ρ`, `g a`, `G ρ`, `F ρ`, `L`, `ρstar` | Lipschitz 58–73 | `1/(1+ρ)`; `arccos a − a√(1−a²)`; `g (aOf ρ)/π`; `iotaE {toPoint (relDepPlace ρ)}`; `4/(3√3π)`; `√(3/2) − 1` |
| `apertureA lam h d` | `L/Aperture.lean:58` | `lam(1−h)/(lam(1−h)+d)` |
| `wSame`, `wOpp` | `L/Arrangement.lean:197, 201` | witness places |
| `TiltDom p q` | `L/Cells.lean:54–55` | `∃ c : ℝ, 0 < c ∧ q.1 = c • p.1 ∧ 1 - q.2 ≤ c * (1 - p.2)` (same azimuth, tilt from A at least as large) |
| `Cells` | Cells 109–113 | `structure Cells (Label M : Type*) where place : Label → M → Place; present : M → Set Label; outside : ∀ l s, (place l s).Outside; height_lt_one : ∀ l s, (place l s).height < 1`. **The current unit.** A labelled, moment-indexed placement with a presence set; no ray, no azimuth constraint, no dynamics. |
| `Cells.pt`, `placesAt`, `placesOfAt` | Cells 120, 123, 126 | `placesAt s = (fun l => C.pt l s) '' C.present s` — the configuration at a moment as a set of points |
| `Cells.Ceased/Appeared/Persists/DrewIn/DrewOut/tanTilt/TiltRose/TiltFell/Turned/GrowthEventDep/ShrinkEventDep/GrowthEventTilt/ShrinkEventTilt` | Cells 309–335 | Bookkeeping between two moments (bodies read: `DrewIn = departure fell`; `tanTilt p = p.axisDist / (1 - p.height)`; `Turned = direction ≠`) |
| `coneTube a`, `obliqueCone`, `cellP`, `cellP'`, `moveModel`, `turnModel` | Cells 384, 421, 448, 452, 626, 744 | witness solids and models |
| `unionRule W X` | `L/CellRules.lean:69` | `cone ∪ ⋃ p ∈ X, W p` for a per-point region map `W : Point → Set Point` |
| `Hereditary`, `ConeHereditary`, `IsClosureRule`, `unionCl` | CellRules 73, 80, 84, 196 | heredity conditions; closure laws; the closure operator of a cone-hereditary union rule |
| `distA p` | CellRules 240 | `√(‖p.1‖² + (1 − p.2)²)`, Euclidean distance from A |
| `Sec p` | CellRules 340 | `{q \| q ∈ slab ∧ q ∈ Cdir {p} ∧ distA q ≤ distA p}` — **the sector** ("own-distance drawing") |
| `secW`, `sectorCl`, `sectorSpace` | CellRules 409, 431, 469 | sector as closure operator / admissible state space |
| `ADom p q` | CellRules 497 | `p ∈ Cdir {q} ∧ distA p ≤ distA q` (A-dominance) |
| `TurnedIn, TurnedOut, ADrewIn, ADrewOut` | CellRules 553–560 | cell bookkeeping in direction / A-dominance sense |
| `iceCream R`, `basePt R`, `nearApex`, `cellQ`, `cellQ'` | CellRules 895, 1309, 763, 1704, 1707 | |
| `vcone` | `L/WeekFacts.lean:65` | `{v \| ‖v.1‖ ≤ -v.2}` |
| `sweep p` | WeekFacts 70–71 | `{q \| q ∈ slab ∧ ∃ t ∈ Set.Icc 0 1, ‖q.1 - t • p.1‖ ≤ 1 - t * (1 - p.2) - q.2}` = `([A,p] + vcone) ∩ slab` (`sweep_eq`, 78) — **the Minkowski sweep / slid cone** |
| `lpair`, `reflectA`, `reflectPt`, `exprInteriorL`, `irvL` | WeekFacts 407–454 | Lorentzian pairing `y.2*q.2 − ⟪y.1,q.1⟫` and its interior |
| `NeverRaises W Adm M` | WeekFacts 528–530 | `∀ p, Adm p → ∀ q ∈ M p, ∀ Y, Y.Finite → (∀ o ∈ Y, Adm o) → p ∉ Y → q ∉ Y → volume (unionRule W (insert q Y)) ≤ volume (unionRule W (insert p Y))` — moving one admissible cell p to a target q never raises drawn volume, any finite other cells |
| `ContainsTargets W Adm M` | WeekFacts 534–535 | `∀ p, Adm p → M p ⊆ cone ∪ W p` |
| `NeighbourSeparates` | WeekFacts 543–546 | separation hypothesis (body in file) |
| `downTargets p` | WeekFacts 602–603 | `{x \| x ∉ cone ∧ ∃ h, 0 ≤ h ∧ h ≤ p.2 ∧ x = (p.1, h)}` |
| `dsq`, `push ε p`, `pullTargets`, `Eform`, `sweepForm` | `L/NeverRaisesInstances.lean:102, 209, 847, 977, 1047` | `push ε p = ((1+ε)•p.1, p.2)`; `Eform R = √(R²−1) − arccos(1/R)`; `sweepForm r t = t·E(r/t)·(3−3t+t²)/3` |
| `droppedAt`, `keptCells` | `L/Heredity.lean:181, 186` | encodings of the package's covered-cell selection |
| `cellDom`, `cellDomS`, `PushStable`, `PushSeparates` | `L/CellAdmissibility.lean:60, 64, 115, 148` | `cellDom = {p \| 0 ≤ p.2 ∧ p.2 < 1 ∧ p ∉ cone}`; `cellDomS = {p \| 0 ≤ p.2 ∧ p.2 < 1 ∧ 1 - p.2 ≤ ‖p.1‖}` |
| `tanHalf n`, `TanClosed`, `WedgeBounded`, `wedge p`, `halfWidth p`, `WedgesApart`, `unionGap` | `L/Wedges.lean:57, 79, 84, 139, 197, 261, 420` | `tanHalf n = {y \| ⟪n, y.1⟫ + y.2 ≤ 1}`; `wedge p = {y \| (1 − p.2)‖y.1‖ < ⟪y.1, p.1⟫}`; `halfWidth p = if ‖p.1‖ ≤ 1 − p.2 then 0 else arccos((1−p.2)/‖p.1‖)`; `unionGap W X = (volume (unionRule W X)).toReal − π/3` |
| `wallRefl`, `wallReflPt`, `WallEquivariant`, `WallPolarized` | `L/Attraction.lean:56, 109, 147–148, 152–154` | reflection in a vertical plane through the axis; equivariance and polarization of a region map |

The fin ("blade"), the fourth candidate drawing named by W-040, **has no Lean definition** (`L/ReachInSweep.lean:8`).

### A.6 Draft primitives (`DR/`, not in the build root)

| Name | File:line | Exact Lean |
|---|---|---|
| `StateView` | `DR/StateKernel.lean:52–57` | `config : St → Set Expression; trace : St → Trace` over an abstract state type |
| `gap`, `rawChange`, `reading` | StateKernel 68, 78, 83 | `g (v.config s)`; `gap s − gap t`; `n.toFun (rawChange …)` |
| `TransitionLaw St` | StateKernel 114 | `St → Set St` (a relation, no probability) |
| `MeasurableView` | `DR/StateProbability.lean:61–69` | measurable `config`, `trace` |
| `MarkovProperty κ P` | StateProbability 86–91 | for all n, the joint law of (history up to n, state n+1) under P equals the law of the history bound with κ at the present state |
| `SufficientProcess` | StateProbability 131–136 | `κ : Kernel St St; markov : IsMarkovKernel κ; P : Measure (ℕ → St); P_prob; sufficient : MarkovProperty κ P` |
| `Controller` | `DR/Controller.lean:49–69` | `sense, act, effector : Param → Kernel Plant Plant, config, reference, distance, controlled, factorizes : ∀ s, controlled s = effector (act (sense s)) s` |
| `Regulating` | Controller 100–102 | expected one-step deviation ≤ present deviation |
| `Primitives` | `DR/L2.lean:31–62` | finite units V, local states X v, coupling weights, laminar region family H, references, distances, heights, tolerances |
| `Primitives.Dynamics` | L2 78–81 | `admissible : State A W → Prop; update : State A W → State A W; preserves` (deterministic update with invariant) |
| `coneDeparture d h` | L2 85 | `d / (1 - h)` (total division) |
| `NestedSystem` | `DR/Nested.lean:22–39` | laminar child regions, `update : S → S`, perturbations, child/parent departures and tolerances, `aggregate`, `modulus` |

---

## B. The State Law as mathematics (`L/StateLaw.lean`)

### B.1 Definitions (verbatim)

- `OpThroughout` (98): `∃ a, D.axiomA = some a ∧ ∀ s, D.W.Mem s → D.L1 a s = true`
- `OffSomewhere` (101): `∃ a, D.axiomA = some a ∧ ∃ s, D.W.Mem s ∧ D.L1 a s = false`
- `L2Pos` (104): `∃ x : L2Val, D.L2 = some x ∧ 0 < (x : ℝ)`
- `L2Zero` (107): `∃ x : L2Val, D.L2 = some x ∧ (x : ℝ) = 0`
- `rawChange` (110–113): `some (g₀ - g₁)` if both `gapStart = some g₀`, `gapStop = some g₁`, else `none`. Earlier minus later: a shrinking gap is positive.
- `L3 n` (116): `D.rawChange.map n.toFun`
- `L3Readable` (119): `D.rawChange ≠ none`
- `ReadingDefined` (122): `D.axiomA ≠ none ∧ D.OpThroughout ∧ D.L2Pos ∧ D.L3Readable`
- `Incompatible` (126): `(D.OpThroughout ∧ D.L2Zero) ∨ (D.OffSomewhere ∧ D.L2Pos)`
- `WellFormed` (129): `¬ D.Incompatible`
- `IsAbsent` (132): `D.axiomA = none`
- `IsInoperative` (134): `D.axiomA ≠ none ∧ D.OffSomewhere ∧ ¬ D.L2Pos`
- `IsUnsigned` (136): `D.axiomA ≠ none ∧ D.OpThroughout ∧ (D.L2 = none ∨ ¬ D.L3Readable)`
- `outcome n` (140–148):
  ```
  match D.axiomA with
  | none => .absent
  | some _ => if D.OpThroughout then
                match D.L2, D.L3 n with
                | some x, some y => .reading x y ((x : ℝ) * y)
                | _, _ => .unsigned
              else .inoperative
  ```
- `verdict n (_ : D.WellFormed)` (151): `D.outcome n`. The type rule: only well-formed windows get a verdict.

So: **L1** is a Boolean function of (axiom, moment), constant on the window by the `cut` field. **L2** is an optional element of [0,1], received, never computed. **L3** is the normalized difference of two received real numbers. **V = L2·L3**. Note `outcome` itself is total and returns `reading 0 y 0` on the incompatible pairing (L1 = 1, known L2 = 0); only `verdict` excludes it (CLAIM-MAP state-law-domain says the same).

### B.2 Theorems (all in `L/StateLaw.lean`)

| Name (line) | Statement |
|---|---|
| `Normalization.eq_zero_iff` (38) | `n.toFun x = 0 ↔ x = 0` |
| `Normalization.pos_iff` (47), `neg_iff` (50) | `0 < n x ↔ 0 < x`; `n x < 0 ↔ x < 0` |
| `mem_stop` (155) | `D.W.Mem D.W.stop` |
| `opThroughout_iff_not_off` (157) | with `axiomA = some a`: `OpThroughout ↔ ¬ OffSomewhere` |
| `off_iff_all_off` (169) | with the cut: L1 off somewhere ⇔ off throughout |
| `l3Readable_iff` (177), `L3_eq_some_iff` (181), `L3_isSome_iff` (185) | readability ⇔ both gaps shown; L3 = some y ⇔ ∃ r, rawChange = some r ∧ n r = y; L3 defined ⇔ readable (normalization-free) |
| `outcome_absent_iff` (190) | `outcome = .absent ↔ IsAbsent` |
| `outcome_inoperative_iff` (199) | WellFormed → (`outcome = .inoperative ↔ IsInoperative`) |
| `outcome_unsigned_iff` (216) | WellFormed → (`outcome = .unsigned ↔ IsUnsigned`) |
| `outcome_reading_iff` (233) | WellFormed → (`(∃ x y v, outcome = .reading x y v) ↔ ReadingDefined`) |
| **T1 `exactly_one`** (255) | WellFormed → exactly one of ReadingDefined, IsAbsent, IsInoperative, IsUnsigned (disjunction and six pairwise exclusions) |
| **T2 `number_isSome_iff`** (297) | WellFormed → (`(outcome n).number ≠ none ↔ ReadingDefined`) |
| **T3/T4 `reading_props`** (305) | `outcome = .reading x y v →` [`v = x*y ∧ −1 ≤ v ≤ 1 ∧ 0 < x ∧ (v = 0 ↔ y = 0) ∧ (0 < v ↔ 0 < y) ∧ (v < 0 ↔ y < 0)`] `∨ (OpThroughout ∧ L2Zero)` |
| `reading_props_wf` (334) | same without the second disjunct, under WellFormed |
| **T5 `L3_eq_zero_iff`** (342) | `L3 n = some 0 ↔ rawChange = some 0` |
| **T6 `L3_pos_iff`** (350) | with both gaps shown: `L3 n = some (n (g₀ − g₁)) ∧ (0 < n (g₀ − g₁) ↔ g₁ < g₀)` |
| **T7 `wellFormed_iff_agree`** (360) | A fixed, L2 = some x: `WellFormed ↔ (OpThroughout ↔ 0 < x)` |
| **T11 `L3_of_accurate`** (380) | if `gapStart = some (trueGap start)`, `gapStop = some (trueGap stop)` for an arbitrary `trueGap : M → ℝ`, then `L3 n = some (n (trueGap start − trueGap stop))` |

Elsewhere: **T16 `window_cover`** (`L/Coverage.lean:17`): for `L : M → Bool`, `u < s`, and `{r | u < r ∧ r ≤ s ∧ L r ≠ L s}` finite, there is a window ending at s on which L is constant. **T14 models** (`L/Model.lean`): `model_reading` (58), `model_absent` (71), `model_inoperative` (75), `model_unsigned` (89), `model_incompatible` (98), over ℕ with window (0,1], `stdNorm x = x/(1+|x|)` (22). **T15** `apex_right_angle` (104): `2·arctan(1/1) = π/2`; `slant_sqrt_two` (107).

RULES.md T8 ("A is constant on every window") is true by construction (one `axiomA` per `WindowData`), not a theorem. RULES A3 ("a window lies inside one invocation") is **not encoded**: `WindowData` has no `Invocation` field.

### B.3 What the State Law is

A total function from finite records (an optional label, a Boolean function, an optional number in [0,1], two optional reals) to a four-valued outcome, restricted by a consistency predicate. It is pure bookkeeping on received data. It contains no geometry: `L/StateLaw.lean` imports only Mathlib, and the gap entries are arbitrary reals. The only build-root theorems that connect `WindowData` to the geometry are `Interior.L3_of_gaps` (1342) and `Interior.two_routes_window` (1350), both of which take the equations `W.gapStart = some (gapOf Dr (placesOf P S₀))`, `W.gapStop = some (gapOf Dr (placesOf P S₁))` as hypotheses; `two_routes_window` also needs `P.OlderEncodingFixedRay` and so does not apply to cells. **No build-root theorem mentions L2 together with any geometric quantity.**

---

## C. The geometry as mathematics

### C.0 Theorem counts per module (`grep -c '^ *(theorem|lemma) '`)

Aperture 4, Arrangement 26, Attraction 58, Boundary 13, CellAdmissibility 66, CellRules 129, Cells 68, CircleSegment 27, Consequences 10, Core 2, Coverage 1, DiminishingReturns 31, FiniteSandwich 3, Geometry 15, Heredity 34, Interior 181, Lipschitz 30, Model 7, NeverRaisesInstances 103, ReachInSweep 8, RelDeparture 5, RelDepartureRecovery 4, Residual 4, StateLaw 21, Wedges 52, WeekFacts 50. Total 952.

### C.1 Cone, departure, volumes (Geometry, Residual, Consequences)

- `Spaces.space_injective` (Core 38): A1, different A ⇒ different space.
- `Place.departure_nonneg` (Geometry 65): Outside ⇒ d ≥ 0. `Place.not_apex` (70): Outside, h = 1 ⇒ r > 0.
- `same_content_place_eq_iff` (109): under `OlderEncodingFixedRay`, same content ⇒ (same place ⇔ same departure).
- `CompatFn.more_compatible` (140, T12): less departure ⇒ larger `c.f`. `CompatFn.example` (145): `1/(1+d)`.
- `applicable_of_height` (163), `input_at_every_height` (169, T13).
- `cone_isClosed` (187), `cylinder_isClosed` (192), `cone_subset_cylinder` (197), `apex_mem_cone` (200), `cone_top` (203): the apex is the cone's only point at h = 1.
- `volume_slices` (213): volume of a height-sliced solid of revolution = ∫₀¹ r(z)²π dz.
- **T10a `volume_cone`** (248): `volume cone = ofReal (π/3)`. T10b `volume_cylinder` (261): π. T10c `volume_room` (268): `volume (cylinder \ cone) = 2π/3`.
- **T9 `StateSpace.residualVolume_eq`** (Residual 45): residual volume = volume of residual space, and ≥ 0. `residualVolume_le_room` (58), `cylinderNorm_props` (75, T10d), `change_within_room` (89).
- E7a `symmDiff_cone_eq_residual` (Consequences 47), `residualVolume_eq_symmDiff` (52): gap = vol(S Δ cone); **`gap_change_le`** (58): `|g(S₁) − g(S₂)| ≤ vol(S₁ Δ S₂)`.
- E7c `room_slice` (91), `room_slice_eq_hemisphere_slice` (99), `room_slice_volume` (106): each slice of cylinder∖cone has the area of the unit hemisphere's slice.

### C.2 Pairing, self-duality, opposition (Interior §0–2, Consequences E7d, Aperture)

- `mem_cone_iff_roundCone` (Interior 80): `p ∈ cone ↔ fromA p ∈ roundCone 1 ∧ 0 ≤ p.2 ≤ 1`.
- **`dual_roundCone`** (86): `dual (roundCone k) = roundCone (1/k)` for k > 0. **`dual_roundCone_one`** (121): the 45° cone is self-dual. **`selfDual_iff`** (125): self-dual ⇔ k = 1. Restated in `Consequences.lean` 129–144 and as `aperture_selfDual_iff` (`L/Aperture.lean:33`).
- `dual_trunc` (195): `dual (trunc k) = roundCone (1/k)` (cutting at the base does not change the dual).
- `restingInterior_iff` (224): `{q | q ∈ dual (trunc k) ∧ q.2 ≤ 1} = trunc k ↔ k = 1` — "45° remark, form 1 (conditional on the ADDED pairing; S49's open remark stays open)".
- `mirror_iff` (263): `(∀ p, p ∉ roundCone k ↔ Excludes (roundCone k) p) ↔ k = 1` — form 2.
- `opp_symm` (185), `pair_comm` (173), `excludes_iff_not_mem_dual` (254).
- `dualIn_subset_cone` (279), `dualIn_cone : dualIn cone = cone` (298), `dualIn_anti` (308), `symmDiff_dualIn` (311).
- Aperture: `apertureA_eq_aOf` (62), `selfDual_cone_rescaled` (76: an **image equality** `(x,u) ↦ (λx,u)` maps `roundCone 1` onto `roundCone λ`; despite its name it asserts no self-duality), `interior_share_aperture` (93: formula identity).

### C.3 The accounted interior: definitions and zero-set equivalences

- `exprInterior_eq_dualIn` (332): `exprInterior P = dualIn (cone ∪ P)`. `exprInterior_anti` (346). `dualIn_convexHull` (366): `dualIn (convexHull X) = dualIn X`. `dualIn_of_between` (374), `dualIn_le_exprInterior` (380): any drawn region between `cone ∪ P` and its hull has dual interior `exprInterior P`; every drawing gives at most it.
- `cone_accepts` (385): two cone points never oppose (self-duality directly). `exprInterior_eq_cone_of_subset` (397): points in the cone leave the whole cone accounted. `exprInterior_union_cone` (401), `exprInterior_eq_iInter` (410): `I(X) = cone ∩ ⋂ p ∈ X, I({p})`.
- `iotaE_mem` (436): ι ∈ [0,1]. `irv_nonneg` (444), `irv_le_of_subset` (447), `dualIn_isClosed` (457), `iota_mem` (474), `irv_eq_IRV` (483).
- **W6 `irvVol_zero_iff`** (677): for X in the slab, `volume (cone \ exprInterior X) = 0 ↔ X ⊆ cone`. `toPoint_mem_cone_iff` (691): `toPoint p ∈ cone ↔ departure = 0` (for Outside p). **`interior_residual_zero_iff`** (726), **`irv_eq_zero_iff`** (730), **`irv_pos_iff`** (741): IRV = 0 ⇔ every expression has departure 0; IRV > 0 ⇔ some departs. No drawing rule.
- Cells forms: `Cells.irv_eq_zero_iff` (Cells 156), `Cells.irv_pos_iff` (167), `Cells.iotaE_mem` (151).

### C.4 Bookkeeping definitions (ADDED; Interior 553–592)

`Ceased P S₀ S₁ c := ExpressedIn P S₀ c ∧ ¬ ExpressedIn P S₁ c`; `Appeared` the mirror; `Persists` both; `Inward P S₀ S₁ c := ∃ e ∈ S₀, P.expresses e = c ∧ ∀ e' ∈ S₁, P.expresses e' = c → departure e' < departure e`; `Outward := Inward P S₁ S₀ c`; `ShrinkEvent := (∃ c, Ceased) ∨ (∃ c, Persists ∧ Inward)`; `GrowthEvent := (∃ c, Appeared) ∨ (∃ c, Persists ∧ Outward)`; `OuterLE P S S' := ∀ e ∈ S, ∃ e' ∈ S', same content ∧ departure e ≤ departure e'`; `Outermost P S := {e ∈ S | ∀ e' ∈ S, same content → departure e' ≤ departure e}`. `growth_iff_shrink_swap` (578), `outerLE_of_no_shrink` (594).

### C.5 One expression: half bound, cone structure, circle-segment formula, Lipschitz, boundary

- `exprInterior_towardA_iff` (Interior 772): the carved region is a cone with tip A. `exprInterior_ray` (790): one point's carving depends only on its direction from A (`fromA p' = c • fromA p`, c > 0 ⇒ same interior).
- `carved_eq_iUnion` (811), `irv_single_le` (828), `irv_le_sum` (832, finite subadditivity).
- **`carved_single_le_half`** (857): for p in the slab, `2·vol(cone \ I({p})) ≤ vol(cone)`. Share form `iotaE_single_le_half` (`L/DiminishingReturns.lean:181`).
- **Circle-segment formula `interior_share_single`** (`L/CircleSegment.lean:632`): `p.Outside → p.height < 1 → 0 < p.departure → iotaE {toPoint p} = (arccos a − a√(1−a²))/π` with `a = segA h d = (1−h)/((1−h)+d)`. Supporting: `integral_sqrt_cap` (182), `volume_cap_e0` (241), `volume_coneOver` (361: cone over compact S has volume `vol(S)/3`), `carvedClosed_eq_coneOver` (491).
- **Relative departure `interior_share_relDep`** (`L/RelDeparture.lean:75`): `Outside, h < 1, d ≥ 0 ⇒ iotaE {toPoint p} = F (d / (1 − h))`. `iotaE_eq_zero_of_departure_zero` (58).
- **Lipschitz** (`L/Lipschitz.lean`): `F_eq_G'` (138: F = G on [0,∞)), `deriv_G` (220: `G′ρ = 2a²√(1−a²)/π`), **`interior_share_lipschitz`** (366: `|F ρ₂ − F ρ₁| ≤ (4/(3√3π))·|ρ₂ − ρ₁|` for ρᵢ ≥ 0), `interior_share_zero` (371: F 0 = 0), **`interior_share_lipschitz_optimal`** (412: any valid constant c ≥ L; attained at ρ* = √(3/2) − 1, `deriv_G_ρstar` 392).
- Recovery (`L/RelDepartureRecovery.lean`): `strictMonoOn_F` (18), `injOn_F` (38), `relDeparture_eq_of_interior_share_eq` (43): equal singleton shares ⇒ equal relative departures; `departure_eq_of_height_eq_of_interior_share_eq` (56).
- Boundary (`L/Boundary.lean`): `carved_top_eq` (64), `iotaE_top_half` (79: point at h = 1 off-axis has share exactly ½), `interior_share_top` (134), **`F_tendsto_half`** (182: F → ½ as ρ → ∞), `relDep_formula_degenerate_at_top` (194: `F (d/(1−1)) = F 0 = 0` by Lean's `x/0 = 0`), `interior_share_boundary` (204: the three facts conjoined, explicitly no continuity through A). Since W-020 a height-1 point is not an occupant, so `interior_share_top` is "mathematics about a non-occupant point" (`theory/PROOFS.md` "Subsequent extensions").
- Cells: `Cells.share_single_le_half` (182), **`Cells.share_single_eq_F`** (187: every cell's singleton share is F of its relative departure, because cells have h < 1).

### C.6 Many expressions: monotonicity, submodularity, diminishing returns, sandwich, arrangement

(`L/DiminishingReturns.lean`, no drawing rule, no finiteness)
- `exprInterior_union` (44): `I(X ∪ Y) = I(X) ∩ I(Y)`. `carved_union` (57). `carved_mono` (62), `carved_inter_subset` (67), `carved_measurableSet` (72), `carved_empty` (77).
- **Monotone**: `volume_carved_mono` (83), `irv_mono` (88), `iotaE_mono` (92). `irv_empty`, `iotaE_empty` (95, 98).
- **Submodular**: `volume_carved_submodular` (105), `irv_submodular` (118), **`iotaE_submodular`** (127): `ι(X∪Y) + ι(X∩Y) ≤ ι(X) + ι(Y)`.
- **Diminishing returns**: `irv_marginal_antitone_set` (136), `iotaE_marginal_antitone_set` (147), **`iotaE_marginal_antitone`** (160): S ⊆ T ⇒ `ι(T∪{e}) − ι(T) ≤ ι(S∪{e}) − ι(S)`. `iotaE_marginal_nonneg` (165), `iotaE_marginal_le_single` (170), `iotaE_marginal_eq_zero_of_mem` (176), `iotaE_marginal_le_half` (191), `iotaE_marginal_le_relDep` (197). Placement forms 207–245; Finset form 251. Cells forms `iotaE_mono_at`, `iotaE_submodular_at`, `iotaE_marginal_le_relDep_at` (Cells 280, 285, 297).
- **Finite sandwich** (`L/FiniteSandwich.lean`): `iotaE_finset_le_sum` (25); `iotaE_finset_sandwich` (42): every singleton share ≤ joint share ≤ `min 1 (∑ singleton shares)`; `iotaE_finset_sandwich_nonempty` (51): `max singleton ≤ joint`.
- **Arrangement** (`L/Arrangement.lean`): `carved_union_pair` (48); same direction: `carved_subset_of_same_dir` (68), **`iotaE_pair_same_dir`** (98: joint = max); antipodal: `carved_disjoint_of_antipodal` (133), **`iotaE_pair_antipodal`** (159: joint = sum); witnesses `arrangement_matters` (268); **`no_joint_share_from_singleton_shares`** (286): no Φ with `ι{P,Q} = Φ(ι{P}, ι{Q})` for all outside places.

### C.7 Dominance and certificates (direction-only orderings)

- `pair_rayDom` (Interior 895), **W8 `exprInterior_rayDom`** (909): `RayDom p p' ⇒ I({p'}) ⊆ I({p})`. `exprInterior_dominated` (918).
- Cells: `tiltDom_of_rayDom` (Cells 61), `pair_tiltDom` (69), **`exprInterior_tiltDom`** (87): `TiltDom p p' ⇒ I({p'}) ⊆ I({p})`. `exprInterior_tiltDominated` (97). `Cells.irv_le_of_tiltDominated` (200).
- **W5** `Cdir` is a `ClosureOperator` (1046); `exprInterior_Cdir` (1075): `I(Cdir X) = I(X)`; `cdir_domResp` (1086).
- **W11 `interior_certificate`** (1103): `X₁ ⊆ Cdir X₀ ⇒ I(X₀) ⊆ I(X₁)`; **`irv_certificate`** (1110): `X₁ ⊆ Cdir X₀ ⇒ irv X₁ ≤ irv X₀`. Cells form `Cells.irv_certificate` (Cells 194) — RULES T25 says this "is the ordering that survives" for cells.
- CellRules: `Cdir_ray` (837), `dirOnly_const_on_rays` (857), `cdirMonotone_const_on_rays` (862), **`cdirMonotone_not_strictly_radial`** (872): no gap monotone in the order of direction cones can register motion along a ray from A; `irv_Cdir` (880), `irv_cdirMonotone` (884): irv is itself direction-only.

### C.8 Outermost reduction and two-routes laws for the older fixed-ray encoding

All take `hR : P.OlderEncodingFixedRay` (TC-030) and are "inapplicable to cells" (RULES T23, T24, T27, T28):
- `no_migration` (Interior 533), `dominated_of_outerLE` (605), `exprInterior_outerLE` (926), `exprInterior_eq_of_outerLE` (933), `exists_outermost` (945, no hR), `outermost_place_unique` (955), **W9 `exprInterior_outermost`** (964), `exprInterior_outermost_iInter` (975).
- `irv_le_of_outerLE` (1117); **W10 `interior_two_routes`** (1130): `irv S₁ < irv S₀ ⇒ ShrinkEvent`; `interior_growth_routes` (1137).
- **W12** `erased_place_route` (1298), `two_routes` (1322), `growth_routes` (1333), `two_routes_window` (1350) — all under `DomResp Dr` and finite drawn volume.
- **W13 `residuals_oppose_needs_mixed`** (1367); HY-W(a) `growth_only_no_fall` (1381), `shrink_only_no_rise` (1391).

### C.9 Drawing rules (closure operators and union rules) and their properties

General closure facts (Interior §9): `drawn_mono` (1000), `drawn_subset_of_encloses` (1004), `gap_le_of_encloses` (1011), **erasure law `shrink_needs_erasure`** (1018): if the gap fell, some start place lies outside the end drawing. `encloses_of_dominated` (1030).

| Rule | Definition | Proved properties |
|---|---|---|
| Hull `convexHull ℝ` | closure operator from Mathlib | `hull_domResp` (Interior 1251); `hull_P3` (1450): `vol(drawn hull X \ cone) = 0 ↔ X ⊆ cone`; `hull_volume_ne_top` (1539, finite X); `hull_isCompact` (1723); `hullSpace` (1749) admissible. **No longer a candidate** (W-028); witness only. |
| Shadow / tent `shadowCl`, `shadowOf` | 1164–1167, 1403 | `shadow_domResp` (1255); `shadow_P3` (1466); `shadow_sub_hull` (1549); `shadow_isCompact` (1733); `shadowSpace` (1759); `shadowOf_hereditary` (CellRules 222), `shadowOf_coneHereditary` (230), `drawn_shadow_eq_unionRule` (234); star-shaped about A `starConvex_shadowOf` (WeekFacts 138); `shadowOf_tanClosed` (Wedges 87), `shadowOf_wedgeBounded` (127); `shadowOf_wallEquivariant` (Attraction 185), `shadowOf_wallPolarized` (197); `shadowOf_neighbourSeparates` (NRI 343); `shadow_gap_basePt` (CellRules 1407): one base-plane cell at distance R > 1 has gap `(√(R²−1) − arccos(1/R))/3`. Working default (W-031), not selected. |
| Reach `reachCl` | 1204–1218 | `reach_refl`, `reach_trans`; `reach_uncovers` (1263); **`reach_not_domResp`** (1283). Not a candidate (W-040); `drawn_reach_subset_sweep` (ReachInSweep 95) and strictness `sweep_not_subset_drawn_reach` (134). |
| `Cdir` | 1046 | closure operator, `cdir_domResp`; direction-only, so excluded by W-021 (`cdirMonotone_not_strictly_radial`). |
| Union rules generally `unionRule W` | CellRules 69 | **`unionRule_isClosure_iff`** (124): a union rule is a closure operator ⇔ `ConeHereditary W`; `coneHereditary_of_hereditary` (158); `exists_closure_not_hereditary` (171), `exists_hereditary_not_closure` (187); `unionRule_union` (Wedges 348); `starConvex_unionRule` (WeekFacts 151); `unionRule_insert_subset` (WeekFacts 239); `unionRule_insert_of_covered` (Heredity 99); `unionRule_keptCells` (Heredity 261). |
| Sector `Sec`, `sectorCl` | CellRules 340, 431 | `Sec_hereditary` (345), `Sec_subset_cone` (348), `convex_Sec` (391), `isClosed_Sec` (396), `secW_coneHereditary` (427), `sector_volume_ne_top` (448), `sectorSpace` (469); `Sec_isGreatest` (WeekFacts 291: largest region in slab ∩ fan ∩ own distance); `shadowOf_subset_Sec_iff` (WeekFacts 340: tent ⊆ sector ⇔ distA ≥ √2); `not_convex_cone_union_Sec` (347); `Sec_tanClosed` (Wedges 93); `Sec_wallEquivariant`, `Sec_wallPolarized` (Attraction 273, 302); **radial factor `sector_gap_towardA`** (CellRules 1539: within distance 1 of A, `gap(towardA t p) = t³·gap(p)`); `sector_gap_pos` (1586); **`sector_gap_towardA_lt`** (1635: strictly lower toward A — registers radial motion, W-021). |
| Sweep `sweep` | WeekFacts 70 | `sweep_eq` (78), `convex_sweep` (108), `starConvex_sweep` (146), `sweep_hereditary` (212), `sweep_cone` (227), **`sweep_straightDown`** (270): lowering a cell straight down never enlarges the drawn region; `volume_sweep_straightDown` (279); `sweep_tanClosed` (Wedges 114); `sweep_wallEquivariant/Polarized` (Attraction 308, 319); `reach_mem_sweep`, `reach_eq_sweep_last` (ReachInSweep 44, 57). |
| Fin / blade | none | **Not in Lean.** |

**Admissibility.** `hullSpace`, `shadowSpace`, `sectorSpace`, `Cells.shadowSpaceAt`, `Cells.sectorSpaceAt` (CellRules 580, 589) are `StateSpace`s (A5, A7, A8 and measurability) on finite configurations in the slab; `sectorSpace_contains`, `shadowSpace_contains`, `*_contains` give A6 by construction.

**Heredity / covered cells** (`L/Heredity.lean`): `not_mem_Sec_self_of_not_mem_slab` (78), `above_apex_not_self` (86); `shadowOf_insert_covered`, `Sec_insert_covered`, `sweep_insert_covered` (108–123) and volume forms; replacement forms (143–167); `shadowOf_keptCells`, `Sec_keptCells`, `sweep_keptCells` (277–288); along a ray from A `shadowOf_towardA_subset`, `Sec_towardA_subset`, `sweep_towardA_subset` (313–325) and one-cell volume forms (329–342). Header: strict increase of the tent's and sweep's one-cell gap along a ray "is **not attempted**".

### C.10 "Never raises" equivalences (WeekFacts §7, NeverRaisesInstances, CellAdmissibility)

- Abstract: **`containsTargets_of_neverRaises`** (WeekFacts 551, under `NeighbourSeparates`), **`neverRaises_of_containsTargets`** (586, cone-hereditary union rule), **`neverRaises_iff_containsTargets`** (594), `straightDown_iff_vertical` (609), `sweep_neverRaises_down` (626).
- Discharged for the three drawings, any move with targets in the slab: `shadowOf_neighbourSeparates` (NRI 343), `shadowOf_neverRaises_iff` (366), `Sec_neighbourSeparates` (414), `Sec_neverRaises_iff` (514), `sweep_neighbourSeparates` (583), `sweep_neverRaises_iff` (608).
- Straight down: tent and sector **fail** — `shadowOf_down_raises` (756), `Sec_down_raises` (784): cell (2,0,½) lowered to (2,0,0) beside (2.1,0,½) raises drawn volume; `shadowOf_not_neverRaises_down` (804), `Sec_not_neverRaises_down` (811), set forms 818, 834; sweep holds (`sweep_containsTargets_down` 642).
- Straight pull toward the cone: tent and sweep hold (`shadowOf_neverRaises_pull` 868, `sweep_neverRaises_pull` 873); sector fails (`Sec_pull_raises` 930, `Sec_not_neverRaises_pull` 950).
- Formula calculus only, not connected to volumes: `hasDerivAt_mul_Eform` (1017), `tentForm_deriv` (1024), `sweepForm_deriv` (1052).
- Restated over cell domains (`L/CellAdmissibility.lean`): `neverRaises_mono` (133), `containsTargets_mono` (138), `*_pushSeparates` (173–203), `*_neverRaises_iff_of` (316–327), `*_neverRaises_iff_cell` (336–346), `*_cellS` (351–361), straight-down/pull forms (402–486), refutations for cells (518–567).

### C.11 Wedges and additivity (`L/Wedges.lean`)

`cone_subset_tanHalf` (59); `mem_wedge_of_tan` (147); **`diff_cone_subset_wedge`** (177): for a `WedgeBounded` region map, `W p \ cone ⊆ wedge p`; instances 182–191; `mem_wedge_iff_angle` (211); `angle_lt_halfWidth` (251); `wedge_inter_wedge_eq_empty` (268); **`inter_subset_cone`** (280); `measure_union_add_of_separated` (307); **`volume_unionRule_union`** (369): for slab sets whose cross pairs are `WedgesApart`, `vol(U(X∪Y)) + vol(cone) = vol(U X) + vol(U Y)`; **`unionGap_union`** (442): gaps add; `unionGap_insert_lone` (457); `unionGap_biUnion` (480), `unionGap_finset` (508); instances for tent, sector, sweep 532–580. `gapOf_shadowCl_eq` (423), `gapOf_sectorCl_eq` (426).

### C.12 Attraction (`L/Attraction.lean`) — see §D.2 for its motion content

`norm_wallRefl_sub_le` (135), `volume_preimage_wallReflPt` (125), `mem_wallReflPt_iff` (156), `oneCell_polarized` (171), `exists_wall` (333), **`volume_oneCell_eq`** (363), **`volume_pair_eq_of_apart`** (395), **`volume_pair_le_wallRefl`** (472), **`volume_pair_mono_angle`** (521), `volume_pair_mono_angle_left` (533), instances 541–553, `unionGap_pair_mono_angle` (558), gap instances 573–587, `volume_pair_le_of_apart` (594) and instances.

### C.13 Total gap, H1 forms, counterexamples, models (Interior §14–18)

- `center_mem_interior` (1406), **`vol_shadowOf_diff_pos`** (1419).
- **W14** `zero_sets_agree_hull_vol` (1486), `zero_sets_agree_shadow_vol` (1494); `gap_eq_zero_iff_of_P3` (1566), `gap_pos_iff_of_P3` (1581); `gap_eq_zero_iff_hull/shadow` (1592, 1597), `gap_pos_iff_hull/shadow` (1602, 1607); **`zero_sets_agree_hull`** (1613), `zero_sets_agree_shadow` (1619): finite S ⇒ gap = 0 ⇔ irv = 0 ⇔ every departure 0. Cells: `Cells.gap_eq_zero_iff_hull` (206), `_shadow` (220), `zero_sets_agree_*` (233, 238), `gap_pos_iff_irv_pos_hull` (249).
- **W15** `totalGap_eq` (1627): `vol(S Δ dualIn S) = gap + IRV`; `dualIn_drawn_hull` (1644), `dualIn_drawn_shadow` (1658); `totalGap_hull/shadow` (1682, 1687), `_finite` (1774, 1781). Cells 260, 266.
- **W16** `H1_iff_interior_hull` (1791), `H1_iff_interior_shadow` (1799): for finite states at every moment, (∀s, gap > 0) ⇔ (∀s, irv > 0) ⇔ (∀s, some departure > 0). Cells `H1_iff_interior_hull` (273).
- **W17** `carved_pos` (1809), `irv_zero_iff` (1815: drawn IRV = 0 ⇔ carrier = cone), `irv_pos_of_gap_pos` (1833), `H1_interior_of_H1` (1844), `q1_surface` (1852), `cyl_gap` (1873), **`H1_not_imp_exprReading`** (1888), `dualIn_cylinder_axis` (1897), `cyl_irv_full` (1919), **`cyl_iota_one`** (1932): under the cylinder drawing the drawn share is 1 while no expression departs.
- Models: `model_strict_shrink` (2019), `model_strict_growth` (2030), `model_totalGap_hull` (2042), `model_surface` (2052), `model_H1_hull` (2061); `MA_olderEncodingFixedRay`, `MB_olderEncodingFixedRay` (1978, 1981).

### C.14 Counterexample witnesses for cells (`L/Cells.lean`)

- `volume_slices_shifted` (347), `volume_coneTube` (405: `π(a² + a + 1/3)`), `volume_obliqueCone` (425: `4π/75`).
- Move (3,0,0) → (0.05,0,0.99): `share_cellP` (474: F 2), `share_cellP'` (480: F 4), `share_rises` (486), `hull_gap_cellP'_le` (510: ≤ 26π/625), `hull_gap_cellP_ge` (593: ≥ 4π/75), **`cell_move_share_rises_hull_gap_falls`** (616); `moveModel_*` (644–702); **`cell_departure_bookkeeping_fails`** (709: T24 fails under departure bookkeeping), **`cell_tilt_bookkeeping_fails_hull`** (719: T27 fails), **`cell_residuals_oppose_single`** (731: T28 fails).
- Azimuth turn: `turnModel` (744), `turnModel_irv_rises` (789), **`cell_turn_raises_irv`** (803): IRV rises with no appearance, cessation, height, departure or tilt change; one cell turned.

### C.15 Cell two-routes laws that do survive (`L/CellRules.lean` §2–3)

`sector_encloses` (598), **`sector_gap_le`** (609), **`sector_two_routes_cell`** (618): sector gap falls ⇒ some cell ceased or some persisting cell `ADrewIn`; `sector_growth_routes_cell` (632); `irv_le_of_dir` (641); **`interior_two_routes_cell_dir`** (652): irv falls ⇒ ceased or `TurnedIn`; `interior_growth_routes_cell_dir` (665); **`residuals_oppose_needs_mixed_cell`** (678), `…'` (686); `mixed_move_single` (696); `moveModel_sector_gap_falls` (811), `moveModel_mixed_move` (824). Closed forms: `volume_iceCream` (1270), `hull_basePt_eq` (1345), **`hull_gap_basePt`** (1395), `volume_towardA_image` (1437: volume scales by t³), `hull_gap_towardA_bracket` (1648: `t³g ≤ g_t ≤ g`), `hull_gap_cellP_exact` (1698), `hull_gap_cellQ'_exact` (1723), `hull_gap_cellQ_bracket` (1731). Header (CellRules 42–46): the elevated-cell hull gap `t·E/3` and the sector's direction factor Ω are **not proved**; "T27 under departure bookkeeping: not completed".

### C.16 Two pairings (`L/WeekFacts.lean` §5)

`lpair_eq_pair_reflectA` (417), `exprInteriorL_eq_preimage` (436), `carvedL_eq_image` (445), `irvL_eq_irv` (476), `iotaL_eq_iotaE` (488): the Lorentzian pairing gives the mirror-image carving and the same IRV and ι for every configuration.

---

## D. Change, motion, dynamics, state, time, probability

### D.1 In the build root

1. **`Core.Dynamics`** (`L/Core.lean:107`): `(M → St) → Prop`. A set of histories. Uninstantiated, unused.
2. **Time.** Moments are any `LinearOrder M`. Windows are (t′, t]. There is no metric on time, no derivative in time, no rate. `L3` "is not a time derivative and does not divide by elapsed time" (THEORY §6).
3. **Change between two records.** Every statement about change in the build root compares two configurations (sets of points at s₀ and s₁), never a trajectory. The comparisons are: the bookkeeping predicates (Interior 553–592; Cells 309–335; CellRules 553–560); the certificates (`irv_certificate`, `sector_gap_le`); the "routes" theorems (necessary conditions on the pair of records for a rise or fall); `gap_change_le` (Consequences 58: change in gap ≤ volume of the symmetric difference of the two state spaces); `NeverRaises` (a one-cell move, all else fixed). These are **comparative statics**: what a rise or fall of the gap or of IRV between two snapshots requires. None says what the next configuration is.
4. **Attraction** (`L/Attraction.lean`). What is proved: for any `WallEquivariant` and `WallPolarized` region map (tent, sector, sweep proved to be), **`volume_pair_mono_angle`** (521): `‖q.1‖ = ‖q'.1‖ → q.2 = q'.2 → angle p.1 q.1 ≤ angle p.1 q'.1 → volume (unionRule W {p, q}) ≤ volume (unionRule W {p, q'})`. That is a monotonicity of the drawn volume in the azimuthal angle between two cells. **The motion rule it is meant to serve is not encoded.** Header lines 6–12 and 40–44: "under the declared synthetic law of W-030 (each cell moves to shrink the drawn region fastest), the sideways pull between two cells is toward each other or nothing… the law of motion (W-030) is a declared synthetic law for test worlds and is not encoded here: the statements are about the drawn volume, whose negative gradient W-030's law follows. The gradient itself, differentiability of the pair volume, three or more cells, and the computed findings of #30 (S1-S6…) are not in Lean." CLAIM-MAP §attraction gives W-030's law as "velocity minus a non-negative speed times the gradient of the gap" ("−speed·∇gap with speed ≥ 0 (speed 1, or departure; activation off)") and says W-030 (2026-10-24, "okay agreed") adopts it "only as a declared synthetic law for test worlds"; "that calculus step is prose".
5. **Radial motion facts**, all set- or volume-level, none a law: `sector_gap_towardA` (CellRules 1539), `sector_gap_towardA_lt` (1635), `hull_gap_towardA_bracket` (1648), `Heredity.*_towardA_subset` (313–342), `exprInterior_towardA_iff` (Interior 772), `cdirMonotone_not_strictly_radial` (CellRules 872).
6. **WeekFacts** header line 18–19: "The dynamics of packet #20 is deliberately not formalized here."
7. **Agents** (`Core.Agents`): target map and an un-tested `GoalDirected` predicate; doc "Nothing here says how cells move (W-050)".
8. **Probability**: none in the build root.

### D.2 Is there any formal relation between L2 and L3, or any law of how the gap or cells evolve?

**In the build root: no.** Precisely:
- L2 and L3 meet only in `outcome` (V = L2·L3) and in the consistency predicate `Incompatible`, which relates L2 to **L1**, not to L3. `reading_props` relates V to L3's sign given L2 > 0. There is no theorem in which L2 constrains, predicts or bounds L3, the gap, the cells or any geometric quantity; no build-root file outside StateLaw/Model mentions `L2Val` (grep).
- There is no law of motion for cells (`Cells` has positions per moment and nothing else), no law for the gap over time, no law for `present`, no law for the agents' targets.
- H1 (never-zero) is a hypothesis predicate; the H1 theorems (`H1_iff_interior_*`) are equivalences of readings, not dynamics.

**In the drafts (`DR/`, not built by the root, each elaborates alone, none imports another):**
- `StateKernel.lean`: `TransitionLaw St := St → Set St` (114); `trace_changes_reachable_configuration` (139): a toy two-bit state in which equal configuration with different trace reaches different successor configurations; `reading_eq_of_endpoints` (105); `same_gaps_different_verdict` (197). No law selected.
- `StateProbability.lean`: `MarkovProperty` (86), `SufficientProcess` (131), `process_law_kernel_mismatch` (98), `markovProperty_dirac_of_deterministic` (227), `markovProperty_projected` (254, lumpable projection preserves Markov), `loss_observed_histories` (391), **`no_configuration_kernel_is_markov`** (594): for the 4-cycle with uniform initial law projected two-to-one, no configuration kernel is Markov for the observed law. `state_law_L3_eq` (162) is the only bridge to the State Law. Discrete time, one homogeneous kernel, finite examples.
- `Controller.lean`: `Controller` (49), `action_depends_only_on_observation` (78), `same_law_of_state_independent_effector` (84), `needs_richer_observation` (93), `Regulating` (100), `toy_regulating` (138). `distance` is not the gap.
- `L2.lean`: despite the name, "not the ruled, supplied system-level scalar L2 and does not compute that scalar" (header 7–8). `Primitives.Dynamics` (78) is a deterministic update with invariant; `iterates_exist` (126). No link to `Place`, cone or `WindowData.L3`.
- `Nested.lean`: `nested_competence_preserved` (65), `wsum_small_gain` (113), counterexamples 81, 132. Imports Mathlib only.

**Historically (origin/, not in the build root):**
- `FD/17-dynamics-certificate/DynamicsCertificate.lean` (namespace `ObeliskDynamics`; imports only Mathlib; no Obelisk objects): `autonomous_equilibrium_rigidity` (18): `LipschitzWith K f → (∀ t, HasDerivAt q (f (q t)) t) → f (q t₀) = 0 → ∀ t, q t = q t₀`; `autonomous_no_critical_point` (56); **`autonomous_no_reversal`** (69): a nonstationary solution of a globally Lipschitz autonomous scalar ODE cannot have velocities of opposite sign at two times; **`positive_gap_barrier`** (85): if `−k x · q x ≤ dq x` on [a,t], q′ = dq, K′ = k, and q a > 0, then `q a · exp(K a − K t) ≤ q t ∧ 0 < q t`. Scalar ODE facts about an abstract q; no cone, no L2.
- `FD/18-work-certificate/Certificate.lean`: assumes the **net gap law q′ = D − P·q** (D gross opening rate, P productive power, density ρ = 1/q, header 7–11); `gross_work_accounting` (33): `∫P = log(q a/q b) + ∫ D/q`; `inverse_gap_last_mile_diverges` (135).
- `FD/12-real-analysis-certificate`: candidate `gap q0 k t = q0·exp(−kt)` (15), `gap_pos`, `gap_tendsto_zero`.
- `FD/07-formal/src/ObeliskCore.lean`, `FD/10-formal-repair/ObeliskRepair.lean`: `BeliefSurfaceMechanism` (an update that, when active, removes residual); ObeliskRepair proves the original interface is **vacuous** (`original_active_impossible` 44, `original_dichotomy_collapses` 60) and replaces it with `SignedResidualMechanism` (97: inward/outward/inactive effects) and a rational witness (`computed_three_effect_trace` 284: 4→2→3→3). `contractGap`, `rational_gap_trajectory_positive`.
- `FD/15`, `FD/21`, `PB/Cone.lean`: residual = homothetic scaffold minus a convex body in ℝ³; `residual_volume_cubic`: `(scale³ − 1)·vol K`; the unit cone specialization. A different geometry from the current one (scaffold dilation about an interior centre, not cells outside the cone).
- **`PB/Dynamics.lean`** (the only historical file with an explicit L2–L3–gap coupling): `stepGap q a d := q * (1 - V a d / 2)` (9), doc "Explicit auxiliary discrete constitutive law. The source does not choose it."; `stepGap_direction` (17): gap shrinks ⇔ V > 0; `all_finite_gaps_positive` (54); `coneGap q := volume.real (residual unitConeCenter (1+q) unitCone3)` (77); `simultaneous_three_layer_cone_witness` (118); `stronger_adoption_faster_decay_in_selected_law` (161); `zero_adoption_stationary_despite_negative_dynamics` (182): at L2 = 0 the selected law is stationary whatever L3, "hence L3 is not identified with normalized realized gap velocity". In `PB/Core.lean`, L2 and L3 are subtypes of [0,1] and [−1,1] and `V a d = a.val * d.val` (12–17). `PB/Joined.lean` adds `transition` with a belief-dependent control (176).
- `RT/Research.lean` E4: **`gap_lower_bound`** (216): if `g′ = f(t, g)`, f L-Lipschitz in g, `f t 0 ≥ 0`, g ≥ 0, then `g t ≥ g t₀·e^{−L(t−t₀)}`; **`H1_of_lipschitz`** (247). Header: "The conditions are ADDED; they are not a selected law (S27)". Consequences.lean says E4 "is C-005 and is not ruled".
- `RT/Deep/L03Dynamics.lean`: `gap_dev_le_sum_agents` (47, union-form drawing: gap moves by at most the agents' summed volume displacements), `late_windows_small` (66), `late_windows_track` (82), `not_returnNeutral` (115: no admissible normalization is return-neutral), `mix_stays_in_halfplane` (153), `H1Full` (174: never zero and below every ε in every tail), `refResidual_le_zero_of_approach` (181), `refResidual_eq_zero_of_H1Full` (199). `RT/Deep/C10Attack.lean` shows `UnionRun` imposes nothing (any pair of sequences is a one-agent run) and `oscRun_not_tendsto` (261): H1Full does not imply convergence.
- `RT/Deep2/P02DynamicsClass.lean`: `irv_submodular` (76), `turnover X Y := 2·irv(X∪Y) − irv X − irv Y` (93) a pseudometric (95–116), `abs_sub_le_turnover` (107), `variation_ge_turnover` (149), `join_route_sharp` (195), `hidden_turnover` (261) for pure-step histories, `irv_le_never_full` (413). Header claim "Every governing dynamics (S27, unselected) moves the state through the dominance order" is a premise, not proved for any dynamics; the theorems are about chains of configurations.
- **`RT/Deep2/P06L2Geometry.lean`** (the historical L2-meets-geometry file): `extinction_reads_positive` (44), `activation_reads_negative` (58), `gapRec` (72: empty configuration shows no gap), `empty_end_unreadable` (81), `positive_needs_survivor` (95), `H1_all_moments_forces_operative` (123, under a bridge hypothesis L1 = 0 ⇒ empty), `ExprFlag` (153), `triangle` (164), **`one_bit`** (196): changing a positive L2 to another positive L2 changes neither WellFormed, ReadingDefined nor the sign of V; **`V_fiber`** (232): any `0 < v ≤ y` is `x·y` for some L2 x. That is: in the State Law, L2 contributes one bit (positive or not) plus a scale on V; it constrains nothing geometric.
- `RT/Deep/L05Stigmergy.lean`, `RT/Deep/F5.lean`: `stepMap Dr Rsp` (L05 131) for a monotone response `Rsp : Set Point →o Set Point`; `stigmergic_fixed_point`, `build_gap_monotone`; F5's "ratchet" and Kleene fixed point. Response maps are hypotheses, not selected.

**Answer.** The only formal relation between L2 and L3 anywhere is (i) V = L2·L3 with the L1/L2 consistency rule (build root, approved), (ii) the historical `PB/Dynamics.stepGap` law `q ↦ q(1 − L2·L3/2)` labelled "the source does not choose it", and (iii) historical `P06L2Geometry.one_bit`/`V_fiber`. The only formal laws for how the gap evolves are historical and conditional (`q′ = D − Pq` in FD/18; `q0 e^{−kt}` in FD/12; Lipschitz ODEs in FD/17 and RT/Research E4; `stepGap` in PB). For cells, no law of motion exists in any Lean file read; W-030's shrink-fastest law is prose and explicitly not encoded.

---

## E. Parameters and holes

**Arbitrary inputs (quantified over, never chosen):**
- `Normalization n` (every L3 theorem). Witness `stdNorm` (Model 22) and the internal one in `exactly_one` (StateLaw 262) "not a selected formula".
- `CompatFn` (Geometry 133).
- Drawing rule: `Dr : ClosureOperator (Set Point)` (Interior), `W : Point → Set Point` (CellRules, WeekFacts, Wedges, Attraction). Candidates proved about: hull (dropped), tent, sector, sweep, reach (dropped), Cdir (excluded). Fin absent.
- L2 value: `WindowData.L2 : Option L2Val`, received (W-055).
- L1: `Ax → M → Bool`, arbitrary.
- The two gaps on a record: `Option ℝ`, arbitrary.
- `trueGap : M → ℝ` in `L3_of_accurate`.
- Dynamics: `Core.Dynamics` uninstantiated; drafts' `TransitionLaw`, `Kernel`, `Primitives.Dynamics`, `NestedSystem.update`.
- Agents' `Pattern`, `target`, `nestedIn`, `GoalDirected`.
- Cells' `Label`, `M`, `place`, `present`.

**Named hypotheses never asserted:** `H1_SurfaceAsymptoticLimit` (Core 122); `Placement.OlderEncodingFixedRay` (Geometry 101, the withdrawn A10); `DomResp Dr`; `NeighbourSeparates` (abstract, discharged for three drawings); `WedgeBounded`, `WallEquivariant`, `WallPolarized` (proved for the three drawings); finiteness hypotheses (`S.Finite`, `volume … ≠ ⊤`).

**ADDED** (encoding choices, not ruled): Interior header 29–32 lists `ExpressedIn, Ceased, Appeared, Persists, Inward, Outward, ShrinkEvent, GrowthEvent, Outermost, OuterLE`, finiteness, same drawing at both records. Cells 36–39: `TiltDom, Cells`, cell bookkeeping. CellRules 53–56: `unionRule, Hereditary, ConeHereditary, IsClosureRule, unionCl, distA, Sec, secW, sectorCl, ADom, TurnedIn, TurnedOut, ADrewIn, ADrewOut`. WeekFacts 17–18: `sweep, vcone, lpair, reflectA, reflectPt, exprInteriorL, irvL`. NRI 16–18, Heredity 14–16, CellAdmissibility 44–46, Wedges 39–43, Attraction 38–40. Each header: "A passing build adopts none of them."

**Superseded / inapplicable to cells:** `Configurations`, `HasState`, `stateless_of_unexpressed` (Core: "older units"); `Placement`, `Applicable`, `same_content_place_eq_iff`; all `hR`-taking theorems of Interior (§C.8). RULES T23, T24, T27, T28 marked "Inapplicable to cells". THEORY §8 marks the outermost reduction and the two routes "Superseded for cells".

**Open, awaiting the owner (as stated in code or rules):**
- A6, "the state space contains every cell": reopened, Will "Idk yet" (W-029); `StateSpace` never encoded it (RULES A6; CLAIM-MAP state-space-expressions).
- The drawing rule: unselected (W-031, tent as working default; W-040 "The four").
- Whether departure should be read along the ray from A (THEORY §4, "not ruled (TC-020, reading (c))").
- Meaning of 45°: "stays OPEN" (Interior header 23–24; RULES E4).
- Whether a cell with activation 0 is present; whether two cells may share a point (Core header 22; Heredity encoding notes 57–59, "unclear").
- What agent containment means (Core 60–61).
- Circle-segment formula: proved; "Adoption … remains separate and unruled (W-015)" (RULES E4, THEORY §11).
- E7b, E7e: "stay open until Lean proves them" (Consequences 29–30).
- Elevated-cell closed forms (hull t·E/3, sector Ω) not proved (CellRules 42–43); strict one-cell gap increase along a ray for tent and sweep "not attempted" (Heredity 50–52).
- RULES §E6: the replacement §2 sentence awaits Will's yes to exact wording.
- GAPS.md line 3: "All others OPEN" beyond the listed rulings.

**Not encoded at all:** RULES A3 (window inside an invocation); W-030's motion law; the fin; any law between L2 and anything; any work/energy law (the four wrapper types have no relations).

---

## F. "Obelisk is, mathematically, …"

**One page.** Obelisk's formal object is a fixed solid right circular cone C in ℝ² × ℝ (base radius 1, height 1, apex A = (0,1), 45° sides, volume π/3), together with finite sets of labelled points ("cells") lying on or outside C's lateral surface and strictly below A's height, one set per moment of an arbitrary linearly ordered time. From such a set X the theory computes two volumes:

1. the **exterior gap** — the Lebesgue volume of D(X ∪ C) ∖ C, where D is a drawing rule (a closure operator, or a union of per-cell regions) that the theory does **not** fix; and
2. the **interior residual** — the volume of the part of C that some cell "opposes", meaning its direction from A makes an obtuse angle with the cell's direction from A under the ordinary dot product. This part needs no drawing rule. Its share ι = IRV/(π/3) is in [0,1].

The 45° cone is used because it is exactly self-dual under that dot product (`selfDual_iff`). That is why "no cell opposes any cone point" holds exactly when every cell is on the surface.

Separately, the **State Law** is a total function on per-window records. A record holds an optional axiom label, a Boolean operativity function L1, an optional activation L2 ∈ [0,1], and two optional real "gaps" at the window's ends. The function returns one of four verdicts. Only *reading* carries numbers: L3 = n(g_start − g_end) for an arbitrary admissible normalization n, and V = L2·L3. Contradictory L1/L2 pairings get no verdict. The State Law does not know where the gap numbers come from. It is joined to the geometry only by hypotheses of the form "this record's gap equals gapOf D X".

A theorem in this theory is one of three kinds:
- an exact fact of convex geometry and measure theory about these sets and volumes, for any drawing rule or for named candidates (zero sets, monotonicity, submodularity, the half-volume bound, the circle-segment formula, additivity across apart wedges, the angle monotonicity used for "attraction");
- a comparative statement about two snapshots: what a rise or fall of the gap or of IRV between two records requires;
- a case analysis of the State Law.

No theorem in the build root says how cells move, how the gap evolves, or how L2 relates to L3 or to the geometry. The theory is a **measurement geometry plus a reading rule**. Its dynamics is an empty slot (`Core.Dynamics := (M → St) → Prop`). The drafts and the September/October history fill that slot only with candidate scaffolds (Markov kernels, controllers, Lipschitz ODEs, `q′ = D − Pq`, `stepGap = q(1 − V/2)`), none ruled.

**Ten most important theorems, and why.**
1. `WindowData.exactly_one` (StateLaw 255). The State Law is a well-defined four-way classification of every consistent window. It is the core approved claim.
2. `WindowData.reading_props_wf` (StateLaw 334). V = L2·L3 ∈ [−1,1] with L3's sign. This is all the formal content L2 has relative to change.
3. `selfDual_iff` / `dual_roundCone` (Interior 125, 86). 45° is the unique self-dual slope. Everything in the interior construction rests on it.
4. `irv_eq_zero_iff` / `irv_pos_iff` (Interior 730, 741; cells: Cells 156, 167). The interior residual vanishes exactly at zero departure, with no drawing rule. This is the drawing-free "distance from fit".
5. `interior_share_single` with `interior_share_relDep` and `Cells.share_single_eq_F` (CircleSegment 632, RelDeparture 75, Cells 187). For one cell the closed form is ι = F(d/(1−h)), so relative departure is the interior's natural unit. Proved, but adoption is unruled.
6. `iotaE_submodular` / `iotaE_marginal_antitone` (DiminishingReturns 127, 160). ι is a monotone submodular set function, so marginal contributions diminish. Together with `no_joint_share_from_singleton_shares` (Arrangement 286), arrangement matters beyond singleton shares.
7. `irv_certificate` / `Cells.irv_certificate` (Interior 1110; Cells 194). The one ordering of IRV across records that survives the cell rulings: no new direction at A means no new carving.
8. `zero_sets_agree_hull/shadow` with `H1_not_imp_exprReading` / `cyl_iota_one` (Interior 1613, 1619, 1888, 1932). Gap zero ⇔ IRV zero ⇔ departures zero under the hull and tent rules, and this fails for other admissible drawings. The drawing rule is therefore a real, consequential parameter.
9. The cell counterexamples `cell_move_share_rises_hull_gap_falls` and `cell_turn_raises_irv` (Cells 616, 803), with `sector_two_routes_cell` / `interior_two_routes_cell_dir` (CellRules 618, 652). These are what broke, and what replaced, the older two-routes laws once height and azimuth became free.
10. `cdirMonotone_not_strictly_radial` (CellRules 872) with `sector_gap_towardA_lt` (CellRules 1635). Direction-only rules cannot register motion along a ray from A (so IRV can never stand in for L3), and the sector does register it. Together they formalize W-021's exclusion.

Runners-up: `volume_pair_mono_angle` (Attraction 521, the only motion-adjacent result, and it encodes no motion law); `unionGap_union` (Wedges 442, the package's grouping); `neverRaises_iff_containsTargets` plus the straight-down refutations (WeekFacts 594; NRI 756, 784); `gap_change_le` (Consequences 58).

---

## G. Errors, inconsistencies, surprises

1. **`CONNECTED-RESEARCH.md` §8 is stale on the circle segment.** It says "The unproved circle-segment formula remains outside theory." `L/CircleSegment.lean:632` proves it, and RULES E4, STATUS.md and THEORY §11 say it is proved but unadopted.
2. **`CONNECTED-RESEARCH.md` §8 lists as "core results" ray dominance, "the outermost-expression reduction for finite states, and the two routes through appearance/cessation or radial movement"** with no cell caveat. THEORY §8 and RULES T23/T24 mark these "Superseded for cells" / "Inapplicable to cells", and Lean puts them behind `OlderEncodingFixedRay`. The same §8 uses "expression" throughout.
3. **`CONNECTED-RESEARCH.md` §8 states "departure is `r−s=−λ_min(M)`" as "an exact algebraic correspondence".** In Lean this is E7e, which `L/Consequences.lean:29–30` says "stay[s] open until Lean proves them". No eigenvalue or matrix statement exists in `L/` (grep).
4. **`L/Interior.lean` header (22–23)** says "The circle-segment formula f (W7) is not in this file and not theory". That is literally true, but the formula is now in the same build root, which the header does not mention.
5. **`theory/PROOFS.md` "header-status" row** says "Preserved file headers still say PROPOSED". Since TC-030 the live headers say "approved encoding, not ratified" (Core 11–15, StateLaw 12–16, etc.), and the CLAIM-MAP header-status section says so. PROOFS.md is stale.
6. **CLAIM-MAP sections for later modules** (e.g. attraction, reach-in-sweep) say "The preserved `Obelisk.lean` does not import it". Since TC-030 `Obelisk.lean` imports all 25 modules (lines 4–29). The CLAIM-MAP's own preamble flags this ("that describes the root before TC-030"), but the sentences remain in place.
7. **`Invocation` is defined and never used.** RULES A3 ("a window lies inside one invocation"), THEORY §6 ("It lies within one invocation") and StateLaw's header citing G06 are not encoded. `WindowData` carries its own `axiomA` with no link to any `Invocation` or to `Spaces`.
8. **A does not appear in the geometry.** `cone` is one global constant. `Spaces` (A ↦ its space) has no geometric content, so "each A defines its local space" is formally an abstract injection only.
9. **`H1_SurfaceAsymptoticLimit` is never referenced** by the H1 theorems. `H1_iff_interior_hull`, `H1_interior_of_H1` and the Cells form write `∀ s, 0 < …` inline, so the named hypothesis is unconnected text.
10. **`Core.Dynamics`, `Capacity`, `SuppliedWork`, `RequiredWork`, `Density` and `Agents` are unused** by any theorem. THEORY §9's distinctions exist only as distinct wrapper types.
11. **`Place.Outside` admits height 1 off the axis, while cells require h < 1** (`Cells.height_lt_one`). Theorems on `Place` (e.g. `interior_share_top`, `iotaE_top_half`) therefore concern points that W-020 says are not occupants. The repo acknowledges this (PROOFS.md; RULES A13), but `Place` is still the type every cell position uses.
12. **`gapOf` and `unionGap` use `ENNReal.toReal`,** so an infinite drawn volume yields −π/3 rather than an error. Correctness relies on each theorem's finiteness hypothesis (WeekFacts 521–523 notes the same for `NeverRaises`).
13. **`outcome` is total and returns `reading 0 y 0` for the incompatible pairing** (L1 = 1, known L2 = 0). Only `verdict`, which demands `WellFormed`, excludes it. This is documented (CLAIM-MAP state-law-domain), but a consumer calling `outcome` directly can get a "reading" from contradictory data.
14. **`Aperture.selfDual_cone_rescaled`** (76) is named as a self-duality fact but proves only an image equality. Its own doc says so, and "The theorem names are retained" (header 17).
15. **The two pairings agree on IRV** (`irvL_eq_irv`, WeekFacts 476). The choice between the Euclidean and the Lorentzian pairing is invisible to every interior number, which bears on THEORY's "fixed geometric pairing".
16. **THEORY §8 says a cell moving along a ray from A "does change L3 (TC-020, W-021)".** That is a ruling-imposed requirement on the drawing rule, not a theorem. Lean proves it only for the sector within distance 1 of A (`sector_gap_towardA_lt`). For the tent there is only a non-strict bracket (`hull_gap_towardA_bracket`; Heredity 50–52 "not attempted").
17. **The "A6 by construction" for drawn rules versus a bare `StateSpace`.** `totalGap_eq` and the W17 counterexamples are stated over a `StateSpace`, which need not contain the cells. The cylinder counterexample `H1_not_imp_exprReading` uses a state space whose cells sit inside it only because the example chooses so.
18. **`CLAIMS.jsonl` claim-map rows carry statements that are not the claim.** `cylinder-candidate`'s statement is "any normalization formula, compatibility formula or drawing rule for the state space (§12);"; `reference-geometry`'s is "`space a = space b → a = b`"; `state-space-expressions`'s is "`cone ⊆ stateSpace σ`". These are carrier lines bound to the claim id, not the claim.
19. **Duplicate names across modules and drafts:** `gap`/`rawChange`/`config_not_determining` in `DR/StateKernel` and `DR/StateProbability` (separate namespaces `Obelisk.Draft` and `Obelisk.Bridge`); `Dynamics` in `Obelisk` (Core) and in `Obelisk.L2Draft.Primitives` with different meanings (a set of histories versus a deterministic update); the `L2.lean` draft is not about L2 (its header says so). `Interior` re-proves E7d, and `Consequences` restates it under new names (`dual_roundCone_slope` etc.).
20. **Historical vacuity.** `FD/10-formal-repair/ObeliskRepair.lean` proves that the 2026-09-20 `BeliefSurfaceMechanism` interface admits no active update (`original_active_impossible`), so the founding "active update strictly decreases the gap" theorem was vacuous. Historical files with `sorry`: `RT/Deep/L06Interior.lean:111`, `RT/Deep2/G1.lean:433, 441`. `Breakthrough2` says it removes them.
21. **The September geometry is a different object.** The FD/15, FD/21 and PB/Cone residual is a homothetic scaffold about an interior centre minus a convex body (`(scale³−1)·vol K`), not cells outside a fixed cone. The current Lean rebuilt the cone and did not import that code (formalization/LEAN.md §5).
22. **The prose claims things the Lean does not encode.** THEORY §3 says "A state is predictively sufficient". The build root has no predictive state at all, only `Cells` positions. Predictive state appears only in the drafts (`StateView`, `SufficientProcess`).
