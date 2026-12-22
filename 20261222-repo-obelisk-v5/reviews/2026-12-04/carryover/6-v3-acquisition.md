# Audit: v3 `theory/acquisition/` (88 notes) and its checkers, for v5

Read-only. I ran no scripts or builds. Evidence grades come from each note's own claim map and the checker files present. I read these proofs through: coactivity Theorems 1–3 and 5–7, middle-factor Prop. 1 and Thm 3, the sampling law, scale–location Props 1–2, and the orientation theorems. I did not re-derive the certificate-backed results.

## 1. What this body is

- **Three unequal parts.** About 70 notes are one programme: the price, in readings, of estimating one coupling from two Gaussian ports of a damped linear system. About 14 notes are information-theoretic results on ordered pair tables and angular cuts. Two notes are consequences of the cone's volume element.
- **The price programme is cone-free.** No `r`, `h`, `θ`, `Φ` or ring weight appears. Its objects are a Hermitian `H` of spectral diameter `2h`, orthonormal ports `e, f`, and the equation `(K_g+iH)C + C(K_g−iH) = 2k₀cI`. Its own setup says "The engine fixture of that section has distributed noise and lies outside this class."
- **Dependency tree.** The root is `coactivity-overhead-bound.md` (1,210 lines, Theorems 1–13 and 4–4l). Above it sit the floor (`negative-eigenvalue-floor.md`), the Riccati certificate (`unrestricted-threshold.md`), the ratio proof (`small-gap-ratio.md`), the ceiling (`full-pair-ceiling.md`), the onset notes, the η=3 certificates, and `probability-fold.md` / `temporal-fold.md`.
- **The witness campaign is a side branch.** Roughly 55 notes (`*-witness*`, `four-level-*`, `critical-*`) try to show that one prescribed vector `Xξ` also meets the floor. The floor is already proved twice by other vectors, and nothing outside `theory/acquisition/` cites the campaign except the index.
- **v5 holds almost none of it.** `research-map.md` links the gain theorem once. README §5 has the volume ratio 2 and factor `(1−h)/r`. `Obstructions.lean` has finite cousins of the angular and snapshot ceilings.
- **Preservation risk.** 24 of the notes and most `verify_critical_*.py` are untracked in v3; several end with "No commits or tags were created."

## 2. Table

Paths are relative to `/Users/will/Developer/obelisk-v3/theory/acquisition/`. "Mathlib Lean" means `lean/Mathlib/ObeliskMathlib/Acquisition.lean` or `ShannonCells.lean` (both `import Mathlib`; no `sorry` in `Acquisition.lean`).

| # | Item | Source:line | States | Evidence; what is open | Cone? | In v5? | Code | Why it bears load, or not |
|---|---|---|---|---|---|---|---|---|
| 1 | Exterior volume factorization, `ℓ ~ Exp(1)` | sampling-exponential-law.md:11 | `dV = r² dr dθ du` with `u=(1−h)/r` uniform and independent of `(r,θ)`, so `ℓ=log(r/(1−h))` is Exp(1). | Hand proof (I checked it); Mathlib Lean covers only three arithmetic identities. | Geometry, but by my hand check also true on the flat slice and at any opening angle. | Partly: README §5 has the factor and ratio 2. | P (prose), M for the measure statement | Coordinate in which v5's volume factor `x/y` is `e^{−ℓ}`. |
| 2 | Interior `Exp(2)`, reflection ratio `e^t/2`, KL `1−log 2` and `log 2−½`, Bayes 5/8 | same, §§2–3 | Mirror image of uniform exterior volume differs from uniform interior volume by exact constants. | Hand proof; float Monte Carlo test. | Ring-weight specific: the flat slice gives KL 0 (my check). | No | P / M | Turns v5's "copy across the mirror changes total squared strength" into one number separating ring-weighted from flat hosts. |
| 3 | Reflected pullback and four-term KL split | scale-location-information.md:27, :48 | `KL(Φ_*ν‖q_I) = KL(ν‖q_E) + E[ℓ] − log 2`; KL to `q_E` splits into scale mean, scale shape, location, dependence. | Hand proof; float quadrature check. | Uses row 1; the split is generic for product references. | No | M or C | Exact cost of moving any exterior law across `Φ`. Depends on adopting Euclidean volume as reference. |
| 4 | Marginal-blind scale–angle family | scale-location-information.md:80 | `1+ε(2u−1)cos θ` matches both marginals, has witness `ε/6`, and `±ε` share every scalar KL term. | Hand proof; quadrature. | Cone-free mechanism. | No (finite analogue in `Pairs.lean`) | R | Continuum twin of "totals hide pairing"; adds nothing v5 lacks. |
| 5 | D1 gain response | boundary-response-and-missing-observation.md:31 | A gain applied per endpoint before pooling gives `χ = diag(q)+J−2qqᵀ`, so `(q,χ)` recovers the pair table; reweighting after pooling does not. | Hand proof; float checker in `engine/checks_2031/`. | Cone-free (the note says a generic network matches it). | Link only; one worked example in `reviews/2026-12-04/original/codex/20261204-association-before-pooling.md`. | A, plus L (four-bin easy; general n moderate) | Sharpest existing answer to "what could a cell do to an intact pair", with its table rival attached. |
| 6 | Gain-orbit invariants, `rank χ = n−1−b` | same:36 | Which pair laws a gain protocol cannot separate. | Hand proof. | Cone-free | No | R | Follows row 5. |
| 7 | F1 empty-window recovery and its limits | same:52–66 | Sample bounds, optimal attenuation `min(1,4/A*)`, `Ω(A⁴/ε²)` lower bound, drift can imitate any `K`. | Hand proofs; partial checker. | Cone-free | No | R | Presupposes a Poisson/mask instrument v5 has not chosen. |
| 8 | Rival-discipline obstructions | boundary:66; rotating-polarity-staircase.md:72; entropy-binding-portfolio.md Prop. 9 | No mask-count reduction on a meridian; matched access simulates every cone strategy; an invertible chart changes no statistical limit. | Hand proofs (short). | About the cone, negatively. | Practised, not stated. | O | Theorem form of v5's "strongest rival" rule. |
| 9 | M1 fresh-query equivalence | boundary:72 | Fresh single cuts see only one-query laws; retained multi-cut access escapes. | Hand proof. | Cone-free | Partly (`endpoint_totals_cannot_predict`, `pooled_blind_*`) | O; L easy in finite form | Generalizes v5's pooled-blindness theorems to adaptive protocols. |
| 10 | Even-harmonic and antipodal blindness, M2 | orientation-design-invariance.md:80; rotating:36; boundary:74 | Half-circle cuts are blind to every nonzero even harmonic and to anything half-turn symmetric. | Hand proofs (I checked Thm 3–4); finite tests. | Cone-free (circle) | Partly (`reading_halfTurn`, `angle_is_inert`) | O; L easy (finite), M for Fourier | Natural companion to v5's half-turn obstruction. |
| 11 | Parseval identity and design classification | orientation:38, :53, :65 | Mean squared contrast equals `8/π² Σ_odd |μ̂(n)|²/n²`; rotation-invariant iff the design is uniform mod π. | Hand proof. | Cone-free | No | R | Needs an angular instrument v5 has not declared. |
| 12 | Staircase theorem; addressing versus parity | rotating:51 | Adaptive depth `log₂N` against nonadaptive `N/2`. | Hand proof. | Cone-free | No | R | Search-theory result; no v5 object uses it. |
| 13 | Cell measure `κ(i,j)` | complement-and-seams.md:37–48; shannon-seams-and-maxent-hierarchy.md:22–52 | Each ordered pair carries `I(U_i;U_j | between) ≥ 0`; cells sum to total correlation; `κ` is minus the mixed second difference of block entropy. | Hand proof; Mathlib Lean for the telescoping (`cells_from_zero`, `cells_in_window`, `four_window_blocks`); float check on 40 laws. | Cone-free (ordered list) | No; `arena/interval_read.py: recover` is the same second difference applied to band mass. | L for the algebra (easy with `sumTo`); C for the information reading | Gives every pair `x≤y` a nonnegative additive weight. |
| 14 | Truncation cost | shannon-seams:64 | KL lost by dropping context equals the sum of the discarded cells. | Hand proof. | Cone-free | No | R | Useful only after row 13. |
| 15 | Endpoint-restricted MaxEnt hierarchy | shannon-seams:92 | `I(A;B|M) = Σ κ_q` by order, including laws with zeros. | Hand proof. | Cone-free | No | R | |
| 16 | Pooled adaptive search | complement:48 | A dependent pair is found in `2⌈log₂ n⌉` pooled tests. | Hand proof. | Cone-free | No | R | |
| 17 | Complement acquisition (`D = ηI − T`) | complement:21; `engine/acquisition/` | Low-rank recovery in `O(rn)` reads. | Float tests plus hand bounds. | Cone-free | No | X | Algorithm with no v5 object. |
| 18 | Difference-set separation criterion | complement:35 | Injectivity mod `N` iff `(W−W)∩ker ⊆ N`. | Hand proof. | Cone-free | Yes in substance (`port_respects_of_kernel`) | X | Duplicate. |
| 19 | Entropy-binding portfolio | entropy-binding-portfolio.md | Entropies cannot see a sign (Prop. 2); indistinguishability bound `d(1−a)/2` (Prop. 7); seven more. | Hand proofs; ten finite witnesses with exact rational probabilities (float logs). | Cone-free | No | O for Props 2 and 7; X for the rest | |
| 20 | MaxEnt lineage | maxent-lineage.md | Maps v2 constructs to published statistics. | Literature map. | Cone-free | No | R | |
| 21 | Trends/Wikipedia atom; synchronized-cut checks | trends-wiki-compatibility.md; synchronized-cut-finite.md | Data-intake record; finite checks of row 10. | Process; exact finite. | — | No | X | Application; subsumed. |
| 22 | Two-mode exact law | coactivity-overhead-bound.md:58 | `𝓛 = ρ²φ(γ/ρ,μ)²`, worst case `1+η²` at `g=0`. | Hand proof; float check; Mathlib Lean scalars. | Cone-free | No | C | Base case of the price. |
| 23 | Threshold `2√2` | coactivity:104, :501 | A third mode beats the two-mode law exactly when `η > 2√2`. | Hand proof; float check at seven points. | Cone-free | No | C | Why the price is not `1+η²` everywhere. |
| 24 | Sharp small-gap theorem | small-gap-ratio.md:13; unrestricted-threshold.md:13 | Both overheads equal `1+η²` for `η ≤ 2√2` in every finite dimension. | Two independent hand proofs; Mathlib Lean for trace and scalar steps; review receipt PASS. | Cone-free | No | C / M | Headline theorem. |
| 25 | Negative-eigenvalue floor | negative-eigenvalue-floor.md:12 | `λ_min(X) ≤ −1/√(1+η²)` through `2√2`, sharp. | Two independent hand proofs. | Cone-free | No | C / M | Rows 24 and 34 rest on it. |
| 26 | Dimension-free bound, `c_∞ = (3+2√2)/4` | coactivity:144; sharp-coactivity-asymptotic.md | `sup 𝓛(0)/η² → c_∞`, attained by an explicit comb. | Hand proof, marked founder-verified; Mathlib Lean `cInf_ratio`. | Cone-free | No | C | |
| 27 | Full-pair ceiling | full-pair-ceiling.md:29 | `R < η²+2` and `lim(R*−η²) = 2`. | Hand proof; exact Bernstein chart in a test; Mathlib Lean scalar sandwich. | Cone-free | No | C | Keeping the total changes the constant, not the quadratic cost. |
| 28 | Onset above threshold | sharp-unrestricted-onset.md; quadratic-threshold-onset.md; riccati-onset-coefficient.md | Excess is `δ²/384` (contrast) and `δ²/784` (full pair). | Hand proofs; review receipt. Asymptotic only. | Cone-free | No | R | |
| 29 | Values at `η=3` | eta3-three-mode-certificate.md; eta3-four-mode-equality.md | `F₄(3)=F₃(3)=Q*`, bracketed to 15 decimals. | Exact rational/interval certificates. Open: `n ≥ 5`, contrast optimum. | Cone-free | No | R | One data point. |
| 30 | Coupled case and damping wall | coactivity:553–1142 | For `g≠0`, `𝓛` is bounded by a function of `(g*/k₀,η,ν/c)`; at the wall `limsup ≤ 5(1+η²)`; `4(1+η²)` is false. | Hand proof plus 67,783 rational boxes; audit receipt in `reports/`. Not sharp in `g`. | Cone-free | No | R | |
| 31 | Middle-factor defect | middle-factor-defect-cap.md:22, :48, :200 | Exact defect identities; `λ_min(D) ≥ −(1−√(1−g²))/2`; `‖D‖ ≤ g/4` for `g ≤ 601/1000`. | Hand proofs (the last is uncommitted). Open: upper side above 601/1000, lower above `6−3√3`. Soft-ancilla cap false by exact counterexample. | Cone-free | No | R | Partial lemma inside row 30. |
| 32 | Probability fold | probability-fold.md:28–135 | `P(U>V) = (1+r)/2`; fraction and total are sufficient; entropy is even in `r`. | Hand proofs (elementary). | Cone-free | No | C | Simplest statement of what a two-port cell record keeps and drops. |
| 33 | Temporal fold | temporal-fold.md:29–80 | A settled reading is even in the coupling sign; two readings in time recover it; with `Ω=0` nothing does. | Hand proof; Mathlib Lean (`stationary_covariance`, `kappaWitness_neg`). | Cone-free | Finite cousin (`snapshot_cannot_predict`) | O / R | Clean example that the clock choice decides what is readable. |
| 34 | Prescribed-witness theorems | prescribed-witness-spectrum.md; off-center-witness.md; three-level-witness.md; fourth-level-pullback.md:14; four-level-*.md | `Xξ` meets the floor when the negative port has at most three levels (all `η ≤ 2√2`), and on several four-level families. | Exact integer/Bernstein certificates plus hand reductions. General spectrum open. | Cone-free | No | X (one line in R) | Third route to a theorem already proved twice. |
| 35 | Critical sufficient quartic | critical-*.md (about 45 notes); critical-three-budget-closure.md | At `η=2√2`, `F ≤ 𝒫 ≤ 0` for the midpoint family (audited) and for all three-negative-level data (local receipt only). | Exact certificates. Four-level anchored partial; unrestricted open. | Cone-free | No | X | Same reason; mostly untracked. |
| 36 | False statements found on the way | coactivity:1189–1206; critical-quartic-variable-masses.md | Rank-two formula, `𝓛(∞) ≤ 4(1+η²)`, signed pullback as witness, uniform majorant: all false by exact counterexample. | Exact. | Cone-free | No | O only if rows 22–31 are carried | |

## 3. Carry first

1. **Rows 1–2, volume factorization and mirror KL.** Without them v5 knows the mirror changes volume but not by how much in distribution, or that the constant is what separates a ring-weighted host from a flat one.
2. **Row 5, the gain response.** Without it v5's best statement of "an operation on the intact pair" is a link to v3 and one worked example.
3. **Row 8, the rival obstructions.** Without them the rule that a cone advantage needs a mechanism, not a chart, is practice in v5 and theorem nowhere.
4. **Rows 9–10, fresh-query and half-circle ceilings.** Without them v5's angular obstruction covers the unmarked cone but not what a half-circle instrument can never see.
5. **Row 13, the cell measure `κ`.** Without it v5 has no nonnegative additive quantity on pairs; its band difference recovers mass only.
6. **Row 3, the reflected pullback.** Without it there is no exact accounting for moving a law across `Φ`.
7. **Rows 22–27 and 32 as one candidate page.** Without it, when v5 picks linear ports the price theorems would have to be rediscovered.
8. **Row 33, the temporal fold.** Without it the clock question has no worked case where a second reading is necessary and sufficient.

## 4. Needs Will

- **Does cone-free observer mathematics belong in v5?**
  - For: it is the largest proved body, with a headline result proved twice and reviewed, and v5 already holds host-independent theorems (`SetpointSignal`, `MirrorQuotient`, the pair table).
  - Against: his definition is "just the absolute essentials"; rows 22–36 use no primitive, fix all three choices v5 keeps open (clock, contact, reading), exclude v3's own engine fixture, and cannot enter Lean core without matrix analysis.
  - My reading: carry rows 22–27 and 32 as one declared candidate, and leave the witness campaign in v3.
- **Is normalized Euclidean volume an adopted reference measure for the fields?** Rows 1–3 are consequences of primitive 2 only if it is.
- **May v5 carry hand-proved continuum statements in prose, as README §5 does, or only Lean-core and arena items?** This decides P versus M for rows 1–3 and 10–11.
- **May a cell apply a gain to an intact pair before pooling?** Row 5 is a candidate reading rule, not a fact about cells.
- **Preserving the witness campaign in v3.** 24 notes, the `verify_critical_*.py` set and `certificates/independent_amplitudes/` are untracked. This is a v3 decision, but the three-negative-level closure exists only in that working tree.

## 5. Tensions with v5

I found no direct contradiction. Three places where v3 claims more than v5 grants:

- **Sampling law scope.** v3: "obeys an exact exponential reference law with zero free parameters." v5 review note: "The ratio $x/y$ alone cannot identify the 45° opening." Both hold. By my hand check the exterior Exp(1) also holds on the flat slice, and only the interior Exp(2) and the KL constants need the ring weight.
- **The 5/8 baseline.** v3: "an exact, universal single-sample calibration baseline for any detector distinguishing reflected exterior states from interior background." v5 README: "This geometric pairing assigns a location. A field interaction there requires a coupling law." The 5/8 holds only if states are uniform volume samples.
- **Departure as dependence range.** v3 `complement-and-seams.md`: "Departure `d = a - b` is literally the **range of direct dependence**." v5 README defines departure as the arm length `d=r+h−1`, and v3's own `shannon-seams` §5 says "The indices `i < j` are addresses." The identification holds only once variables are indexed by depth, which is a choice.

