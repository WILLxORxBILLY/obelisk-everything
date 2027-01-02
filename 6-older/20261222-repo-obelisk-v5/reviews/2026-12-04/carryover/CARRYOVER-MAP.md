# What v5 should carry from v1–v4, and in what capacity

Written 2026-12-04 by Claude (advisory). Nine read-only readers went through v1, v2, v3 and v4 against v5 at `8ed9366`; their full tables are files `1-` to `9-` in this folder. I then checked their main claims myself. Marks used below:

- **checked** = I opened the source or v5 and confirmed the citation.
- **computed** = I redid the mathematics by hand.
- **reader** = a reader's finding I did not recheck.
- **mine** = my own connection, unreviewed.

Nothing in v5 was changed. Codex implements.

## The short version

v5 holds the geometry at 45°, the pair table with one witness of lost pairing, the arena, and today's fold results. It is missing four layers.

1. **Theorems about its own four primitives** that v1–v3 already proved. These need no decision from Will. About fourteen items, most of them ordered-field algebra that goes straight into Lean core.
2. **Will's own statements about what the things are.** v5 lists as "open" several things he has already spoken on (what a cell is to the interior, time, content, polarity, what a reading is for). Under v5's rule an old ruling needs a reason; for five of them v5's own results now supply one.
3. **The candidate laws v3 built.** v5's arena already computes with three of them (native profile, the square-root bridge, the apex extension) without declaring them.
4. **The record of what failed and why.** About twenty one-line obstructions that stop the same experiment being run again.

Most of v1–v3 by volume should stay behind: v1's 45-module instrument chain, v3's 55-note witness campaign, the engine contracts, v2's lab, v4.

## Layer 1. Theorems about the primitives — carry into Lean, no decision needed

Ranked by how much of v5 leans on the gap.

| # | What | States | Where it is proved | In v5 now | Port |
|---|---|---|---|---|---|
| 1 | **45° is forced** | In the family of straight cones of slope m, each of these holds exactly when m = 1: equal arms for every cell; the mirror is a distance-preserving map; the coordinate swap equals reflection across the surface; the derived cell domain equals the canonical one; the cone is its own dual. Pair bijection, ratio preservation and contraction hold at every slope. | v3 `lean/Mathlib/ObeliskMathlib/FortyFive.lean:187, 200, 327, 430, 477` (checked); v1 `CastGeometry.lean:176` (checked); v2 same file | Forward half only: `Geometry.lean:51, 73` (checked: no slope parameter anywhere in v5 Lean) | Lean core. Needs a slope-m host beside `Primitives.lean`, not inside it. Ordered-field algebra only. |
| 2 | **Contraction about A** | Scaling toward A composes multiplicatively, fixes only A, sends cone, interior, surface and cells into themselves, scales departure by c, commutes with the mirror, and leaves x/y unchanged. It is not two-sided on the cells: sites with 1 < r ≤ 1/c become cells. | v3 `lean/Canon/Obelisk/Contraction.lean`, 23 theorems, zero Mathlib (checked); commutation at `MediatedAcquisition.lean:290` (checked; ring algebra) | One private definition and three lemmas inside `Obstructions.lean:266–296`; no commutation with the mirror (checked) | Lean core, near-verbatim. |
| 3 | **Full size of what the two totals lose** | What both endpoint totals miss is exactly the span of unit (+,−,+,−) squares. They keep 2n−1 numbers and hide (n−1)(n−2)/2. A linear reading is fixed by the totals exactly when it is F(i)+G(j). Every cut ties for every table; the first moment of departure is kept, the second is lost. | v1 `LandingKernel.lean:276` `ker_readings` (checked); v3 `TotalsAndPairings.lean`, `Landing.lean` (reader) | One swap and a two-table witness: `Pairs.lean:107, 119` (checked) | Span statement: Lean core by induction on the triangle. The dimension count needs Mathlib, or stays an arena rank. |
| 4 | **Blindness that lasts** | If one step commutes with a symmetry and the reading is unchanged by it, the reading stays blind after any number of steps, and under any adaptive policy. | v3 `GapSelection.lean:31–51`, `ReciprocalObserver.lean:232–291` (reader) | Instant of transfer only: `symmetric_reading_mirror_exchange` | Lean core, induction on steps. Gives `OPEN.md`'s "later transport can reveal it" its exact condition: where transport fails to commute with the partner map. |
| 5 | **Where the two domains meet** | Cone = interior ⊔ surface; cells ∩ cone = surface; an off-surface cell keeps margin d from the interior; both domains approach A. Axis points have no exterior partner (they map to height 1). | v3 `lean/Canon/Obelisk/Fields.lean:127–194`, `Swap.lean:201–208` (reader) | README says "limit point of both domains"; unproved | Lean core, about a dozen short theorems. |
| 6 | **Surface values cannot see the mirror-odd part** | A field odd under the (weighted) mirror is zero on the surface, so any reading that uses only surface values ignores it. The weights at a point and its partner multiply to 1. | v3 `FourChannels.lean:420, 385` (checked) | v5 has only the negative: an unweighted copy does not keep the norm | Lean core for the pointwise parts; the integral needs Mathlib. |
| 7 | **The exponential law** | Under the volume v5's own primitive 2 declares (dV = r dr dθ dh), the ratio (1−h)/r is uniform over the exterior cells, so its negative log is Exp(1); the interior partner's is Exp(2). Given only a folded address, the odds of the exterior branch are r/(1−h). | v3 `theory/acquisition/sampling-exponential-law.md`, `theory/dynamics/branch-log-odds.md` (reader); **computed**: density ∝ y on 0<x≤y≤1 factors as y²·du·dy with u = x/y | Factor only: `ring_partner_weight` | Rational statements in Lean core; the log form in prose or Mathlib. Readers flagged "is volume the reference measure" as Will's call. v5's README already states dV in primitive 2 (checked), so no new choice is needed. |
| 8 | **Archimedes** | At each height the exterior's slice area equals a unit hemisphere's; ρ² = r² − D² maps the exterior volume-preservingly onto a half ball; volumes cone : exterior : cylinder = 1 : 2 : 3. Departure has density dV/dd = π(1−d²). | v1 `Consequences.lean:115`; v2 `FRONTIER.md:111` (reader); **computed**: slice area π(1−x²); dV/dd = π(1−d²); tail (π/3)(1−z)²(2+z) | vol(E) = 2π/3 only | Lean core in squared coordinates, as `SmoothFold.lean` already works. This is the exact form of his "cone enclosed in a cylinder perfectly folds down to a sphere" (v1 `CURRENT-POSITION.md:132`, checked). |
| 9 | **The outer wall is the dual ball** | The cone is the upper half of the unit ball of r + h; the derived cylinder is the upper half of the unit ball of max(r, h). The two norms are dual. | v3 `theory/lenses/symmetry-and-geometry.md:48`; slice form `FortyFive.lean:541–581` (reader) | The outer wall is derived by cases | Lean core. Gives the "outer boundary imposed by the setpoint angles" a structural reason. |
| 10 | **Unknown gains** | The endpoint-resolved 2×2 cross-ratio is independent of unknown gains; pooling the arms first gives 16/25 where the truth is 1. Any product weight (including the ring weight) drops out of such a ratio. | v3 `MediatedAcquisition.lean:114–138` (reader); v2 `2031/cell-density-contrasts-and-acquisition.md:41` (reader) | `BandIdentity.lean` `remixed_bracket` covers part | Lean core, rationals. Explains why v5's fixed-gain flat rivals keep matching. |
| 11 | **All bands recover every pair** | The second difference of an interval function, summed over a window, telescopes; so the band reading inverts at every n. | v3 `ShannonCells.lean:18–154` (reader) | Brute force for n ≤ 8: `arena/interval_read.py` | Lean core. |
| 12 | **Recovery criterion** | A target is recoverable from a reading exactly when it is constant on the reading's fibres; linearly, kernel inside kernel. | v3 `MediatedAcquisition.lean:327`; lens note (reader) | Instances only | Lean core, about ten lines. The common form of every v5 tie. |
| 13 | **Flat fold law** | In one flat slice, with surface places as half cells and one profile for both arms, pooled arrivals obey a one-line law for all n and all time. False with whole cells, and false with two profiles. | v1 `TheWall.lean:988, 1152, 1194` (checked: `wholeCells_not_law`, `twoProfiles_not_law` exist) | Arena-exact at n = 4, 8 | Lean core, a few hundred lines of rational sums. Turns v5's "flat ties" into a theorem and explains why the verdict flips with the diagonal weight. |
| 14 | **Opposite interior gradients** | An explicit polynomial change leaves the exterior, the surface data and every slice mass the same while flipping an interior gradient. | v3 `theory/lenses/shannon-binding-and-interior-obstruction.md:36` (reader recomputed) | A hyperlink in "Ruled out" | Lean core; all polynomial. |

Needs Mathlib (waits on that decision): the minimal-hidden-dimension bound rank(I − Q²) ≤ dim H (v3 `TheoremR1AndAdjoint.lean:25, 63`, checked); the mirror's change of variables and the norm-preserving copy √(D/r); the hidden-dimension count; the cylinder-transplant theorems (`GramChart.lean`); half-turn moment parity; v1's "hidden information never rises in a flat slice" and "rises round the axis" (`ArrowRate.lean:623`, `Trunk.lean:918`), both of which Will signed in W-103.

## Layer 2. Will's own statements that v5 treats as open

Each row is a ruling or a quoted sentence of his. The last column is the reason from v5's own results, where there is one.

| His words | Source | v5 now | Basis in v5's own mathematics |
|---|---|---|---|
| "Moments are not a fourth axis." | v1 `CURRENT-POSITION.md:37`; v2 `canon/state.md:14`; v3 `mediated-relations…:41` "never … the height h" | `first-open-question.md:30` lists "height given a causal interpretation" as an option (checked) | v5's own `inside_stays_inside` shows that reading makes the interior unable to reach the exterior. |
| The state is a joint law; margins are push-forwards that discard joint structure (R-011, R-036). | v3 `canon/fields_and_state.md:7–11` | Not stated | `table_same_totals` is this made exact. It is the reason the pair table is v5's object. |
| "there is no more "content". Content is newtonian physics thinking." (R-009) | v3 `canon/rulings.jsonl` line 9 (checked) | `FiniteTransport.lean` moves "amounts" | None either way. Consistent if amounts are probability mass under R-011; that reading is his to confirm. |
| Polarity is the only primitive angular structure (R-007, R-020; 12 Nov: "its just polarity. that's all that is needed primitively"). | v1 `CURRENT-POSITION.md:122` (checked) | v5 proves the geometry gives no orientation and says nothing about whether one is given | The winding, Berry-phase and ring leads all need a given orientation; primitive 2 provides none. |
| Each cell's interior density has its two peaks at P_r and P_v (R-034). | v3 `rulings.jsonl` line 34 (checked) | `arena/shared_setpoint/README.md:24`: "The v5 primitives alone specify neither the profiles nor the instrument." | Three v5 arena experiments already use this profile. |
| Cells continuously update the interior area bounded by their setpoints (R-025); "why would cells that are not activated do work on the interior?" (R-026). | lines 25, 26 (checked) | "activated cell" undefined in `OPEN.md` | None yet. |
| The vertical setpoint "is designed to read the amount of information returned and what is lost" (R-022). | line 22 (checked) | Absent from the open-question page | The qubit chart gives it an exact form (Layer 3). |
| "L3 is the measure of the state's departure from the cone surface boundary. if that departure is zero there is no state" (13 Nov). | v1 `CURRENT-POSITION.md:144` (checked) | Diagonal cells get half weight; `OPEN.md:44` reports the verdict flips with that weight | v1's flat fold law needs half cells; whole cells are false. So the weight is zero (his sentence), half (the theorem), or full. Not settled by mathematics. |
| The two fields named: interior "notional factspace", exterior "expressionspace", each "with its own dynamics". | v1 `CURRENT-POSITION.md:29` (checked) | Two unnamed fields | — |
| What Obelisk is for: "the ex ante modeling of what and when certain higher order patterns and structures are likely to be predictive vs not." | v1 `CURRENT-POSITION.md:164` (checked) | No purpose stated | — |
| "with the new breakthrough we can now index to classical time" (R-032). | line 32 (checked) | `OPEN.md:3` "The clock … still choices" | Depends on the bridge, which v5 has not adopted. |
| The apex boundary parameter as the realization of A, authorized 23 Nov (R-038). | line 38 (checked) | Listed under "Ruled out" as "the shelved model" | See Contradictions. |

## Layer 3. Candidate laws — carry as declared candidates

Each answers one of v5's open choices. None is forced by the primitives.

| Candidate | What it fixes | Evidence | Note |
|---|---|---|---|
| **Qubit chart** | What a cell reads | v3 `lean/Lenses/QubitChart.lean`, 405 lines, imports only `Geometry`, `Contraction`, `Axioms` (checked: no Mathlib) | Squared coherence = d·(r+D); full dephasing lands on the radial setpoint; the vertical setpoint encodes purity, which no single-copy linear reading returns; contraction is depolarizing. v2 `WHAT-OBELISK-IS.md:44` records Will's sentence: "it is a theoretical representation of a qubit. this is true" (checked). |
| **Positive-matrix cone** | What an interior point is | v1 `ConeStateSpace.lean:631`; v3 `StokesMatrix.lean` (Mathlib) | A point is in the cone exactly when ½[[t+z, x],[x, t−z]], t = 1−h, is positive. Readers 8 and 5 report it "cannot both hold" with the chart. See my note below. |
| **One-bit setpoint ledger** | What each setpoint returns | Hand; telescoping identity | Returned + lost + mixedness = 1 bit. Rests on the chart. |
| **Native lobe profile** (R-034) | Interior profile | Declared model; exact rationals in v5's `profile_energy` | Builds only r ≤ 2(1−h), half of E by volume. |
| **Square-root bridge** B = Q√G | Contact and clock | v3 `PolarBridge.lean` (Mathlib) | v5's `arena/shared_setpoint` already uses Q = BG^(−1/2). |
| **Apex extension** (one real parameter α) | How A enters a law | Hand proofs from standard theorems; numerical | With it: no bounded internal term changes α (a theorem that nothing inside alters A); contraction acts as α ↦ α/c. Without the 1/ρ term every finite-energy model carries no apex datum at all, which covers every v5 lattice host (reader 4's inference). |
| **Mediated memory** M1–M5 | What a reciprocal contact stores | Hand; exact | Stiffness F − BH⁻¹Bᵀ, kernel, sum rule; a write is readable at the same port exactly when Bᵀv ≠ 0. The continuous counterpart of v5's write/reset arena. |
| **Reflection memory** R1–R3 | How much must be hidden | Lean with Mathlib for R1 | If one involution acts out and back with no reset, exactly rank(I − Q²) hidden coordinates are needed. v5's fold-memory rank bound uses this step from a README paragraph. |
| **Reciprocal constraint field** | Dissipative contact | Exact rational certificate | Its settled state is the Kalman posterior; that is also its ceiling. |
| **His surface sentences** (W-095, W-097, W-098) | How the fields touch | His words; open conjecture | "whatever energy the cone doesn't reflect, it absorbs"; "Yes, it adds them"; even split, per unit surface, counted round the axis. |
| **Wedge landing** | Two rays or the wedge between them | v1 `ShadowKernel.lean:48` | If a cell lands on every band between its setpoints, arrival is a running total of out-minus-in flow, blind exactly to circulations. The only result for his 13 Nov reading of the arms. |
| **Three rings; Berry curvature** | Phase beyond totals | Mathlib for overlaps and index; hand for holonomy | Three footprints with one overlap matrix and windings 0, +1, −1. Needs a declared orientation. |
| **L1, L2, L3, D = L2·(1−L3)** | What a reading is for | Rulings R-040 to R-046 | v5 has no slot for it. |

**Mine, hand algebra, unreviewed.** The two qubit pictures need not be rivals. One describes an exterior cell, the other an interior point, and the mirror joins them. Take a cell with radius r and depth D. Its chart state has squared coherence (r² − D²)/4. Its mirror partner sits at radius D and depth r, and the positive matrix there has determinant (r² − D²)/4. The same number, y² − x² in pair coordinates, is also the squared radius in the Archimedes half-ball map and v1's Lorentz form r² − D² = departure × (r + D). It is odd under the mirror and so vanishes on the surface. Today's fold result (PR #5) says the smooth patterns that fold without leak are exactly functions of x² + y². So the old work's central quantity is the simplest pattern on the other side of today's theorem.

## Layer 4. Obstructions — one line each, so they are not rerun

- **Overlaps cannot see the cone.** The same cells on any cone angle have identical overlaps, and a volume-preserving cylinder twin (r, D) ↦ (Rr/D, D³/3R²) reproduces them. v5's `MatchedCylinder` is a weaker rival than this twin (reader 9). Geometry enters only through gradients.
- **Geometry does not force memory.** A memoryless site-wise relaxation obeys every symmetry; endpoint-only transport is a flat cocycle, so no path memory.
- **Amounts alone cannot make coherence.** Any mixture-respecting, positivity-keeping map from amounts to tables with the amounts on the diagonal has zero off-diagonals (v1 `FoldBridge.lean:79`).
- **A point has zero capacity in three dimensions.** A cannot enter as a prescribed point value; finite dissipation forbids a steady current into the tip.
- **The Archimedes map and the fold do not join.** The exterior is a ring pinched at A; the interface is a line for one map and a surface for the other.
- **Hidden memory is not hysteresis; conservation does not fix the boundary** (v1 C-092, C-040, C-094).
- **Memory is not from the shape.** Straightening the cone leaves it (v1; v5's cylinder result agrees).
- **A hidden site can reverse an observed loop sign** (exact example).
- **Order m needs m synchronized coordinates;** parity is invisible to every proper marginal; consistent pairwise tables can have no joint law.
- **Local charts do not fix joint states** (three two-cell states, ZZ = 9/25, 1, 1).
- **A real 3D chart cannot serve pairs of cells** (dropping the imaginary coherence acts as a transpose).
- **The "45° in Hilbert space" is not the cone's.** Any equal-norm isometric pairing sits at 45° to both sectors.
- **A model whose modes live only inside has no mirror operator.**
- **A co-moving readout cancels the law it is reading.**
- **Statics do not fix memory.** One equilibrium law fits any number of memory modes.
- **Arc averaging kills harmonics; half-circle sums are blind to even ones.**
- **"The fold forgets one bit" is at most one bit.**
- **Empirical record.** No held-out win over matched rivals on four primary comparisons in v3; v2's cone labels lost to generic ones; setpoint pair tied its rotated copy; classical beat quantum 30 of 30.

## Leave behind

- v1's instrument chain (loop gain, hardening stores, thresholds, runs; about 45 modules). v1 itself scopes it as "results about one instrument".
- v3's witness campaign (about 55 acquisition notes and the `verify_critical_*` scripts), engine contracts, fixtures.
- v2's lab and v4.
- Retired pictures (v1 W-085 to W-092), retired measurement candidates, toy state records.

## Errors found in the old material — do not carry

- **Exterior centroid.** v3 `theory/lenses/symmetry-and-geometry.md:42` says h = 7/12 (checked). It is 5/8: ∫h(2h − h²)dh = 5/12 over 2/3 (computed). The KL value on that line is for a mismatched pair.
- **Radial setpoint written (D, θ, D)** in v3's Hilbert lens; the third slot is a depth in a height position.
- **Two stale grades in v3.** `DEAD_ENDS.md` says the sensor-blindness theorem is not Lean-checked; `ReciprocalObserver.lean:279` proves it. The reflection-memory note says R1 is not in Lean; it is.

## Contradictions between v5 and the earlier work

1. **Height as time.** Above, Layer 2 row 1. Three sources against one listed option.
2. **Exterior domain.** `Primitives.lean:8–9` (hash-locked) says "candidate exterior sites (r ≥ 1 − h…)"; v5's README says "fixed admissible sites"; v3 canon: "Neither field is associated with non-cell exterior sites". The locked header disagrees with both.
3. **The negative mode.** v5 lists the apex operator under "Ruled out" because heat and wave signals can grow. v3: a negative eigenvalue "is compatible with unitary evolution". v5's own next sentence says unitary evolution preserves the norm. What is ruled out is two clocks, not the operator, and he authorized that operator in R-038.
4. **Profile.** v5 says the primitives specify no profile; R-034 fixes the peak locations and leaves only the shape.
5. **Diagonal weight.** Layer 2, L3 row.
6. **v4.** "i want to do away with 'proved' as a known explanatory label" against `WALL.md` "Proved in Lean (116 theorems)" (checked). v4 on a single gate: "no. this must go." against the founder sign-off line in `Primitives.lean`.
7. **Where the model lives.** v4: "the model is in hilbert space"; v2, 17 Nov: "this is not 3dspace"; v5 primitive 2 places it in three-dimensional Euclidean space.

## Decisions that are Will's, in the order they gate the most

1. **Cone-free mathematics.** v3's price programme (about 70 notes: two-port law 1 + η², threshold 2√2, the small-gap theorem), v2's B1–B12, and today's pairs-versus-triples lane use no cone by their own account. It is the most finished mathematics in the program. In v5, or in a repo beside it.
2. **Mathlib.** A second Lean package in v5 for the items listed at the end of Layer 1, or those stay arena ranks and prose.
3. **Layer 2.** Which of his own statements enter v5 as stated, and in what standing.
4. **Zero-departure cells.** Weight zero, half, or full.
5. **The apex parameter.** Meaning of primitive 1, or one shelved candidate.
6. **Joint port.** May a cell form a sum/difference reading across its two setpoints, or only read each one. Layer 1 row 10 and the dual-port instrument turn on it.
7. **Orientation.** May one be declared. The phase candidates need it.
8. **L1, L2, L3, D and the purpose sentence.** In v5 or out.

## Preservation

- 49 files under v3's `theory/`, `lean/` and `engine/` are untracked (checked), among them 24 acquisition notes. They are other sessions' work in the shared checkout and are not mine to commit. If the disk fills again they exist nowhere else.
- v1's `StokesCone`, `FoldClosure` and `FoldBridge` are not named in v1's last build receipt (reader).
