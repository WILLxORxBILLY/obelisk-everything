# Audit of v3 `theory/dynamics/`, `DEAD_ENDS.md`, `measurement-candidates.md` against v5

Source paths are under `/Users/will/Developer/obelisk-v3/theory/`; `d/` means `dynamics/`. v5 paths are under `/Users/will/Developer/obelisk-v5/`. All 33 notes were read in working copy. Three have uncommitted edits: `conditional-relationship-memory`, `operable-dynamism-loop`, `port-supported-finite-model`.

Evidence grades: LC = Lean core, LM = Lean with Mathlib, H = hand proof, E = exact computation, N = numerical, A = assertion, W = Will's ruling.

## 1. What this body is, and how much v5 holds

- These notes are v3's candidate answers to v5's first open question.
- Almost all of them make the same three choices:
  - **Clock:** a first-order stage parameter τ, either unitary `e^{−iτH}` or dissipative relaxation.
  - **Contact:** a reciprocal footprint operator `B` between exterior cell amplitudes and one interior field, with return `B†`.
  - **Readout:** a port amplitude (homodyne) or a cell Born effect.
- No note gives the exterior its own field law on E. v3's dynamics has one spatial field plus cell amplitudes (`d/apex-reference-extension.md:146`, `d/geometric-mirror-obstruction.md:22`).
- v5 holds four notes by commit link in `first-open-question.md`: collision/return, equal equilibrium, reciprocal coupling, negative mode. `research-map.md` adds three as leads.
- v5's arena already computes with the native lobe profile, the `√G` bridge and the apex extension, without stating them as declared candidates.
- v5 holds none of:
  - the apex-protection and apex-blindness results;
  - the cylinder-transplant theorems;
  - the linear memory theory (Schur stiffness, kernel, sum rule);
  - the reflection-memory rank theorem;
  - the geometric facts `ΦT_c = T_cΦ` and "branch odds = r/(1−h)".
- About a third of the body is engine or application work on specific fixtures and should stay behind.

## 2. Table

| # | Item | Source | What it states | Evidence | In v5? | Code | Why it bears load / which choice it fixes |
|---|---|---|---|---|---|---|---|
| 1 | Swap commutes with apex contraction | `d/mediated-relations-and-reflection-memory.md:330`, `:500` | With s = −log(1−h) and ℓ = log(r/(1−h)), contraction shifts s only and the swap flips ℓ only, so ΦT_c = T_cΦ. | LM (`swap_contract_comm`); pure ring algebra | No. Both maps exist (`Obelisk/Geometry.lean:23`, `Obstructions.lean:266`) | L, one line | Separates v5's two symmetries; rows 2 and 10 are stated in it. No open choice. |
| 2 | Branch log-odds = ℓ | `d/branch-log-odds.md:28`, `:50` | Given only the folded address, cylindrical volume puts odds r/(1−h) on the exterior branch; every swap-symmetric measure gives even odds; contraction changes neither. | H (two lines) | Partly: `ring_partner_weight`, `Obstructions.lean:92` | L easy (u/(u+v) over Rat) | Names the one scale-invariant number the ring weight adds to a mirror pair. No open choice. |
| 3 | Three typed uses of the swap | `d/typed-geometry-maps.md:28–42`; `d/smooth-profiles-and-paired-code-interface.md:163` | Copying a value, pushing a density (factor r/D) and inferring are different maps; the norm-preserving copy `√(D/r)` sends a constant to infinite gradient energy at the apex. | H; LM (`FourChannels`) | Partly: `first-open-question.md` §2 bullet 2 | C + O | Contact = mirror transfer, in three inequivalent versions; v5's mirror edge is one. |
| 4 | Equal arms iff slope 1 | `d/typed-geometry-maps.md:72–80` | On r = κD the arms are r−κD and r/κ−D, equal for every cell only at κ = 1; ratio preservation holds at every slope. | H | No (v5 proves equality at 45°, not the converse) | L easy | Answers "what does 45° add" against the §4 rival. |
| 5 | Geometry does not force memory | `d/mediated-relations…:338`, `:511`, `:521–535` | A memoryless site-wise relaxation obeys every symmetry; equivariant averaging discards modes; endpoint-only composition is a flat cocycle; positive KL under Φ (1−log 2, log 2−½) is reference mismatch. | H; cocycle and fibre bound LM | No | O; cocycle flatness L easy | Stops "the mirror implies memory or loss" recurring. |
| 6 | Apex extension X1–X3 | `d/apex-reference-extension.md:57–73` | The Neumann Laplacian has exactly one free real parameter α at the apex (u ≈ q/(Ωρ)+p, p = αq), with a bounded closed form once 1/ρ is admitted. | H from standard theorems; N to 1e-6 | Partly: `candidates/two-setpoint/results.md`, by link | C | Interior carries a scalar with gradient energy; contact sealed; clock free. The only candidate where primitive 1 is a datum of the dynamics. |
| 7 | One negative mode X4 | `d/apex-reference-extension.md:75` | Finite α gives exactly one negative eigenvalue; α = ∞ gives none. | H + N | Yes: `first-open-question.md` §2; `candidates/two-setpoint/fixed-mode.md` | — | See §5. |
| 8 | Reference protection X5 | `d/apex-reference-extension.md:98–107` | No bounded internal term changes α; imitating a shift needs norm 1/s_m → ∞ under refinement; adding the finite-energy form back erases the extension. | H; N | No | C, attached to 6 | Makes "nothing inside alters A" a theorem of the candidate. |
| 9 | Finite-energy apex blindness | `d/apex-reference-extension.md:113`; `DEAD_ENDS.md:41` | A point has zero capacity in 3D, so every finite-energy construction (cells, lattice, Galerkin span) runs α = ∞ and carries no apex datum. | H | No | O | My inference: every v5 lattice and heat host is this case; only `two-setpoint` varies A. |
| 10 | Scale covariance | `d/scale-covariance-of-the-apex-response.md:31`, `:57`, `:96` | Contraction by c is a unitary equivalence only with α ↦ α/c, time ×c², damping ×c⁻²; fixed points are α = 0 and ∞. | H; N to 1e-8 and 1e-13 | No | C, attached to 6 | How the fixed reference transforms under T_c. |
| 11 | Exterior apex channel; resolution finding | `d/apex-reference-extension.md:146`, `:182`, `:226` | If the exterior is a field, its apex channel is also one-parameter and joint conditions form U(2); cell spans miss 35–58% of intensity. | A; N | No | R | The only v3 statement on two fields touching at A. |
| 12 | Native lobe profile and peak rule | `d/native-cell-profiles.md:30–46`; `canon/rulings.jsonl` R-034 | Each cell has a piecewise-linear density with equal peaks at P_r and P_v, zero along the axle, reach d/√2, no free parameter. | W (peaks) + declared model | Partly: `arena/profile_energy/README.md`, `arena/shared_setpoint/README.md` | C; needs Will | Fixes profile shape; v5 already computes with it. |
| 13 | N1: cone angle and stiffness | `d/native-cell-profiles.md:58` | Same cells on any cone angle have identical overlaps; stiffness = A_D + (A_r+A_θ)/k². | H; N to 2e-15 | Partly: `profile_energy` (diagonals, exact rationals) | A | Where slope can enter once overlaps tie. |
| 14 | Cylinder-transplant equivalence | `d/coherent-polar-bridge.md:158`; `d/density-pyramid-cylinder-audit.md:45–71`; `d/native-cell-profiles.md:66`; `DEAD_ENDS.md:34` | A cylinder carrying the same cells reproduces the cone's overlap matrix exactly when profiles factor as depth × angle × relative radius; partner-anchored profiles tie after one power-law height map. | Thm 7–8 LM (`GramChart.lean`); N2 H; Prop 9 N | Partly: `MatchedCylinder` controls | O (M for 7–8) | No overlap-only reading can be cone-specific. |
| 15 | Metric budget | `d/density-pyramid-cylinder-audit.md:105–118` | On Γ, ds² = 2dD² + D²dθ²; angular detail obeys mass(D ≤ δ) ≤ δ²E/k²; a fixed gradient budget selects m ∝ D on the cone and constant on the cylinder. | Apex bound H; rest leading-order + N | No | R | The one place v3 found the taper doing work. |
| 16 | Coalescence and admissibility | `d/native-cell-profiles.md:46`, `:74`; `d/smooth-profiles…:66` | As d → 0 normalized stiffness grows like 12/d² with no limit; the lobe family builds only r ≤ 2(1−h), exactly half of E by volume. | H sketch; N | Partly: `profile_energy` notes the bound | C | The smooth Cartesian family (`d/smooth-profiles…:52`) is the declared alternative. |
| 17 | Polar bridge | `d/coherent-polar-bridge.md:27–93` | B = Q√G; paired states (Qz, z)/√2 stay paired and reduce to `e^{−iτ√G}`; pairing defect ‖x−Qa‖² = 1−C. | LM (`PolarBridge.lean`) | Partly: `arena/shared_setpoint/README.md:32` | C (algebra M) | Contact = reciprocal footprint; clock = first-order unitary in a stage; exterior = amplitudes. |
| 18 | Collision-and-return example | `d/coherent-polar-bridge.md:97–111` | Two half-overlapping footprints give identical readings (1/6, 1/6, 1/6, 1/4, 1/4) at τ* and separate fully at 2τ*. | E | Partly: `snapshot_cannot_predict` cites it; not replayed | A | A second witness for a v5 Lean statement. |
| 19 | Any-generator pairing; roughness | `d/learned-hamiltonian-and-roughness.md:23`, `:37` | Pairing survives every Hermitian cell generator; interior gradient energy is a†(S⁻¹AS⁻¹)a. | LM | Partly: `shared_setpoint` uses it | C | Pairing does not select the clock. Rival-prior numbers withdrawn (`:21`). |
| 20 | Pairing-breaking and repairs | `d/coherent-polar-bridge.md:79`, `:128`; `d/smooth-profiles…:106–130` | Exterior-only updates leak out of the paired sector; mirrored updates, lifted instruments, a connection term and transfer-with-erasure keep it. | LM (pointwise); N | No | C, attached to 17 | Readout side of row 17. |
| 21 | Reciprocal constraint field | `d/constraint-field.md:36–46`; `DEAD_ENDS.md:27`, `:54` | Cells re-emit mismatch through their own footprints; the fixed point is the Kalman posterior; a third overlapping footprint gives (3/7, −1/7) and a 1/28 variance drop. | E rational; 61 checks | No | A + O | Clock = first-order relaxation; contact = B/Bᵀ. Ceiling: the settled loop is ridge on G and tied flat kernels. |
| 22 | Reciprocal observer; sensor blindness | `d/reciprocal-observer.md:24–63`; `DEAD_ENDS.md:35` | A symmetry fixing every sensor hides its odd subspace forever; the fitted rotation sign is a convention. | LM; ranks certified | Partly (same shape as `symmetric_reading_mirror_exchange`) | O | Readout limit independent of clock. |
| 23 | Winding and taper seams | `d/topological-chiral-polarity.md:28–100` | Leaning footprints carry an integer winding invisible to overlaps; taper steps trap m₀−1 seam modes; exact apex-to-base zero mode. | LM + N | Lead only | R; Burgers sum and zero mode L easy | Needs an added footprint lean. |
| 24 | Mediated stiffness, kernel, sum rule (M1–M3) | `d/mediated-relations…:67–93` | Eliminating a reciprocally coupled linear interior leaves stiffness F − BH⁻¹Bᵀ, kernel `Be^{−Ht}Bᵀ` plus an initial-interior term, and ∫kernel = the stiffness correction. | H; E | Partly: `research-map.md`; Cayley lemmas in `SetpointSignal.lean` | C + A | Contact = reciprocal quadratic energy; clock = first-order gradient. Continuous counterpart of the write/reset arena. |
| 25 | Collocated write/read (M4–M5) | `d/mediated-relations…:107–119` | A hold-and-release write shows in the matching exterior response iff Bᵀv ≠ 0, and rises monotonically to the static correction. | H | No | C | Under reciprocal contact, what a cell writes through its setpoints it can read there. |
| 26 | Statics do not fix memory (M6–M7) | `d/mediated-relations…:125–141`; `d/stationary-identifiability-and-loop-sign.md:101` | One equilibrium law fits any number of memory modes; a Hankel rank of hold-time differences counts them (1 vs 3). | H; E | Partly: §3 cites the equal-equilibrium result | A + O | A protocol for the clock question. |
| 27 | Adaptive mediated potential (A1–A4, M8) | `d/mediated-relations…:153–221`, `:578` | Holding q₁ = q₂ past a threshold time flips a bistable hidden coordinate; after exact return the cross-response sign is reversed. | H; N | No | C | Contact stores a quantity. The note says it is not derived from the cone (`:225`). |
| 28 | Reflection memory R1–R3 | `d/mediated-relations…:366–479` | If one involution acts out and back with no reset and its visible block is Q, exactly rank(I−Q²) hidden coordinates are needed; write–return–read sees (I−Q²)x. | H; E; R1 is LM in working copy (`lean/Mathlib/ObeliskMathlib/TheoremR1AndAdjoint.lean:25`, `:63`); the note's table still says no | No | M (rank); L (2×2 block); A (`:483`) | The only theorem that turns the mirror into a memory count. |
| 29 | What returns, what remembers | `d/mediated-relations…:550`, `:767` | Full exterior return forces interior return in the paired code; preparations exchanged by a symmetry of every permitted operation give identical transcripts under any adaptive policy. | H | Partly: `SetpointSignal.lean:25`, `:53` | L easy | Extends v5's reset theorem to adaptive policies. |
| 30 | Coactivity write (N1, L1, S1) | `d/mediated-relations…:644–765` | A relationship memory driven by Re(b_e†Rb_f) is silent when either port is silent; separate populations cannot read the stored sign. | H + tests | No | C | Readout = phase-referenced port amplitude. |
| 31 | Conditional and noisy memory | `d/conditional-relationship-memory.md:48`, `:90`; `d/noisy-memory-contract.md:98`, `:159` | A three-edge term shifts one stored relation by the other two; pair intensities tie (17/16) while triples differ (39/32 vs 37/32); centred equilibria can be unstable. | H; E; certified counts | No | R; A for the two matrices | Rests on row 30. Fixture read counts: X. |
| 32 | Coherent-mixture state and port | `d/coherent-mixture-field-architecture.md:59–132` | State = mean plus full covariance; a weak tap conditions exactly; a port with zero activity is untouched without any gate. | LM (23 theorems) + H | No | C | Readout = quadrature at a port with a vacuum floor. |
| 33 | Readout ceilings | `d/non-gaussian-coherent-mixtures-and-active-ports.md:185`, `:244`, `:279`; `DEAD_ENDS.md:37–42` | Parity-commuting measurements miss π-rotated pairs; Gaussian covariance designs gain nothing from adaptivity; a co-moving readout cancels the generator. | LM (finite identities) + H | No | O | Bears on the readout choice. |
| 34 | Loop sign and stationarity | `d/stationary-identifiability…:26–149`; `d/order3-contextuality-holonomy.md:26` | Pairwise sign-odds give a loop sign by precision inversion under one Gaussian law; a hidden site can reverse it; τC⁻¹ = K iff [H, K⁻¹] = 0. | H; LM; E | Partly (order-2 analogue in `Pairs.lean`) | O | Not cone-specific. |
| 35 | Trace holonomy, release, hysteresis | `d/trace-holonomy-and-linear-release.md:17`, `:28`; `d/hysteresis-and-adaptation-tests.md:32` | A closed excursion shifts a trace by enclosed area; release sees a write iff it lies outside an unobservable subspace. | Conditional H | No | R | Alternative memory laws. |
| 36 | Diffusion at the apex | `d/petz-feller-boundary.md:189`, `:139` | Finite total dissipation forces zero net flux into the apex. | H | No | O; the r ≥ 1 theorem is X (v5 derives r ≤ 1) | Constrains a diffusion clock at A. |
| 37 | Mirror on interior-only modes | `d/geometric-mirror-obstruction.md:22` | With only the interior represented, no mirror operator exists on the mode space. | Argument + N | No | O | A law using Φ as a symmetry must represent both sides. |
| 38 | Measurement readings | `measurement-candidates.md:58`, `:91`, `:97`, `:121`; `d/operable-dynamism-loop.md:22` | Adopted L2, L3 and D = L2(1−L3); π/3 cancels in gap differences; each sector of a paired state carries η/2. | W; LM; H | No | Needs Will; O | v5 has no L1–L3. |
| 39 | Engine and application notes | `d/port-supported-finite-model.md`, `d/referential-computation-and-a-meaning.md`, `d/referential-continuation.md`, `d/quantum-ontology-dictionary.md`, `d/gaussian-zx-dpl-value-stack.md`, `d/coactivity-acquisition.md`, `d/fringe-backflow-witness.md`, `d/pre-benchmark-engineering-spec.md`, `d/minimum-predictive-dimension-ssep.md` | Fixture certificates, a compiled comparator, document routing, estimator design, a predictive-dimension law for exclusion processes. | Mixed | No | X; R for the SSEP note | They depend on the whole adopted engine or are not about the cone. |

## Dead ends, with the reason each died

Registry rows (`DEAD_ENDS.md:25–49`):
- **1-bit projection:** not completely positive; fails Bell tests.
- **Order-3 non-pairwise:** pairwise marginals have a kernel (parity).
- **Static write-once cone:** leaves no trace of a zero observation.
- **45° without dynamics:** equal arms give no advantage; flat angular-width cells have a cylinder's overlaps.
- **Hand-tuned coordinates:** 25+ null runs.
- **Unpaired time drift:** exterior-only evolution breaks pairing.
- **Arc averaging:** kills harmonics with mα ∈ πℤ.
- **Exact-moment MaxEnt:** blows up as 1/λ_min.
- **Single-relay scoring:** punishes entanglement because marginals look mixed.
- **Cylinder transplant:** row 14.
- **Fixed-sensor symmetry:** row 22.
- **Unactivated cells writing:** Will's ruling R-026.
- **Gaussian-prior parity, phase-insensitive parity, fixed-alphabet energy, open-loop Gaussian design:** row 33.
- **Apex blindness:** row 9.
- **Co-moving readout:** cancels the generator.
- **Equal-time and vacuum-qubit sign blindness:** a settled reading is even in the sign.
- **Gibbs inverse:** fails unless [H, K⁻¹] = 0.
- **Rank 62→60 mean tube:** the scalar budget exceeds tolerance (fixture only).
- **Missing-observation theorems:** do not use 45°.
- **Ray-key routing:** tied the plain ratio.
- **Quasi-Riemann and exact-overlap theorems:** do not transfer, because the maps are not contractions.

Five empirical ceilings (`:53–57`):
- 2D meridional runs tie a flat triangle.
- Settled linear-Gaussian loops equal Kalman.
- Static pair banks need Ω(n) queries.
- A cone cache adds overhead in a single-agent harness.
- Single-site intensity erases phase.

Nine v1 dead ends (`:61–69`):
- Amounts alone cannot make coherence (linear + positive + diagonal forces diagonal).
- Folding breaks Markov closure unless the kernel is invariant (v5 holds this as `port_respects_of_kernel`).
- Conservation does not fix boundary dynamics.
- Hidden memory is not hysteresis.
- Slanted-wall "memory" was the reflection rule.
- Closure was conflated with forecasting.
- Mori–Zwanzig was rediscovered under new names.
- Exclusion-walker bounds fail under asymmetry.
- Persistence barcodes are blind to 45°.

## 3. Carry first

1. **Rows 8–9.** Without them v5 cannot say whether any arena host involves primitive 1, and "A is fixed from outside" has no theorem.
2. **Row 14.** Without it v5 keeps rediscovering, one control at a time, that overlap-only readings tie a cylinder.
3. **Rows 24–25.** The write/reset arena has finite-lattice numbers but no continuous law for what a reciprocal contact stores and returns.
4. **Row 28.** "How much must be hidden if the mirror acts both ways" is otherwise unanswerable.
5. **Rows 1–2.** Two short Lean core theorems; without them v5 lacks the coordinates in which its two symmetries separate.
6. **Row 10.** v5's contraction obstruction covers mass distributions only, not the reference parameter.
7. **Rows 17 and 19.** `arena/shared_setpoint` uses this contact and clock without declaring them.
8. **Row 21.** The dissipative contact candidate has an exact rational certificate and a known ceiling; v5 has neither.
9. **Rows 3–5.** They block three recurring misreadings: copy vs push, 45° vs ratio, mirror implies memory.

## 4. Needs Will

- **R-034:** are peaks at P_r and P_v binding in v5, or one candidate profile?
- **R-038:** is the apex parameter α the meaning of primitive 1, or a shelved candidate?
- **R-025, R-026, R-037:** are footprint feedback, "only activated cells write" and state-derived activation v5 commitments on contact and readout?
- **R-032 (supersedes R-029):** may the clock be indexed to classical time?
- **Exterior:** a field on E, or cell amplitudes as in all v3 dynamics?
- **Normalization (pending in `OPEN.md`):** v3 used unit norm per cell (`d/native-cell-profiles.md:30`, with R-033's "a cell is a probability density gradient") and also unit norm per boundary area (`d/constraint-field.md:25`).
- **L1, L2, L3, D (R-040 to R-046):** in v5 or out?

## 5. Conflicts with v5

No mathematical contradiction found. There are three conflicts of status.

1. **The negative mode.** v5 `first-open-question.md` §2 lists it under "Ruled out": "The shelved model lets some heat or wave signals grow without bound." v3 `d/apex-reference-extension.md:107` says: "A negative eigenvalue of `H_α` is compatible with unitary evolution `e^{−iτH_α}`. If `H_α` enters a damping term, positivity must be argued separately." v3 adopted this operator under R-038. v5's own next sentence ("Unitary evolution preserves the norm") agrees, so what is ruled out is two clocks, not the operator.

2. **Profile shape.** v5 `arena/shared_setpoint/README.md:24`: "The v5 primitives alone specify neither the profiles nor the instrument." v3 R-034, an active ruling: "Place the two designated peaks of each native cell-associated interior density profile at \(P_r\) and \(P_v\), at the cell's azimuth."

3. **Clock.** v5 §3 keeps "height given a causal interpretation" among the options. v3 `d/mediated-relations…:41`: "Chronological time `t, T` is an added realization parameter and is never the log-scale `ℓ` or the height `h`." Separately, v3 is inconsistent with itself: `d/constraint-field.md:36` still cites R-029 ("NOT physical wall-clock time"), which `rulings.jsonl` marks superseded by R-032.

A nuance, not a conflict: v5 says "Nothing on the unmarked cone picks a direction around its axis." v3 `d/topological-chiral-polarity.md:42` gives a rotation-invariant handedness, but only after footprints are given a declared lean.
