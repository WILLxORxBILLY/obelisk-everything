# Reader report: v3 lenses, theory index, and the three 3 December reports

Path prefixes: `L/` = `/Users/will/Developer/obelisk-v3/theory/lenses/`, `R/` = `/Users/will/Developer/obelisk-v3/reports/`, `K/` = `/Users/will/Developer/obelisk-v3/lean/`, `v5/` = `/Users/will/Developer/obelisk-v5/`.
Evidence grades: LC = Lean core, LM = Lean with Mathlib, H = hand proof, EX = exact computation, N = numerical, AS = assertion. I ran no Lean build; Lean grades come from file headers and imports. Hand rechecks are named where I did them.

## 1. What this body of work is, and how much v5 holds

- The 13 lenses lay existing mathematics over the cone: the qubit and Stokes chart, convex duality, the mirror as a unitary, Shannon identifiability, apex and material obstructions, a surface-code picture, and footprint Hilbert-space structure. Two are audits of the v3 engine's activation contract.
- `theory/INDEX.md` lists 136 documents; about 55 are "critical quartic" acquisition certificates that do not touch the cone primitives.
- The three reports are whole-program accounts. Their own new mathematics is the two-field ring's Dirac limit, the three-ring overlap/holonomy/winding table, and Berry curvature on the outer wall.
- v5 holds outright about four of the roughly 35 items worth a decision: contraction fixes only the apex, departure flips under the mirror, the volumes, and instances of the fibre criterion.
- About ten more appear only as a one-line lead in `research-map.md`, a hyperlink to v3, or a paragraph under `v5/reviews/2026-12-04/`.
- Three of those one-liners undersell machine-checked results:
  - the qubit chart is already Lean core with zero dependencies in v3;
  - the 45° uniqueness theorems are Lean with Mathlib but use only ordered-field algebra;
  - the norm-preserving mirror and the blindness of surface readouts are proved positive statements, where v5 states only the negative.
- The working-copy edit to the Hilbert lens demotes `L²(Ω, λ)` to "one chosen representation of field patterns, not the interior field". That agrees with what v5 keeps open.
- Several of the strongest results the reports cite live outside my files (`theory/acquisition/sampling-exponential-law.md`, `theory/dynamics/topological-chiral-polarity.md`, `branch-log-odds.md`, `apex-reference-extension.md`, `shannon-seams-and-maxent-hierarchy.md`). I list them once and leave detail to whoever holds those folders.

## 2. Table

| # | Item | Source path:line | What it states | Evidence | In v5? | Code | Why it bears load, or not |
|---|---|---|---|---|---|---|---|
| 1 | Qubit chart of a cell | `K/Lenses/QubitChart.lean:111-233`; `L/quantum-4d-bridge.md:42-56` | Give a cell the Bloch vector with z = 1−h and length r. Then coherence squared is d(r+D), full dephasing lands on the radial setpoint, the same-length diagonal state is the vertical setpoint, and scaling is the contraction. Apex = maximally mixed centre, Γ = incoherent states, r=1 = pure states. | LC (405 lines); matrix readings LM (`StokesMatrix.lean`) | One line: `v5/research-map.md:18`; `v5/reviews/2026-12-04/fork-inventory.md:20` | L (near-verbatim, about a day) + C for the assignment | The only worked candidate for "what a cell reads"; rows 2, 3, 16, 31 rest on it. Hypotheses are met: the cell domain 0<D≤r≤1 is exactly one Bloch half-ball. Depends on the open choice of what a cell reads. |
| 2 | Positive matrices form a 45° cone | `L/quantum-4d-bridge.md:21-31`; `R/20261203-graph-wall-tome.md:13` | A 2×2 Hermitian matrix has det = t² − ‖v‖², so the positive ones are exactly a 45° cone; the real-symmetric ones give a 3D cone congruent to C. | LM | Review notes only (`session-index.md:56`, `fork-inventory.md:21`) | C; L for the Bloch-form inequality (easy) | Imports self-dual-cone theory and the SL(2,C) action once "interior points are positive matrices" is supplied. No current v5 theorem needs it. |
| 3 | Real truncation is not completely positive | `L/quantum-4d-bridge.md:58-62` | Dropping the imaginary coherence works for one cell and fails for pairs (it acts as a transpose). | LM (`Folds.lean`) | No | O | Stops a repeat if row 1 is adopted: a real 3D chart cannot serve composite cells. |
| 4 | 45° is forced | `L/symmetry-and-geometry.md:21-33,41`; `K/Mathlib/ObeliskMathlib/FortyFive.lean:187-200,327,430,662` | In the family of straight cones of slope m, each of these holds iff m=1: equal arms for every cell, the mirror being a meridional isometry, cone self-duality, the derived cell domain equalling the canonical one, equal-speed signals arriving together. | LM, ordered-field algebra only | Forward direction only (`v5/Obelisk/Geometry.lean:51,73`) | L (moderate; add a slope-m host, division by an inverse hypothesis) | Answers `first-open-question.md` §4 with a converse. The travel-time form depends on the clock choice. |
| 5 | Incidence / affine / metric hierarchy | `L/symmetry-and-geometry.md:23-27` | Any decreasing wall profile gives the pair bijection and an involution; straight walls are exactly the area-preserving ones; 45° is exactly the isometric one. | H (levels 1–2), LM (level 3) | Partly; `Hierarchy.lean` layers by table/mirror/weight, not wall shape | L level 1 (easy), R level 2 | Says which v5 theorems survive a curved or tilted wall. v5 lacks that rival axis. |
| 6 | Dual-norm gauge | `L/symmetry-and-geometry.md:48-53` | C is the upper half of the unit ball of N = r+\|h\|; departure is N−1; the derived cylinder is the upper half of the dual ball max(r,\|h\|). | H; slice version LM (`FortyFive.lean:541-581`) | No | L (easy to moderate) | Gives the derived outer wall a structural reason: cylinder and cone are polar duals. Imports convex duality. |
| 7 | Departure law under volume | `L/symmetry-and-geometry.md:37`; `L/material-constitutive-obstructions.md:30` | dV/dd = π(1−d²); volumes 1:2:3; tip-cap volumes. | H (I rechecked dV/dd) | Volumes only (`v5/README.md:40`) | A, or one README line | Small. The departure density (3/2)(1−d²) is new to v5. |
| 8 | Centroid and height-profile KL line | `L/symmetry-and-geometry.md:42`; `L/reflected-midpoint-identity.md:18` | Exterior centroid h=7/12; KL = 5−7 log 2. | Wrong as written (§5) | No | X | Do not carry. The centroid is 5/8. |
| 9 | Exponential law and the price of the mirror | `R/20261203-research-record.md:31`; `L/quantum-4d-bridge.md:33-36` | Under uniform exterior volume (1−h)/r is uniform, so its negative log is Exp(1) and the interior partner's is Exp(2). For any μ, D(Φ*μ‖q_I) = D(μ‖q_E) + E[log(r/D)] − log 2. | H + rational Lean pieces + Monte Carlo (per the v3 note) | Partly (`v5/reviews/2026-12-04/README.md:17`) | A + C | The one information law that follows from the primitives plus a measure. Depends on the reference measure, which is open. |
| 10 | Contraction algebra and scale coordinate | `L/setpoint-coherence-ledger.md:50-55`; `L/l2-l3-realization-audit.md:149-153`; `K/Canon/Obelisk/Contraction.lean:56-75,175` | Contractions compose multiplicatively, send cells to cells, scale departure by c and fix r/D; −log(1−h) is the additive coordinate. | LC for the algebra; H for log uniqueness | `contract` appears only inside one obstruction (`v5/Obelisk/Obstructions.lean:266-299`) | L (verbatim, easy); log part M | r/D is the contraction invariant behind rows 9, 14, 15, 24. |
| 11 | Fibre criterion (R1) | `L/shannon-binding-and-interior-obstruction.md:34` | A target is recoverable from a reading iff it is constant on the reading's fibres; linearly, ker K ⊆ ker L. | H | Instances only (`SetpointSignal.lean:105,121`; `MirrorQuotient.lean:41`) | L (about ten lines) | The general form of every v5 tie and obstruction. |
| 12 | Opposite interior gradients (R2) | same file `:36-50` | An explicit polynomial perturbation leaves the exterior, C¹ surface data and every slice mass unchanged while flipping an interior gradient. | H + v3 exact-rational checker; I rechecked the derivative 0.021504 and the zero slice integral | Hyperlink only (`first-open-question.md:21`; `OPEN.md:75`) | L or A | One of v5's seven ruled-out items; all-polynomial, so the cheapest to raise to Lean core. |
| 13 | Parity blindness and non-gluing (R3, R4) | same file `:52-54` | Parity is invisible to every proper marginal; consistent pairwise tables can have no joint law. | H (standard) | No | O; L trivial at three variables | Bounds what any two-endpoint table can hold once three cells interact. Vorob'ev's acyclic-gluing theorem is the free result. |
| 14 | Scale-invariant fields (S1, S4) | same file `:68,71` | A contraction-invariant field with an apex limit is constant; otherwise it is a ray field with gradient ~1/D; lateral-surface data never fix the rays inside. | H | No (S2 is held) | O / C | Constrains the open interior profile and what the surface can tell. S4 uses log-depth as semigroup time, a clock choice. |
| 15 | Self-similar reference measures (S3) | same file `:70` | Conditional self-similarity forces P(D≤c)=c^a; Euclidean volume is a=3 with a uniform ray law. | H | No | C | Shows the volume measure is one member of a family; names the choice row 9 rests on. |
| 16 | One-bit setpoint ledger | `L/setpoint-coherence-ledger.md:27-41` | Under row 1, one bit splits into what survives dephasing (radial setpoint), relative entropy of coherence, and mixedness; the vertical setpoint encodes purity, which no single-copy linear reading returns. | H; the sum is a telescoping identity | No | C | A formal reading of what each setpoint returns. Borrows the established coherence measure and the Helstrom bound. |
| 17 | Two-cell ZZ "conservation law" | same file `:43-48` | Coherence trades against entanglement under a diagonal gate. | N; statement not precise | No | R | Restate before use. |
| 18 | Reflected midpoint | `L/reflected-midpoint-identity.md:24-59,68-72` | A weighted cell and its partner have their centre on Γ iff the weights are equal; coherence does not enter. | H | Partly (`Geometry.lean:69`) | L (one-liner) | First statement tying a weight on the two fields to the surface. |
| 19 | Norm-preserving mirror and four channels | `L/symmetry-and-geometry.md:55-59`; `L/symmetry-correspondence.md:36-45` | √(D/r)·f∘Φ preserves square integrals; mirror and half-turn give four orthogonal channels; a mirror-odd field vanishes on Γ, so any surface-value readout misses it, and it stays missed under a generator that commutes with the projector. | LM (`MirrorMeasure`, `FourChannels`, `GapSelection`) | Negative half only (`first-open-question.md:19`) | L for projector algebra, surface vanishing, discrete "stays hidden"; M for the integral; A for a finite analogue | Bears directly on how the two fields touch at the surface. |
| 20 | Mirror on one-sided modes | `L/symmetry-correspondence.md:66-74` | A model whose modes live only on C has no mirror operator; the compression is zero. | H + N | v5 arena hosts are already two-sided | O (one line) | Prevents rebuilding v3's one-sided realization. |
| 21 | Footprint Hilbert structure | `L/hilbert-space-and-cell-configuration.md:24-45,67-100` | Address, profile, coefficient and population are four objects; ⟨Bc,Bd⟩ = ⟨c,Gd⟩; decoding and native readout differ. | LM (`HilbertStructure.lean`) | One line (`research-map.md:11`) | C; theorems M | Needs a declared profile family and reference measure, both open. Polar decomposition then gives the paired sector free. |
| 22 | The "45° in Hilbert space" | same file `:104-114` | Any equal-norm isometric pairing sits at 45° to both sectors; it is not a consequence of the cone. | LM | No | O | Prevents a false cone-specific claim. |
| 23 | Soft-prior bias–variance law; pipeline | same file `:118-195` | Shrinkage risk formula; geometry fixes the cell-to-setpoint map but not cell count, spacing or widths. | LM / AS | No | X (statistics), R (dependency table) | No primitive rests on it. |
| 24 | Two inside depths | `L/l2-l3-realization-audit.md:149-167` | δ = 1−h−r scales with contraction; λ = log((1−h)/r) is invariant; they are different measurements. | H (algebra) | No | L for the identities; choice needs Will | Row 9 is a law about λ. |
| 25 | Energy floor near the surface | `L/l2-l3-activation-and-departure.md:26-28` | A mode pinned at both setpoints costs gradient energy ≥ π²/(2d²); native profiles grow like 12/d². | H (Poincaré; I rechecked the constant) + N | No | C | A candidate link from departure to energy; depends on profile and energy choice. |
| 26 | Surface is a null set; zero field is not no state | `L/l2-l3-realization-audit.md:177-189` | An L² field confined to Γ has zero norm; a memory variable can differ when the field is empty. | H + tests | Second half held in another form (`SetpointSignal.lean:53`) | O | Bears on v5's surface-convention dependence (`OPEN.md:52`). |
| 27 | Engine contract (port basis, transfer guard, force split) | same file `:77-143,206-236` | Rules for the v3 memory engine. | N (23 tests) | No | X | Implementation contract, not primitive mathematics. |
| 28 | Apex obstructions | `L/material-constitutive-obstructions.md:36-42,79-85` | A value prescribed at a point has zero H¹ capacity in 3D; finite dissipation forbids a nonzero steady current into the tip. | H (standard; proofs given) | No; only the negative mode of the shelved operator (`first-open-question.md:24`) | O (M to formalize) | Why A cannot enter as a point value or a source, which motivates the shelved boundary-condition candidate. |
| 29 | Shrinkage is not compression; disks versus cone | same file `:44-66` | Smaller sections store unlimited noiseless information; with Lipschitz gain and fixed noise information falls as D²; the full cone does not inherit disk relaxation times. | H | No | O / R | Guards against reading height as information or as a clock. |
| 30 | Sufficiency towers, Poisson nuisance bits, distinguished heights | same file `:21-34,68-77` | Possibility constructions; no height is distinguished across criteria. | H | No | R | Imports structure outside the primitives. |
| 31 | Berry curvature on the outer wall | `R/20261203-obelisk-gwt-pure-theory.md:80-90`; `R/20261203-graph-wall-tome.md:54-77` | Under row 1 at r=1, Berry curvature is −½ dh∧dθ, uniform in height and angle; one turn at height h gives phase −πh; the N-point product has a closed form. | H + N | No | C; A at N=4 | Needs row 1 and a chosen orientation; winding alone does not predict the phase. |
| 32 | Three rings with one overlap matrix | `R/20261203-obelisk-gwt-pure-theory.md:13-35,56-74`; `R/20261203-graph-wall-tome.md:15,20,120`; `K/Mathlib/ObeliskMathlib/ChiralScattering.lean` | Footprints vI+uU, uI+vU, uI+vU† share B†B and have windings 0, +1, −1; band holonomy sees parity, a port reflection sees sign; index T−m is rank–nullity. | LM for overlap and index; H + N for holonomy | One line (`research-map.md:17`) | L at symbol level + C for the ring model | The phase analogue of v5's endpoint-totals kernel: a named blind instrument and a named informative one. |
| 33 | Dirac limit and link phases | `R/20261203-obelisk-gwt-pure-theory.md:21-54` | Near the gap closing the two-field ring obeys a 1+1 Dirac equation with mass set by the footprint difference; link phases shift momentum. | H + N table | One line | C / R | Depends on first-order unitary evolution and an angular orientation, both open. |
| 34 | Native real footprints carry no phase | `R/20261203-obelisk-gwt-pure-theory.md:92` | Real nonnegative profiles have zero Berry curvature; their metric is a quarter of Fisher information. | H | No | O / C | Constrains the open interior profile: any phase must come from the map or transport. |
| 35 | Surface-code lens | `L/bit-fold-surface-code.md:15-49` | The planar code on an L×L grid has k=1, d=L (checked for L=2..5); the "fold across Γ" link is asserted. | EX for the code; AS for the tie | No | R | The lattice is imposed on a square while the cell domain is a triangle. |
| 36 | Context routing; Petz boundaries | `L/context-routing-and-validation.md:20-32`; `L/diffusion-metrics-and-boundaries.md:21-32` | The fold loses one inside/outside bit that swap-invariant queries cannot recover; boundary reachability depends on generator and reference measure. | H / literature | Fold bit held as pooled blindness | X (routing), R (Petz) | The routing lens itself says nothing is cone-specific. |
| 37 | Cylinder transplant of overlaps | `R/20261203-research-record.md:35` | Overlap data for product modes can always be reproduced on a cylinder; geometry enters through gradients. | LM (`GramChart.lean`) | Finite analogues (matched-cylinder ties) | O | The general theorem behind v5's finite ties. Outside my files. |
| 38 | Ordered-cell information | `R/20261203-research-record.md:29` | Each interval between two setpoints carries the conditional information between its endpoints given what lies between; the weights sum to total dependence. | H + LM telescoping (`ShannonCells.lean`) | No; `arena/interval_read.py` is the mass analogue | L + C | An information reading of a cell as an interval. Outside my files. |
| 39 | Empirical record | `R/20261203-research-record.md:51-58` | No held-out win over matched rivals on four primary comparisons; a scoped encoder gain of 56.5% versus 51.8%. | Saved results | No | O (one paragraph) | Keeps old negatives from being rerun. |
| 40 | Acquisition thresholds; L1/L2/L3/D | `R/20261203-research-record.md:21,39-41` | Sharp overhead 1+η² up to 2√2 and later certificates; dynamism D = L2(1−L3). | LM + certificates; canon | No | Needs Will | Neither touches the four primitives. |
| 41 | Viewer holonomy defect, Gödel exercise, Portal corrections, v4 | `R/20261203-graph-wall-tome.md:24,79-81` | A rank-two routine fails a gauge check; the rest is commentary. | N | No | X | Not v5 mathematics. |

## 3. Carry first

1. **Qubit chart (row 1).** Without it v5 has no stated candidate for what the two setpoints read, and rows 2, 3, 16, 31 have nothing to stand on. It is already Lean core in v3.
2. **45° is forced (rows 4, 5).** Without the converse, v5 can only say the 45° cone has equal arms, not that anything selects 45°.
3. **Norm-preserving mirror and surface blindness (row 19).** Without it v5 cannot say which copy across the mirror keeps the norm, or that a surface-value readout misses every mirror-odd part.
4. **Apex obstructions (row 28).** Without them nothing in v5 says why A cannot act as a point value or a current source.
5. **R2 and the fibre criterion (rows 11, 12).** Without them one ruled-out item stays a hyperlink at hand-proof grade and the common form of every tie is unstated.
6. **Contraction algebra, exponential law, two depths (rows 9, 10, 24).** Without them the only information law from primitives plus a measure sits in a review folder with its invariant r/D unnamed.
7. **Dual-norm gauge (row 6).** Without it the derived outer wall is a case analysis with no structural reason.
8. **Three rings (row 32).** Without it v5's list of blind instruments stops at endpoint totals.
9. **Profile constraints (rows 25, 26, 34).** Without them the open interior profile has no recorded limits.

## 4. Needs Will

- Whether the qubit chart is carried as a named candidate binding (v3 kept it out of canon, R-030).
- Which inside depth is "departure": straight-line δ or log-ratio λ (v3's D3, never ruled).
- What weight a zero-departure cell carries: full, half, or none (v3's D4; v5 results change with it).
- Whether uniform Euclidean volume is the declared reference measure for information laws.
- Whether a slope-m family of cones may enter v5 Lean as a rival host next to the primitives.
- Whether L1/L2/L3/D enter v5 at all.
- Whether the acquisition threshold theorems count as Obelisk's load-bearing mathematics.
- Whether an angular orientation may be declared; rows 31–33 need one and primitive 2 gives none.

## 5. Contradictions with v5

1. **Exterior centroid.**
   - v3 (`L/symmetry-and-geometry.md:42`): "the exterior cell domain `E` has axial centroid `h = 7/12`".
   - v5 (`README.md:40`): "the solid cone has volume $\operatorname{vol}(C)=\pi/3$ and the exterior cell domain has volume $\operatorname{vol}(E)=2\pi/3$".
   - With the cone centroid at 1/4 and the cylinder's at 1/2, v5's volumes force 5/8; exact integration confirms 5/8.
   - The same v3 line writes the exterior profile as "q(h) = 3(1 − h²)/2", which is the profile in depth, not height. Its 5 − 7 log 2 is correct only for that mixed pair.
2. **Radial setpoint coordinates.**
   - v3 (`L/hilbert-space-and-cell-configuration.md:170`): "radial $P_r = (D, \theta, D)$".
   - v5 (`README.md:26`): "This gives $P_r=(1-h,\theta,h)$".
   - The v3 third slot is a depth in a height position.
3. **Zero-departure cells (a tension, since v5 leaves the profile open).**
   - v3 (`L/l2-l3-activation-and-departure.md:26`): "a `d = 0` cell has a zero column outside `supp(G)`".
   - v5 (`README.md:13`): "A projection can have zero length"; `OPEN.md:44` gives such cells half weight and reports that the verdict flips with that weight.
4. **Status labels.**
   - v3 (`L/quantum-4d-bridge.md:13-14`) lists `45deg-non-advantage-without-dynamics` under `breaks_ceilings`.
   - v5 (`research-map.md:18`): "An identification of coordinates or of one reading is insufficient to select dynamics."
   - The lens body supports v5's sentence, not its own label.

Unreviewed and from memory, not from the files:
- Row 35 may connect to the folded-surface-code and colour-code literature.
- In row 31, height is the moment map of rotation (Archimedes' hat-box).
- The symbol-level port in row 32 is my suggestion, not something v3 states.
