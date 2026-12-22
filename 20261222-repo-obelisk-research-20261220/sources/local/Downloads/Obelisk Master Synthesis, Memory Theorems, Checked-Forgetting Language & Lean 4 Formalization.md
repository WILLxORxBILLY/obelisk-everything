# **Obelisk Master Synthesis, Sharp Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization**

Compiled: December 10, 2026  
Scope: Complete provenance-preserving synthesis across `emergent cone.pdf`, `foam.pdf`, `frontier.pdf`, `Google Gemini 4.pdf`, `example-9.com`, `transcript_verbatim.md` (`BM-001`–`BM-005`), `lang.pdf`, new analytic proofs (`BM-006` phase transition and General-k Dihedral & Clifford Bott theorems), the self-contained core Lean 4 formalization (Obelisk/Compiler/CheckedForgetting.lean), and the prioritized execution roadmap.

# **Part I. Five-File Obelisk Corpus Master Synthesis**

## **1.1 Ontology, Exterior/Interior Split & Reconciled Runtime Architecture**

* **Pre-Metric Substrate** (`Google Gemini 4.pdf` pp. 193–238; `frontier.pdf` pp. 1–29): Clockless, pre-metric, history-free substrate over the 4-state ontological basis Ω \= {is ↔ is not, is both ↔ is neither} (ℤ₂ × ℤ₂).  
* **Symmetric Field Split & Boundary Functor**: Symmetric Exterior Field (Φ\_ext) and Interior Field (Φ\_int) separated by a Topological Boundary (ℬ, modeled as a fusion 2-category unless extended membrane defects force 3-categories), equipped with semantic functor Φ: W\_C → Markov (grounded in Fritz et al. June 2026 Borel Markov idempotent splitting and Barandes 2023/2026 indivisible stochastic-quantum correspondence) and gauge-quotiented compaction.  
* **Exterior-Only Sealed Agents**: Agents are irreducible, sealed LLM sessions residing strictly in Φ\_ext, obeying conditional independence P(s\_i' \| s\_i, s\_{-i}, a\_{-i}, z) \= P(s\_i' \| s\_i, a\_{-i}, z) and coupling exclusively via higher-arity boundary cospans W ⊆ A × ℬ. Inference is expression sampling e \~ P\_θ(· \| C); context compaction M: S\_k ⇒ S\_{k+1} is a checked Markovian quotient merge.  
* **Reconciled Compiler & Runtime Stack** (`lang.pdf` §§1, 7–8 reconciling `Google Gemini 4.pdf` pp. 193–238):  
  * **Surface Language (`.obl`)**: Embeddable operational-protocol and persistent-relational-state language compiled in Rust to Boundary IR and `authorization-workflow.json` fixtures (superseding earlier proposals to use Lean 4 macro syntax as the everyday developer surface language).  
  * **Execution Engine**: \~700–1,500 LOC sovereign Rust runtime (`AgentSeal`, `PortWire`, zero cross-agent `Arc`, retiring the earlier `swap_remove` index-corruption bug); `Pi` (`pi.dev`) remains a strictly external CLI client.  
  * **Formal Proof Kernel**: Lean 4 (`lean/Mathlib/ObeliskMathlib/ReferentialComputation.lean`, `Obelisk/Bridges/FortyFive.lean`, and `Obelisk/Compiler/CheckedForgetting.lean`).

## **1.2 Pre-Metric 45° Cone, sl(2, ℝ) Nilpotent Geometry & Conical Spectrum**

* **Projective Lift & Rebit Wiring Discriminant** (`emergent cone.pdf` §§I–III; `Obelisk/Bridges/FortyFive.lean` in `example-9.com` pp. 4–14, 52–63): The harmonic quadruple {0, ∞; 1, −1} on ℝP¹ lifts to involutions X² \= Z² \= I, XZ \= −ZX. On the rebit disk ρ(x, z) \= (1/2) \[\[1 \+ z, x\], \[x, 1 − z\]\] (radius r \= √(x² \+ z²) ≤ 1\) against reference threshold t ∈ \[0, 1\] (h \= 1 − t), the wiring discriminant is Δ \= x² \+ z² − t²:  
  * **Exterior (Δ \> 0\)**: 2 real tangent ports p\_± \= t u\_± with chord separation \|p\_+ − p\_−\| \= (2t / r) √(r² − t²) and fundamental group π₁ ≅ ℤ.  
  * **Topological Boundary (Δ \= 0\)**: Exact 45° Fisher/Bures cone (α \= β) with intrinsic Gaussian curvature K\_∂ \= 1/2 and the **Common Entropy Boundary** r \= t ⇔ S(ρ) \= H\_ref simultaneously across Shannon/von Neumann, Rényi (γ \> 0), and Tsallis entropies.  
  * **Interior (Δ \< 0\)**: 0 real tangent wirings, simply connected (π₁ \= 0), governed by non-invertible idempotent-cubed projection R³ \= R with R² ≠ I.  
* **sl(2, ℝ) Killing Reduction & Shared-Port Commutator Theorem**: The incidence condition v ∧ A v \= 0 yields traceless operators A ∈ sl(2, ℝ) satisfying A² \= (x² \+ z² − t²) I and Killing form K(A, A) \= 8(x² \+ z² − t²) of Lorentzian signature (2, 1), with boundary equal to the nilpotent cone ℬ \= {A ≠ 0 \| A² \= 0}. Two exterior operators A, B share exactly one boundary port ℓ₂ if and only if \[A, B\] ≠ 0 and \[A, B\]² \= 0 (with ker\[A, B\] \= im\[A, B\] \= ℓ₂), carrying projective cross-ratio invariant L(A, B) \= \|log\|χ(a, b; c, d)\|\|.  
* **Lean-Verified 45° & Conical Invariants (`FortyFive.lean`)**: Proves hemisphere ratio 1 \+ √2, square-cell turn equality m \= 1 (eliminating the 17° alias), `radial_quartic_iff` anisotropy 8(1 − k) x y (x² − y²), and `kernel_even_degree_unique`. Conical Bessel scaling √2 yields 0 critical Dirac channels whenever \|Φ − ℤ\| \< (√2 − 1)/(2√2) ≈ 0.1464 versus 1 scalar channel (m \= 0, ln r). Under Option A (`example-9.com` p. 55), a 4-Majorana fixed-parity cell yields overlap 1/√2 (45°, versus 1/2 and 60° for 4 spin-1/2 singlets) and interval incidence `touches` ⇔ x ≤ v ∧ u ≤ y.

## **1.3 Discrete `Val4` Algebra, Isotropic Seal Classification, Quandle Explosion & Constant-Permanent Frontier**

* **`Val4` & Symplectic F₂⁴ Seal Audit** (`foam.pdf`; `Google Gemini 4.pdf` pp. 98–180; `example-9.com` pp. 15–26, 45–81): `Val4` \= B\[ℤ₂\] \= {0, 1, u, 1 \+ u} carries spin-1/2 quadratic defect q(1, 1\) \= 1/2. Over F₂⁴, the Witt bound `no_sub_lagrangian_seal` forces rank(π) ≥ 2\. Failure of Maschke's theorem in char(F₂) \= 2 eliminates all symmetric achiral rank-3 spin-zero isotropic seals (`0x8025` and `0x8420` are chiral by `seal_rank_and_chirality_audit`), restricting achiral boundary seals to rank 4 (`0x8421`) and rank 2 (`0x0609` `dualityMarkovSeal`, `0x8020`, `0x0401`, `0x00A5`).  
* **Monotone Bottlenecks, Non-Abelian D₄ Synthesis & Quandle Explosion**: Proves `one_output_monotone_nontrivial_stuck_at_both` (necessitating 2-port `BranchOp` \+ Rendezvous Diamond), bounded-depth Moore quotient `Tr_K` convergence (`iterSweep_converges_in_two`), `h0_shared_bias_blind`, and universal clash-free probe synthesis via D₄ \= ℤ₂ ≀ ℤ₂ (`InvertU` \+ `MooreLatch`, `composite_universal_clash_free`, `mismatch_buys_nothing`). Lattice consolidation R(x, y) \= (x ⊓ y, x ⊔ y) collapses 10 → 9 states (erasing 1 parity bit χ), while the R₄ quandle B(x, y) \= (2x − y mod 4, x) (B⁴ \= I, distinguishing Hopf link 8 from unlink 16\) exhibits minimal Markov state growth 9, 56, 233, 972, 3981, 16144 for n \= 2..7.  
* **Open Constant-Permanent Dimension Conjecture**: Maximum dimension of a linear subspace V ⊂ H\_n \= {∑ x\_{ij} \= 0} satisfying perm(J\_n \+ X) \= n\! obeys 2n − 3 ≤ max dim V ≤ 2n − 2 via Witt signature ((n − 1)², 2n − 2\) on q(X) \= ‖X‖*F² − ‖r‖₂² − ‖c‖₂². Retires the false Tr(X³) cubic formula and 6 fabricated Perplexity literature citations; establishes and verifies (to 1.21 × 10⁻¹³) the exact S\_n × S\_n-invariant cubic permanent polarization:*  
  *C\_n(X) \= 2 ∑\_i r\_i³ \+ 2 ∑\_j c\_j³ \+ 4 ∑\_{i,j} x\_{ij}³ − 6 ∑\_{i,j} r\_i x\_{ij}² − 6 ∑\_{i,j} c\_j x\_{ij}² \+ 6 ∑\_{i,j} r\_i c\_j x\_{ij},*  
  *reducing n \= 3 to Cases 1 & 2 on K₁ \= V ∩ {row₁ \= 0} via P\_{1k}(X) \= 2(p\_i p\_j − m\_i m\_j).*  
* **Higher-Category Audit**: Incorporates Nikshych (`arXiv:2411.05907` Thm A/F), Witt-group kernel on Pic(Z) → Aut^br(Z) (`arXiv:2408.13302`), and 5d Pontryagin refinement (`arXiv:2504.18501`); quarantines 45° ↔ √2 Tambara–Yamagami quantum dimension as Analogy Only pending an explicit F-symbol functor.

# **Part II. Reusable Classical vs. Quantum Memory & Exact Phase Transition (`BM-001`–`BM-006`)**

## **2.1 `BM-001`: Retired Routes, Real-Cone Parity Invariant & BB84 Reset Threshold**

* **Five Retired Hypotheses**: (1) Channel-level non-invertible fusion alone implies persistent memory (refuted by memoryless fresh-ancilla Ising channel D² \= (I \+ G)/2 and quantum S₃ channel ℰ₂² \= (1/4)id \+ (1/4)ℰ\_sgn \+ (1/2)ℰ₂); (2) snapshot closure; (3) antipodal fold; (4) linear Q-deletion (produces negative eigenvalue −1/4); (5) bare connectivity sufficiency (generators Y₁ X₂, Y₃ X₂ yield dimension 35 \< 36).  
* **Real 45° Cone Parity Theorem**: Two real PSD cone cells (J(t, x, y) ⪰ 0\) miss exactly 1 relational coordinate Q \= Y ⊗ Y (10 − 9 \= 1\) with witness family ρ\_χ \= (I₄ \+ χ Y ⊗ Y)/4, observable readout E\[b \| χ\] \= r χ sin θ under SO(4) port coupling, and representation invariance U Q Uᵀ \= ±Q. Across an n-cell graph G whose bidirectional components have sizes m\_ℓ, the exact observable algebra dimension is:  
  dim V\_G \= ∏\_ℓ (4^(m\_ℓ) \+ 2^(m\_ℓ)) / 2 (yielding 3, 10, 36, 136 for m \= 1, 2, 3, 4).  
* **BB84 Reset Memory Threshold**: k\_cl(λ) \= 3 for 0 \< λ ≤ 2/3 and k\_cl(λ) \= 4 for 2/3 \< λ ≤ 1, versus quantum dimension d\_Q \= 2\.

## **2.2 `BM-002`: Dihedral Reflections, Quarter-Turn Witness & CTMC Explosion**

* **Dihedral Pair Separation**: Two reflections at angle π/m satisfy k\_cl(A) \= k\_cl(B) \= 3 while joint reusable cost is k\_cl(A, B) \= m versus d\_Q \= 2 (for 0 \< λ ≤ 1/2).  
* **Noisy Quarter-Turn & Continuous-Time Cost**: Threshold k\_cl(r) \= 3 for r ≤ 1/√3 and k\_cl(r) \= 4 for r \> 1/√3, certified on a 16-entry observable table by polynomial witness F \= d² \+ q² − q d − 3 d h ≥ 0 (attaining F ≤ −299089 / 200000000 \< 0 under ±0.015 entrywise error at λ \= 1/2, r \= 3/4). Autonomous continuous-time Markov chains require k\_cl(γ, ω) \= min{k ≥ 3 : \|ω\|/γ ≤ cot(π/k)} states (18 continuous states versus 4 discrete states at r \= 3/4).

## **2.3 `BM-003` & `BM-004`: Damped Anticommuting Reflections & Universal 3×3 Trace Theorem**

* **Setup**: Damped anticommuting reflections A \= a S₀ \= a diag(1, −1) and B \= b S₁ \= b \[\[0, 1\], \[1, 0\]\] with 0 \< a, b ≤ 1 and readout visibility 0 \< λ ≤ 1/2. Retires diagonal-only positivity and naive centroid translation (125/8 → 327365/20808).  
* **Theorem 1 (`BM-004`)**: For arbitrary row-stochastic matrices U, V ∈ ℝ\_+^(3×3) satisfying tr U \= tr V \= tr(UV) \= 1 with A\_U \= (tr U² − 1)/2 \> 0 and B\_V \= (tr V² − 1)/2 \> 0 (assuming no common stationary distribution),  
  A\_U⁻¹ \+ B\_V⁻¹ ≥ 4,  
  and more generally A\_U⁻¹ \+ B\_V⁻¹ ≥ 4(1 − \|C\_UV\| / √(A\_U B\_V)), dual to the universal triangle Minkowski gauge inequality ‖S₀‖\_K² \+ ‖S₁‖\_K² ≥ 4\.  
* **Exact Separation Region**: Individual wordwise 3-state realizability holds iff a b ≤ 1/√3, whereas common reusable 3-state realizability holds iff a⁻² \+ b⁻² ≥ 4 (otherwise 4). Throughout {a b ≤ 1/√3, a⁻² \+ b⁻² \< 4} (balanced slice 1/√2 \< s ≤ 3^(−1/4)), linear Hankel rank(M) \= nonnegative rank\_+(M) \= 3 and wordwise cost \= 3, yet reusable classical memory \= 4 (versus d\_Q \= 2), certified on the 24-entry table with uniform tolerance ε \= λ/375 (1/750 at λ \= 1/2). Connects directly to Benvenuti & Farina (1998) ([IEEE DOI](https://doi.org/10.1109/81.678491), [IRIS handle](https://iris.uniroma1.it/handle/11573/245385)), Picci & van Schuppen ([CWI report](https://ir.cwi.nl/pub/1986/1986D.pdf)), and Fanizza, Lumbreras & Winter (2024) ([CMP DOI](https://doi.org/10.1007/s00220-023-04913-4), [Springer link](https://link.springer.com/article/10.1007/s00220-023-04913-4)).

## **2.4 `BM-005` & `BM-006`: Stochastic-Gram Bound, Minimax L\_∞ Distance & Phase Transition s\_★**

* **Centered Quotient Gram Bound (`BM-005`)**: Every 3×3 row-stochastic pair obeys centered quotient Gram eigenvalue bound λ\_min(G) ≤ 1/2 (where G \= \[\[A, C\], \[C, B\]\] \= Sᵀ S − z zᵀ). Retires retention-only approximation (0.01072330). Proves exact global L\_∞ distance from the 24-entry table at s \= 3/4 to all common 3-state models:  
  δ\_*(3/4, λ) \= λ(8 − √61) / 24 (giving δ\_* \= (8 − √61)/48 ≈ 0.003953131752 at λ \= 1/2).  
* **`BM-006` Exact Equality Domain & Phase Transition Theorem**: Let r\_s \= (4s \+ 1 − √(4s² \+ 8s \+ 7))/6 and D\_s \= (1 \+ r\_s)² \+ r\_s² \= 2(s − 2 r\_s)². By 5-step determinant, box-saturation, common-stationarity, edge-support, and Schur intertwining rigidity—combined with the exact angle identity 2\|θ₁(s)\| − α₀(s) \= π/12 where α₀(s) \= arctan(r\_s / (1 \+ r\_s))—equality δ\_*(s, λ) \= λ r\_s / 2 \= λ(4s \+ 1 − √(4s² \+ 8s \+ 7))/12 holds on (1/√2, 1\] × (0, 1/2\] **if and only if**:*  
  *λ ≤ λ\_max(s) := 1 / (√D\_s cos(π/12) \+ 1 \+ r\_s),*  
  *and δ\_*(s, λ) \> λ r\_s / 2 strictly whenever λ\_max(s) \< λ ≤ 1/2.  
* **Closed-Form Balanced Transition at λ \= 1/2**: Solving √D\_s cos(π/12) \= 1 − r\_s yields the unique phase transition inside (1/√2, 3^(−1/4)\]:  
  r\_★ \= (√(33 \+ 16√3) − 6 − √3) / (2√3) ≈ 0.017260437403,  
  s\_★ \= (√3 − 1)(√(33 \+ 16√3) − 4 − √3) / 2 ≈ 0.753936165235,  
  δ\_\*(s\_★, 1/2) \= r\_★ / 4 ≈ 0.004315109351  
  (confirming λ\_max(3/4) ≈ 0.500718 \> 1/2 on the sub-critical branch versus λ\_max(3^(−1/4)) ≈ 0.498927 \< 1/2 on the post-transition interval (s\_★, 3^(−1/4)\]).

# **Part III. General-k Row-Stochastic Realizations: Dihedral Rigidity & Clifford Bott Staircase**

## **3.1 Three Retired Naive General-k Hypotheses (Exact Counterexamples)**

* **Raw k×k Trace Bounds Fail for k ≥ 4**: At k \= 4, square reflections (P\_{(24)}, P\_{(12)(34)}) give λ\_min(G\_sig) \= 1 \> 1/2; at k \= 5, commuting involutions P\_{(14)(23)} ⊕ \[1\] and P\_{(12)(34)} ⊕ \[1\] satisfy tr U \= tr V \= tr(UV) \= 1 with A\_U⁻¹ \+ B\_V⁻¹ \= 1 \< 4\.  
* **Depth-1 (24-Entry) Observable Witnesses Fail Universally for k ≥ 6**: An explicit 6-state row-stochastic model (regular unit triangle {1, 2, 3} plus 3 one-shot preparation tags {4, 5, 6}) reproduces {I, A, B} with **zero error** (δ\_{ℓ=1} \= 0\) at λ ≤ 1/2 for *any* contractions A, B on D\_{1/2} (including (S₀, S\_{π/m}) for arbitrarily large m where k\_min \= m). Continuation depth ℓ ≥ 2 is mandatory.  
* **Super-Harmonic Regular-Polygon Optimality Fails (θ \> π/k, k ≥ 4\)**: At rational angle (cos θ, sin θ) \= (60/109, 91/109) (θ ≈ 56.602° \> π/4), the irregular 4-vertex rational kite v₁ \= (60/109, 91/109), v\_{2,4} \= R(θ ± α) e₀ with (cos α, sin α) \= (−95/193, 168/193), v₃ \= −(3/5) v₁ achieves exact invariance g\_B \= 1 and g\_A \= 70203 / 59405 ≈ 1.181769, strictly outperforming every regular 3-gon and 4-gon by factor 1.007686.

## **3.2 All-k Sub-Harmonic Dihedral Theorem & Universal Cycle-Chord Rigidity**

* **Wordwise Threshold (k ≥ 3, 0 \< θ \< π/k, 0 \< λ ≤ 1/2)**: Every individual word W ∈ {a S₀, b S\_θ}\* separately admits a k-state row-stochastic realization if and only if:  
  a b ≤ r\_word(k, θ) := cos(π/k) / cos(π/k − 2θ).  
* **Universal Row-Stochastic Cycle-Chord Rigidity & Open Separation Strip**: At a b \= r\_word(k, θ) with 0 \< a, b \< 1, strict concavity of ln cos(δ − δ₀) forces the product spectrum onto a single elementary k-cycle chord UV \= w₀ I\_k \+ w₁ C\_k (w₀, w₁ \> 0). Combinatorial row-stochastic support rigidity (proved for all k ≥ 3 without assuming double stochasticity) forces either U or V to be a pure permutation matrix, contradicting 0 \< a, b \< 1 and forcing k\_common ≥ k \+ 1 across an open strip below r\_word(k, θ).  
* **Regular-k-Gon Sufficiency Ellipse**: Letting Δ\_k(θ) \= dist(2θ, (2π/k)ℤ) and ψ\_{k,θ} \= 2π/k − Δ\_k(θ),  
  a⁻² \+ b⁻² − 2 cos(ψ\_{k,θ}) a⁻¹ b⁻¹ ≥ sin²(ψ\_{k,θ}) / cos²(π/k)  
  is universally sufficient for a common k-state realization (giving s\_c(4, π/8) \= √(2 − √2) ≈ 0.765367 versus s\_word(4, π/8) \= 2^(−1/4) ≈ 0.840896; analytic necessity over irregular k-gons for k ≥ 4 in the sub-harmonic regime matches numerical optimization to 12 digits and is tracked as an open target).

## **3.3 General k×k Quotient-Gram Bound & Clifford Bott Staircase**

* **Normalized Quotient-Gram Dimension Collapse**: For r operator pairs on k states, G\_{αβ}^(k) \= (1/(k − 1))(tr(B\_α B\_β) − (k − 1\) m\_α m\_β) obeys G\_{αα}^(k) ≤ 1 and forces λ\_min(G^(k)) ≤ 0 whenever r \> (k − 2)(k \+ 1)/2.  
* **Clifford Bott-Periodicity Memory Staircase**: For r anticommuting reflections (a₁ Γ₁, …, a\_r Γ\_r), every single word and every reflection pair costs at most 4 classical states, yet k ≤ d\_ℝ(Cl\_{r,0}) is impossible for any a\_α \> 0\. At undamped limit a\_α \= 1:  
  k\_min(r) \= 2 d\_ℝ(Cl\_{r,0}) \= 2^(r \+ 1 − ν(r)) versus d\_Q \= 2^⌊r/2⌋,  
  yielding exact classical state counts 4, 8, 16, 16, 32, 32, 32, 32, 64 for r \= 2..9 (where ν(8) \= 4 is realized by the \[8, 4, 4\] extended Hamming bi-simplex in ℝ⁸). At r \= 3 (ℝ⁴ 2-rebit / 4-Majorana space), quaternionic cross-polytope pigeonhole bounds prove s ≤ 2^(−1/4) ≈ 0.840896 for k \= 5, 6 and s ≤ φ^(−1/4) ≈ 0.886652 for k \= 7\.

# **Part IV. The Obelisk Checked-Forgetting Language (`.obl`) & Compositional Compiler Calculus (`lang.pdf`)**

## **4.1 Guard-Completed Semantics & the `Approval` 2 → 5 → 6 Interface Staircase**

* **Core Language Mission (`lang.pdf` §§1–3, 7–8)**: Programmers specify allowed actions, guards, effects, observations, and cross-component relational contracts; the compiler makes **forgetting a checked operation**, inferring minimal persistent state, verifying proposed checkpoints, or emitting concrete replay counterexamples and bit-budget lower bounds.  
* **Guard-Completed Trajectory Law**: Because permission to act is observable (`lang.pdf` p. 2), immediate observation is completed to O\_full(s) \= (O(s), en(s), eff(s, ·)), mapping disabled actions to explicit rejection (`none`) along trajectories.  
* **Complete 5-Step `protocol Approval` Audit** (`target ∈ {v1, v2}`, `approved ∈ {none, v1, v2}`, `may_execute := approved == target`):  
  1. **Interface I₁ (`{approve, revoke}`)**: Quotient has **2 classes** (1 bit); `checkpoint store only may_execute` is **valid**.  
  2. **Interface I₂ (`{select(v), revoke}`)**: Quotient has **5 classes** (3 bits); `(v1, none)` and `(v2, none)` merge into `Unapproved` (`target` safely forgotten when `approved == none`).  
  3. **Interface I₃ (`{select(v), approve, revoke}`)**: `(v1, none)` and `(v2, none)` agree on `[]` and on **every depth-1 action**, yet split under the **depth-2 replay** `approve; select(v1)`, forcing **6 classes** (⌈log₂ 6⌉ \= 3 bits) and rejecting 1-bit and 5-state checkpoints.  
  4. **Theorem M1 (Migration & External Hydration Law)**: In-place migration μ: S̄\_old → S̄\_new exists iff ker(q\_old) ⊆ ker(π\_new) on reachable states; when an interface expansion splits fiber F\_{s̄} into c(s̄) ≥ 2 classes, external store e: S → E hydrates migration μ: S̄\_old × E → S̄\_new iff ker(q\_old) ∩ ker(e) ⊆ ker(π\_new), requiring at least ⌈log₂ max\_{s̄} c(s̄)⌉ retained bits (1 `target` bit for I₂ → I₃).

## **4.2 Three-Backend Compositional Preservation & Obstruction Calculus**

| Semantic Backend | Local Certificate Structure | Global Composition Without State Enumeration | Exact Obstruction & Obelisk Compiler Rule |
| :---- | :---- | :---- | :---- |
| **1\. Deterministic & Relational Cospans** (`frontier.pdf` sealed Φ\_ext ports) | Guard-completed boundary quotient S\_i / ≡\_{(A\_in, O\_out × en)} \+ relation row quotient \~\_R | **Theorem C1 (Contextual Full Abstraction)**: q₁ × q₂ composes globally on M₁ ⋈\_ℬ M₂ in O(\|S₁\|\|A₁\| \+ \|S₂\|\|A₂\|) time | Cross-agent relation R(f₁(s₁), f₂(s₂)) exports nrows(M\_R) classes; rely protocol E scopes certificate to S₁ ×\_ℐ E |
| **2\. Real 45°-Cone & `Val4` Modules** (`emergent cone.pdf`, `foam.pdf`, `BM-001`) | ℤ₂-graded transpose-parity pair (d\_+, d\_−) \= (3, 1\) per real rebit \+ gate parity U Q Uᵀ \= ±Q | **Theorem C2 (Graded Tensor Calculus)**: (d\_+, d\_−) ⊗\_{ℤ₂} (d\_+', d\_−') \= (d\_+ d\_+' \+ d\_− d\_−', d\_+ d\_−' \+ d\_− d\_+'); classical wire applies Π\_+(d\_+, d\_−) \= (d\_+, 0\) | Naive local quotient fails (3 × 3 \= 9 \< 10, losing Q \= Y ⊗ Y); graded calculus computes ∏\_ℓ (4^(m\_ℓ) \+ 2^(m\_ℓ))/2 in O(\|V\|) time; `Val4` seals enforce rank ∈ {2, 4} |
| **3\. Probabilistic / Row-Stochastic Modules** (`BM-004`–`BM-006`, General-k) | Shared invariant k-simplex K ⊂ ℝ^d (U\_a K ⊆ K ∀a) or L\_∞ certificate δ ≥ δ\_\*(s, λ) | **Theorem C3 (Simplex & Depth-2 Obstruction)**: wordwise realizability and rank\_+(M) \= k do **not** compose across actions on shared memory | Reject k \= 3 when a⁻² \+ b⁻² \< 4 or δ \< δ\_\*(s, λ) (`BM-006` s\_★ ≈ 0.753936); Clifford r-actions force 2^(r \+ 1 − ν(r)); replay verifier **must** use depth ℓ ≥ 2 |

## **4.3 Minimal `.obl` Surface Specification**

```
interface ApprovalPort:
    actions_in: { select(Version), approve, revoke }
    observations_out: { may_execute: Bool }
    relation version_match(target: Version, peer_approved: Option<Version>):
        peer_approved == Some(target)

protocol Approval implements ApprovalPort:
    type Version = { v1, v2 }
    state target: Version = v1
    state approved: Option<Version> = None

    action select(v: Version):
        target := v

    action approve when approved == None or approved != Some(target):
        effect audit_log(target)
        approved := Some(target)

    action revoke:
        approved := None

    observe may_execute -> Bool:
        approved == Some(target)

    checkpoint infer for ApprovalPort:
        contract: deterministic_exact
```

# **Part V. Complete Self-Contained Core Lean 4 Formalization (`Obelisk/Compiler/CheckedForgetting.lean`)**

Zero external dependencies (`Init` and `Init.Classical` only), `set_option autoImplicit false`, zero `sorry`s:

```
/-
  Obelisk/Compiler/CheckedForgetting.lean
  Self-contained core Lean 4 formalization (zero external dependencies, zero sorrys):
    1. Guard-completed operational protocols, Nerode equivalence, and bisimulation coinduction.
    2. Theorem C1: Sealed cospan congruence, contextual full abstraction, and relational row quotients.
    3. Theorem M1: Interface extension refinement, in-place vs. externally hydrated checkpoint migration,
       fiber cardinality lower bounds, and the kernel-verified 2 -> 5 -> 6 Approval protocol staircase.
    4. Theorem C2: Z2-graded real 45°-cone composition calculus (2 * D_+(m) = 4^m + 2^m, 10 > 9 anomaly,
       O(|V|) classical-wire graph factorization) and involutive-ring gate parity invariance (U Q U^T = ±Q).
-/

set_option autoImplicit false

namespace Obelisk.Compiler.CheckedForgetting

/-! ## Section 1: Guard-Completed Operational Protocols & Nerode Equivalence -/

/-- Operational protocol with explicit action guards `en`, deterministic transition `step`,
    state observation `obs`, and declared external step effects `eff`. -/
structure GuardedProtocol (S A Obs Eff : Type) where
  en   : S → A → Bool
  step : S → A → S
  obs  : S → Obs
  eff  : S → A → Option Eff

/-- Prepend one step's declared effect to a successful suffix evaluation. -/
def prependEff {Obs Eff : Type} (e : Option Eff) :
    Option (List (Option Eff) × Obs) → Option (List (Option Eff) × Obs)
  | none         => none
  | some (es, o) => some (e :: es, o)

theorem prependEff_inj {Obs Eff : Type} (e : Option Eff)
    {x y : Option (List (Option Eff) × Obs)}
    (h : prependEff e x = prependEff e y) : x = y := by
  cases x with
  | none =>
      cases y with
      | none   => rfl
      | some _ => exact Option.noConfusion h
  | some p₁ =>
      cases p₁ with
      | mk es₁ o₁ =>
          cases y with
          | none    => exact Option.noConfusion h
          | some p₂ =>
              cases p₂ with
              | mk es₂ o₂ =>
                  dsimp [prependEff] at h
                  injection h with h_pair
                  injection h_pair with h_list h_obs
                  injection h_list with _ h_tail
                  subst h_tail
                  subst h_obs
                  rfl

/-- Guard-completed trajectory evaluator (`lang.pdf` §§2, 7):
    returns `none` as soon as a disabled (rejected) action is attempted, and otherwise records
    every emitted step effect together with the terminal observation. -/
def evalWord {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff) :
    S → List A → Option (List (Option Eff) × Obs)
  | s, [] => some ([], M.obs s)
  | s, a :: w =>
      match M.en s a with
      | true  => prependEff (M.eff s a) (evalWord M (M.step s a) w)
      | false => none

theorem evalWord_nil {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff) (s : S) :
    evalWord M s [] = some ([], M.obs s) := rfl

theorem evalWord_cons {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    (s : S) (a : A) (w : List A) :
    evalWord M s (a :: w) =
      match M.en s a with
      | true  => prependEff (M.eff s a) (evalWord M (M.step s a) w)
      | false => none := rfl

/-- Guard-completed Nerode observational equivalence (`s ≡_O t`). -/
def NerodeEquiv {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff) (s t : S) : Prop :=
  ∀ w : List A, evalWord M s w = evalWord M t w

theorem nerodeEquiv_refl {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff) (s : S) :
    NerodeEquiv M s s :=
  fun _ => rfl

theorem nerodeEquiv_symm {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    {s t : S} (h : NerodeEquiv M s t) : NerodeEquiv M t s :=
  fun w => (h w).symm

theorem nerodeEquiv_trans {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    {s t u : S} (h₁ : NerodeEquiv M s t) (h₂ : NerodeEquiv M t u) : NerodeEquiv M s u :=
  fun w => Eq.trans (h₁ w) (h₂ w)

theorem nerodeEquiv_obs {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    {s t : S} (h : NerodeEquiv M s t) : M.obs s = M.obs t := by
  have h0 : evalWord M s [] = evalWord M t [] := h []
  rw [evalWord_nil, evalWord_nil] at h0
  injection h0 with hp
  injection hp with _ ho
  exact ho

/-- Permission to perform an action is necessarily preserved by `NerodeEquiv`. -/
theorem nerodeEquiv_en {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    {s t : S} (h : NerodeEquiv M s t) (a : A) : M.en s a = M.en t a := by
  have h1 : evalWord M s [a] = evalWord M t [a] := h [a]
  rw [evalWord_cons, evalWord_cons, evalWord_nil, evalWord_nil] at h1
  cases hs : M.en s a <;> cases ht : M.en t a
  · rfl
  · rw [hs, ht] at h1
    exact Option.noConfusion h1
  · rw [hs, ht] at h1
    exact Option.noConfusion h1
  · rfl

theorem nerodeEquiv_eff {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    {s t : S} (h : NerodeEquiv M s t) (a : A) (hen : M.en s a = true) :
    M.eff s a = M.eff t a := by
  have ht : M.en t a = true := by rw [← nerodeEquiv_en M h a]; exact hen
  have h1 : evalWord M s [a] = evalWord M t [a] := h [a]
  rw [evalWord_cons, evalWord_cons, evalWord_nil, evalWord_nil, hen, ht] at h1
  dsimp [prependEff] at h1
  injection h1 with hp
  injection hp with hl _
  injection hl with he _
  exact he

/-- `NerodeEquiv` is an enabled step congruence. -/
theorem nerodeEquiv_step {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    {s t : S} (h : NerodeEquiv M s t) (a : A) (hen : M.en s a = true) :
    NerodeEquiv M (M.step s a) (M.step t a) := by
  intro w
  have ht : M.en t a = true := by rw [← nerodeEquiv_en M h a]; exact hen
  have heff : M.eff s a = M.eff t a := nerodeEquiv_eff M h a hen
  have hw : evalWord M s (a :: w) = evalWord M t (a :: w) := h (a :: w)
  rw [evalWord_cons, evalWord_cons, hen, ht, ← heff] at hw
  exact prependEff_inj (M.eff s a) hw

/-- Coalgebraic guard-completed bisimulation congruence (`F`-bisimulation). -/
structure IsGuardedBisim {S A Obs Eff : Type}
    (M : GuardedProtocol S A Obs Eff) (R : S → S → Prop) : Prop where
  obs_eq   : ∀ {s t : S}, R s t → M.obs s = M.obs t
  en_eq    : ∀ {s t : S}, R s t → ∀ a : A, M.en s a = M.en t a
  eff_eq   : ∀ {s t : S}, R s t → ∀ a : A, M.en s a = true → M.eff s a = M.eff t a
  step_rel : ∀ {s t : S}, R s t → ∀ a : A, M.en s a = true → R (M.step s a) (M.step t a)

/-- Coinduction principle: every guard-completed bisimulation is contained in `NerodeEquiv`. -/
theorem nerodeEquiv_of_bisim {S A Obs Eff : Type}
    (M : GuardedProtocol S A Obs Eff) (R : S → S → Prop) (hR : IsGuardedBisim M R) :
    ∀ {s t : S}, R s t → NerodeEquiv M s t := by
  intro s t hst w
  induction w generalizing s t with
  | nil =>
      rw [evalWord_nil, evalWord_nil, hR.obs_eq hst]
  | cons a w ih =>
      rw [evalWord_cons, evalWord_cons]
      cases hs : M.en s a with
      | false =>
          have ht : M.en t a = false := by rw [← hR.en_eq hst a, hs]
          rw [ht]
      | true =>
          have ht : M.en t a = true := by rw [← hR.en_eq hst a, hs]
          rw [ht, hR.eff_eq hst a hs, ih (hR.step_rel hst a hs)]

/-- `NerodeEquiv M` is itself the coarsest guard-completed bisimulation on `M`. -/
theorem nerodeEquiv_isGuardedBisim {S A Obs Eff : Type}
    (M : GuardedProtocol S A Obs Eff) : IsGuardedBisim M (NerodeEquiv M) where
  obs_eq   := fun h => nerodeEquiv_obs M h
  en_eq    := fun h a => nerodeEquiv_en M h a
  eff_eq   := fun h a hen => nerodeEquiv_eff M h a hen
  step_rel := fun h a hen => nerodeEquiv_step M h a hen


/-! ## Section 2: Theorem C1 — Sealed Cospan Composition & Contextual Full Abstraction -/

theorem bool_and_true {b₁ b₂ : Bool} (h : (b₁ && b₂) = true) : b₁ = true ∧ b₂ = true := by
  cases b₁ <;> cases b₂
  · exact Bool.noConfusion h
  · exact Bool.noConfusion h
  · exact Bool.noConfusion h
  · exact ⟨rfl, rfl⟩

theorem bool_and_true_right (b : Bool) : (b && true) = b := by
  cases b <;> rfl

/-- Sealed exterior boundary cospan wiring (`frontier.pdf` + `lang.pdf` §4):
    neither component reads the other's internal state directly; all cross-component coupling
    factors strictly through declared boundary port observations `Out₁` and `Out₂`. -/
structure CospanWiring (A_glob A₁ Out₁ Eff₁ A₂ Out₂ Eff₂ Obs_glob Eff_glob : Type) where
  in₁     : A_glob → Out₂ → A₁
  in₂     : A_glob → Out₁ → A₂
  obsGlob : Out₁ → Out₂ → Obs_glob
  effGlob : A_glob → Option Eff₁ → Option Eff₂ → Option Eff_glob

/-- Synchronous boundary-cospan composition `M₁ ⋈_W M₂`. -/
def composeCospan
    {S₁ A₁ Out₁ Eff₁ S₂ A₂ Out₂ Eff₂ A_glob Obs_glob Eff_glob : Type}
    (M₁ : GuardedProtocol S₁ A₁ Out₁ Eff₁)
    (M₂ : GuardedProtocol S₂ A₂ Out₂ Eff₂)
    (W  : CospanWiring A_glob A₁ Out₁ Eff₁ A₂ Out₂ Eff₂ Obs_glob Eff_glob) :
    GuardedProtocol (S₁ × S₂) A_glob Obs_glob Eff_glob where
  en   := fun p a =>
            M₁.en p.1 (W.in₁ a (M₂.obs p.2)) && M₂.en p.2 (W.in₂ a (M₁.obs p.1))
  step := fun p a =>
            (M₁.step p.1 (W.in₁ a (M₂.obs p.2)), M₂.step p.2 (W.in₂ a (M₁.obs p.1)))
  obs  := fun p =>
            W.obsGlob (M₁.obs p.1) (M₂.obs p.2)
  eff  := fun p a =>
            W.effGlob a (M₁.eff p.1 (W.in₁ a (M₂.obs p.2))) (M₂.eff p.2 (W.in₂ a (M₁.obs p.1)))

/-- **Theorem C1 (Part 1 — Symmetric Two-Sided Cospan Congruence)**:
    Local guard-completed boundary equivalences compose into global equivalence across every
    sealed cospan wiring `W`, without enumerating `S₁ × S₂`. -/
theorem theorem_C1_cospan_congruence
    {S₁ A₁ Out₁ Eff₁ S₂ A₂ Out₂ Eff₂ A_glob Obs_glob Eff_glob : Type}
    (M₁ : GuardedProtocol S₁ A₁ Out₁ Eff₁)
    (M₂ : GuardedProtocol S₂ A₂ Out₂ Eff₂)
    (W  : CospanWiring A_glob A₁ Out₁ Eff₁ A₂ Out₂ Eff₂ Obs_glob Eff_glob)
    {s₁ s₁' : S₁} {s₂ s₂' : S₂}
    (h₁ : NerodeEquiv M₁ s₁ s₁')
    (h₂ : NerodeEquiv M₂ s₂ s₂') :
    NerodeEquiv (composeCospan M₁ M₂ W) (s₁, s₂) (s₁', s₂') := by
  refine nerodeEquiv_of_bisim (composeCospan M₁ M₂ W)
    (fun p q => NerodeEquiv M₁ p.1 q.1 ∧ NerodeEquiv M₂ p.2 q.2) ?_ ⟨h₁, h₂⟩
  refine { obs_eq := ?_, en_eq := ?_, eff_eq := ?_, step_rel := ?_ }
  · intro p q hpq
    dsimp [composeCospan]
    rw [nerodeEquiv_obs M₁ hpq.1, nerodeEquiv_obs M₂ hpq.2]
  · intro p q hpq a
    dsimp [composeCospan]
    have ho₁ : M₁.obs p.1 = M₁.obs q.1 := nerodeEquiv_obs M₁ hpq.1
    have ho₂ : M₂.obs p.2 = M₂.obs q.2 := nerodeEquiv_obs M₂ hpq.2
    rw [ho₁, ho₂,
        nerodeEquiv_en M₁ hpq.1 (W.in₁ a (M₂.obs q.2)),
        nerodeEquiv_en M₂ hpq.2 (W.in₂ a (M₁.obs q.1))]
  · intro p q hpq a hen
    dsimp [composeCospan] at hen ⊢
    have ⟨hen₁, hen₂⟩ := bool_and_true hen
    have ho₁ : M₁.obs p.1 = M₁.obs q.1 := nerodeEquiv_obs M₁ hpq.1
    have ho₂ : M₂.obs p.2 = M₂.obs q.2 := nerodeEquiv_obs M₂ hpq.2
    have heff₁ := nerodeEquiv_eff M₁ hpq.1 (W.in₁ a (M₂.obs p.2)) hen₁
    have heff₂ := nerodeEquiv_eff M₂ hpq.2 (W.in₂ a (M₁.obs p.1)) hen₂
    rw [heff₁, heff₂, ho₁, ho₂]
  · intro p q hpq a hen
    dsimp [composeCospan] at hen ⊢
    have ⟨hen₁, hen₂⟩ := bool_and_true hen
    have ho₁ : M₁.obs p.1 = M₁.obs q.1 := nerodeEquiv_obs M₁ hpq.1
    have ho₂ : M₂.obs p.2 = M₂.obs q.2 := nerodeEquiv_obs M₂ hpq.2
    constructor
    · rw [← ho₂]
      exact nerodeEquiv_step M₁ hpq.1 (W.in₁ a (M₂.obs p.2)) hen₁
    · rw [← ho₁]
      exact nerodeEquiv_step M₂ hpq.2 (W.in₂ a (M₁.obs p.1)) hen₂

/-- Passthrough environment used to prove necessity (contextual full abstraction). -/
def unitProtocol (A : Type) : GuardedProtocol Unit A Unit Unit where
  en   := fun _ _ => true
  step := fun _ _ => ()
  obs  := fun _ => ()
  eff  := fun _ _ => none

def passthroughWiring (A₁ Out₁ Eff₁ : Type) :
    CospanWiring A₁ A₁ Out₁ Eff₁ A₁ Unit Unit Out₁ Eff₁ where
  in₁     := fun a _ => a
  in₂     := fun a _ => a
  obsGlob := fun o₁ _ => o₁
  effGlob := fun _ e₁ _ => e₁

theorem passthrough_evalWord {S₁ A₁ Out₁ Eff₁ : Type}
    (M₁ : GuardedProtocol S₁ A₁ Out₁ Eff₁) :
    ∀ (s₁ : S₁) (w : List A₁),
      evalWord (composeCospan M₁ (unitProtocol A₁) (passthroughWiring A₁ Out₁ Eff₁))
        (s₁, ()) w = evalWord M₁ s₁ w := by
  intro s₁ w
  induction w generalizing s₁ with
  | nil => rfl
  | cons a w ih =>
      rw [evalWord_cons, evalWord_cons]
      dsimp [composeCospan, unitProtocol, passthroughWiring]
      rw [bool_and_true_right (M₁.en s₁ a)]
      cases M₁.en s₁ a with
      | false => rfl
      | true  => rw [ih (M₁.step s₁ a)]

/-- A local checkpoint map `q₁ : S₁ → Q₁` is universally composable if merging `q₁ s₁ = q₁ s₁'`
    preserves global behavior across every boundary-respecting partner `(M₂, W)`. -/
def UniversallyComposable {S₁ A₁ Out₁ Eff₁ Q₁ : Type}
    (M₁ : GuardedProtocol S₁ A₁ Out₁ Eff₁) (q₁ : S₁ → Q₁) : Prop :=
  ∀ (S₂ A₂ Out₂ Eff₂ A_glob Obs_glob Eff_glob : Type)
    (M₂ : GuardedProtocol S₂ A₂ Out₂ Eff₂)
    (W  : CospanWiring A_glob A₁ Out₁ Eff₁ A₂ Out₂ Eff₂ Obs_glob Eff_glob)
    (s₁ s₁' : S₁) (s₂ : S₂),
      q₁ s₁ = q₁ s₁' → NerodeEquiv (composeCospan M₁ M₂ W) (s₁, s₂) (s₁', s₂)

/-- **Theorem C1 (Part 2 — Contextual Full Abstraction)**:
    A local representation map `q₁` survives composition with all boundary-respecting
    environments if and only if its kernel refines guard-completed local `NerodeEquiv M₁`. -/
theorem theorem_C1_contextual_full_abstraction {S₁ A₁ Out₁ Eff₁ Q₁ : Type}
    (M₁ : GuardedProtocol S₁ A₁ Out₁ Eff₁) (q₁ : S₁ → Q₁) :
    UniversallyComposable M₁ q₁ ↔ (∀ s₁ s₁' : S₁, q₁ s₁ = q₁ s₁' → NerodeEquiv M₁ s₁ s₁') := by
  constructor
  · intro h_univ s₁ s₁' hq w
    have h_glob :=
      h_univ Unit A₁ Unit Unit A₁ Out₁ Eff₁
        (unitProtocol A₁) (passthroughWiring A₁ Out₁ Eff₁) s₁ s₁' () hq w
    rw [passthrough_evalWord M₁ s₁ w, passthrough_evalWord M₁ s₁' w] at h_glob
    exact h_glob
  · intro h_loc S₂ A₂ Out₂ Eff₂ A_glob Obs_glob Eff_glob M₂ W s₁ s₁' s₂ hq
    exact theorem_C1_cospan_congruence M₁ M₂ W (h_loc s₁ s₁' hq) (nerodeEquiv_refl M₂ s₂)

/-- Row equivalence of `V₁` induced by a cross-component relational contract `R ⊆ V₁ × V₂`. -/
def RelRowEquiv {V₁ V₂ : Type} (R : V₁ → V₂ → Bool) (u u' : V₁) : Prop :=
  ∀ v : V₂, R u v = R u' v

/-- Project a component's boundary output through a coarse quotient `π : Out₁ → RowClass`. -/
def mapProtocolObs {S A Out RowClass Eff : Type}
    (π : Out → RowClass) (M : GuardedProtocol S A Out Eff) :
    GuardedProtocol S A RowClass Eff where
  en   := M.en
  step := M.step
  obs  := fun s => π (M.obs s)
  eff  := M.eff

/-- **Theorem C1 (Part 3 — Cross-Component Relational Row-Quotient Sufficiency)**:
    When global observation and partner feedback depend on `M₁.obs` only through a cross-agent
    relation `R(f₁(o₁), f₂(o₂))` and row quotient `π` (`π u = π u' → RelRowEquiv R u u'`),
    local equivalence on the projected protocol `mapProtocolObs (π ∘ f₁) M₁` suffices globally. -/
theorem theorem_C1_relational_row_quotient
    {S₁ A₁ Out₁ Eff₁ S₂ A₂ Out₂ Eff₂ V₁ V₂ RowClass A_glob Eff_glob : Type}
    (M₁  : GuardedProtocol S₁ A₁ Out₁ Eff₁)
    (M₂  : GuardedProtocol S₂ A₂ Out₂ Eff₂)
    (f₁  : Out₁ → V₁)
    (f₂  : Out₂ → V₂)
    (R   : V₁ → V₂ → Bool)
    (π   : V₁ → RowClass)
    (hπ  : ∀ u u' : V₁, π u = π u' → RelRowEquiv R u u')
    (in₁ : A_glob → Out₂ → A₁)
    (in₂ : A_glob → RowClass → A₂)
    (efG : A_glob → Option Eff₁ → Option Eff₂ → Option Eff_glob)
    {s₁ s₁' : S₁} {s₂ : S₂}
    (h₁  : NerodeEquiv (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) s₁ s₁') :
    let W_rel : CospanWiring A_glob A₁ Out₁ Eff₁ A₂ Out₂ Eff₂ Bool Eff_glob :=
      { in₁     := in₁
        in₂     := fun a o₁ => in₂ a (π (f₁ o₁))
        obsGlob := fun o₁ o₂ => R (f₁ o₁) (f₂ o₂)
        effGlob := efG }
    NerodeEquiv (composeCospan M₁ M₂ W_rel) (s₁, s₂) (s₁', s₂) := by
  intro W_rel
  refine nerodeEquiv_of_bisim (composeCospan M₁ M₂ W_rel)
    (fun p q =>
      NerodeEquiv (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) p.1 q.1 ∧ p.2 = q.2)
    ?_ ⟨h₁, rfl⟩
  refine { obs_eq := ?_, en_eq := ?_, eff_eq := ?_, step_rel := ?_ }
  · intro p q hpq
    dsimp [composeCospan]
    have h_row : π (f₁ (M₁.obs p.1)) = π (f₁ (M₁.obs q.1)) :=
      nerodeEquiv_obs (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) hpq.1
    rw [hpq.2]
    exact hπ (f₁ (M₁.obs p.1)) (f₁ (M₁.obs q.1)) h_row (f₂ (M₂.obs q.2))
  · intro p q hpq a
    dsimp [composeCospan]
    have h_row : π (f₁ (M₁.obs p.1)) = π (f₁ (M₁.obs q.1)) :=
      nerodeEquiv_obs (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) hpq.1
    have h_en₁ :=
      nerodeEquiv_en (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) hpq.1
        (in₁ a (M₂.obs q.2))
    dsimp [mapProtocolObs] at h_en₁
    rw [hpq.2, h_row, h_en₁]
  · intro p q hpq a hen
    dsimp [composeCospan] at hen ⊢
    have ⟨hen₁, _⟩ := bool_and_true hen
    have h_row : π (f₁ (M₁.obs p.1)) = π (f₁ (M₁.obs q.1)) :=
      nerodeEquiv_obs (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) hpq.1
    have h_eff₁ :=
      nerodeEquiv_eff (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) hpq.1
        (in₁ a (M₂.obs p.2)) hen₁
    dsimp [mapProtocolObs] at h_eff₁
    rw [h_eff₁, hpq.2, h_row]
  · intro p q hpq a hen
    dsimp [composeCospan] at hen ⊢
    have ⟨hen₁, _⟩ := bool_and_true hen
    have h_row : π (f₁ (M₁.obs p.1)) = π (f₁ (M₁.obs q.1)) :=
      nerodeEquiv_obs (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) hpq.1
    constructor
    · rw [← hpq.2]
      exact nerodeEquiv_step (mapProtocolObs (fun o₁ => π (f₁ o₁)) M₁) hpq.1
        (in₁ a (M₂.obs p.2)) hen₁
    · rw [hpq.2, h_row]


/-! ## Section 3: Theorem M1 — Interface Evolution, Migration & Hydration Lower Bounds -/

/-- Checkpoint soundness on a reachable state predicate `Reach`. -/
def CheckpointSoundOn {S A Obs Eff Q : Type}
    (M : GuardedProtocol S A Obs Eff) (Reach : S → Prop) (q : S → Q) : Prop :=
  ∀ s t : S, Reach s → Reach t → q s = q t → NerodeEquiv M s t

/-- Sub-interface embedding `M_old ↪ M_new` (adding actions while keeping existing semantics). -/
structure InterfaceEmbedding {S A_old A_new Obs Eff : Type}
    (M_old : GuardedProtocol S A_old Obs Eff)
    (M_new : GuardedProtocol S A_new Obs Eff) where
  embed   : A_old → A_new
  obs_eq  : ∀ s : S, M_new.obs s = M_old.obs s
  en_eq   : ∀ (s : S) (a : A_old), M_new.en s (embed a) = M_old.en s a
  step_eq : ∀ (s : S) (a : A_old), M_new.step s (embed a) = M_old.step s a
  eff_eq  : ∀ (s : S) (a : A_old), M_new.eff s (embed a) = M_old.eff s a

theorem evalWord_embed {S A_old A_new Obs Eff : Type}
    {M_old : GuardedProtocol S A_old Obs Eff}
    {M_new : GuardedProtocol S A_new Obs Eff}
    (ι : InterfaceEmbedding M_old M_new) :
    ∀ (s : S) (w : List A_old),
      evalWord M_new s (w.map ι.embed) = evalWord M_old s w := by
  intro s w
  induction w generalizing s with
  | nil =>
      dsimp [List.map]
      rw [evalWord_nil, evalWord_nil, ι.obs_eq s]
  | cons a w ih =>
      dsimp [List.map]
      rw [evalWord_cons, evalWord_cons, ι.en_eq s a]
      cases M_old.en s a with
      | false => rfl
      | true  => rw [ι.eff_eq s a, ι.step_eq s a, ih (M_old.step s a)]

/-- **Theorem M1 (Part 1 — Monotonicity of Interface Expansion)**:
    Adding actions to an interface strictly refines Nerode equivalence (`≡_{I_new} ⊆ ≡_{I_old}`). -/
theorem theorem_M1_interface_expansion_refines {S A_old A_new Obs Eff : Type}
    {M_old : GuardedProtocol S A_old Obs Eff}
    {M_new : GuardedProtocol S A_new Obs Eff}
    (ι : InterfaceEmbedding M_old M_new) {s t : S}
    (h_new : NerodeEquiv M_new s t) : NerodeEquiv M_old s t := by
  intro w
  rw [← evalWord_embed ι s w, ← evalWord_embed ι t w]
  exact h_new (w.map ι.embed)

/-- **Theorem M1 (Part 2 — External Hydration Migration Characterization)**:
    Given yesterday's checkpoint `q_old : S → Q_old`, an external retained store `ext : S → E`,
    and a minimal (faithful) target checkpoint `q_new : S → Q_new` for today's interface `M_new`,
    a lossless migration `μ : Q_old × E → Q_new` exists on `Reach` iff `ker(q_old) ∩ ker(ext)`
    refines `NerodeEquiv M_new` on `Reach`. -/
open Classical in
theorem theorem_M1_hydrated_migration_iff
    {S A_new Obs_new Eff_new Q_old Q_new E : Type}
    (M_new    : GuardedProtocol S A_new Obs_new Eff_new)
    (Reach    : S → Prop)
    (q_old    : S → Q_old)
    (q_new    : S → Q_new)
    (ext      : S → E)
    (defaultQ : Q_new)
    (h_faith  : ∀ s t : S, Reach s → Reach t → (q_new s = q_new t ↔ NerodeEquiv M_new s t)) :
    (∃ μ : Q_old × E → Q_new, ∀ s : S, Reach s → μ (q_old s, ext s) = q_new s) ↔
    (∀ s t : S, Reach s → Reach t → q_old s = q_old t → ext s = ext t →
      NerodeEquiv M_new s t) := by
  constructor
  · intro h_ex s t hs ht hq he
    cases h_ex with
    | intro μ hμ =>
        apply (h_faith s t hs ht).mp
        rw [← hμ s hs, ← hμ t ht, hq, he]
  · intro h_ker
    refine ⟨fun pair =>
      if h : ∃ s : S, Reach s ∧ q_old s = pair.1 ∧ ext s = pair.2 then
        q_new (Classical.choose h)
      else
        defaultQ, ?_⟩
    intro s hs
    have hex : ∃ s' : S, Reach s' ∧ q_old s' = q_old s ∧ ext s' = ext s :=
      ⟨s, hs, rfl, rfl⟩
    rw [dif_pos hex]
    have hspec := Classical.choose_spec hex
    exact (h_faith (Classical.choose hex) s hspec.1 hs).mpr
      (h_ker (Classical.choose hex) s hspec.1 hs hspec.2.1 hspec.2.2)

/-- **Theorem M1 (Part 3 — Pure In-Place Migration Special Case, `E = Unit`)**:
    In-place migration `μ : Q_old → Q_new` without an external store exists iff yesterday's
    checkpoint `q_old` is already sound for today's expanded interface `M_new`. -/
open Classical in
theorem theorem_M1_inplace_migration_iff
    {S A_new Obs_new Eff_new Q_old Q_new : Type}
    (M_new    : GuardedProtocol S A_new Obs_new Eff_new)
    (Reach    : S → Prop)
    (q_old    : S → Q_old)
    (q_new    : S → Q_new)
    (defaultQ : Q_new)
    (h_faith  : ∀ s t : S, Reach s → Reach t → (q_new s = q_new t ↔ NerodeEquiv M_new s t)) :
    (∃ μ : Q_old → Q_new, ∀ s : S, Reach s → μ (q_old s) = q_new s) ↔
    CheckpointSoundOn M_new Reach q_old := by
  constructor
  · intro h_ex s t hs ht hq
    cases h_ex with
    | intro μ hμ =>
        apply (h_faith s t hs ht).mp
        rw [← hμ s hs, ← hμ t ht, hq]
  · intro h_sound
    have h_hyd :=
      (theorem_M1_hydrated_migration_iff M_new Reach q_old q_new (fun _ => ()) defaultQ h_faith).mpr
        (fun s t hs ht hq _ => h_sound s t hs ht hq)
    cases h_hyd with
    | intro μ hμ =>
        exact ⟨fun q => μ (q, ()), fun s hs => hμ s hs⟩

/-- **Theorem M1 (Part 4 — Constructive Fiber-Splitting Cardinality Lower Bound)**:
    If an interface expansion splits a single old checkpoint fiber `q₀` into `c` pairwise
    `M_new`-distinguishable reachable states `f : Fin c → S`, any valid hydration source
    `ext : S → E` must take at least `c` distinct values (injective on `Fin c`), forcing
    at least `⌈log₂ c⌉` retained bits. -/
theorem theorem_M1_hydration_fiber_injective
    {S A_new Obs_new Eff_new Q_old E : Type}
    (M_new    : GuardedProtocol S A_new Obs_new Eff_new)
    (Reach    : S → Prop)
    (q_old    : S → Q_old)
    (ext      : S → E)
    (h_hyd    : ∀ s t : S, Reach s → Reach t → q_old s = q_old t → ext s = ext t →
                  NerodeEquiv M_new s t)
    {c : Nat} (q₀ : Q_old) (f : Fin c → S)
    (h_reach  : ∀ i : Fin c, Reach (f i))
    (h_fiber  : ∀ i : Fin c, q_old (f i) = q₀)
    (h_sep    : ∀ i j : Fin c, NerodeEquiv M_new (f i) (f j) → i = j) :
    ∀ i j : Fin c, ext (f i) = ext (f j) → i = j := by
  intro i j hext
  have hq : q_old (f i) = q_old (f j) := by rw [h_fiber i, h_fiber j]
  exact h_sep i j (h_hyd (f i) (f j) (h_reach i) (h_reach j) hq hext)


/-! ## Section 4: Concrete Kernel Verification of `lang.pdf`'s `Approval` (2 -> 5 -> 6 States) -/

/-- Projection of terminal observation at continuation `w` for replay refutations. -/
def obsAt {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff) (s : S) (w : List A) :
    Option Obs :=
  match evalWord M s w with
  | none        => none
  | some (_, o) => some o

theorem obsAt_eq_of_nerode {S A Obs Eff : Type} (M : GuardedProtocol S A Obs Eff)
    {s t : S} (h : NerodeEquiv M s t) (w : List A) : obsAt M s w = obsAt M t w := by
  unfold obsAt
  rw [h w]

def boolDiff : Bool → Bool → Bool
  | true,  false => true
  | false, true  => true
  | _,     _     => false

/-- Executable finite witness-list separator for kernel-decided inequivalence proofs. -/
def separatedBy {S A Eff : Type} (M : GuardedProtocol S A Bool Eff)
    (s t : S) : List (List A) → Bool
  | [] => false
  | w :: ws =>
      match obsAt M s w, obsAt M t w with
      | some b₁, some b₂ =>
          match boolDiff b₁ b₂ with
          | true  => true
          | false => separatedBy M s t ws
      | _, _ => separatedBy M s t ws

theorem separatedBy_cons {S A Eff : Type} (M : GuardedProtocol S A Bool Eff)
    (s t : S) (w : List A) (ws : List (List A)) :
    separatedBy M s t (w :: ws) =
      match obsAt M s w, obsAt M t w with
      | some b₁, some b₂ =>
          match boolDiff b₁ b₂ with
          | true  => true
          | false => separatedBy M s t ws
      | _, _ => separatedBy M s t ws := rfl

theorem absurd_separatedBy {S A Eff : Type} (M : GuardedProtocol S A Bool Eff)
    {s t : S} (h : NerodeEquiv M s t) :
    ∀ (ws : List (List A)), separatedBy M s t ws = true → False := by
  intro ws
  induction ws with
  | nil =>
      intro hd
      exact Bool.noConfusion hd
  | cons w ws ih =>
      have hw : obsAt M s w = obsAt M t w := obsAt_eq_of_nerode M h w
      rw [separatedBy_cons, hw]
      cases obsAt M t w with
      | none => exact ih
      | some b =>
          cases b
          · exact ih
          · exact ih

inductive Version where
  | v1 | v2
  deriving DecidableEq, Repr

abbrev ApprovalState := Version × Option Version

def eqVersion : Version → Version → Bool
  | .v1, .v1 => true
  | .v2, .v2 => true
  | _,   _   => false

def mayExecute : ApprovalState → Bool
  | (t, some a) => eqVersion a t
  | (_, none)   => false

inductive ActI1 where
  | approve | revoke
  deriving DecidableEq, Repr

inductive ActI2 where
  | select (v : Version)
  | revoke
  deriving DecidableEq, Repr

inductive ActI3 where
  | select (v : Version)
  | approve
  | revoke
  deriving DecidableEq, Repr

def approvalI1 : GuardedProtocol ApprovalState ActI1 Bool Unit where
  en   := fun _ _ => true
  step := fun p act =>
            match act with
            | .approve => (p.1, some p.1)
            | .revoke  => (p.1, none)
  obs  := mayExecute
  eff  := fun _ _ => none

def approvalI2 : GuardedProtocol ApprovalState ActI2 Bool Unit where
  en   := fun _ _ => true
  step := fun p act =>
            match act with
            | .select v => (v, p.2)
            | .revoke   => (p.1, none)
  obs  := mayExecute
  eff  := fun _ _ => none

def approvalI3 : GuardedProtocol ApprovalState ActI3 Bool Unit where
  en   := fun _ _ => true
  step := fun p act =>
            match act with
            | .select v => (v, p.2)
            | .approve  => (p.1, some p.1)
            | .revoke   => (p.1, none)
  obs  := mayExecute
  eff  := fun _ _ => none

/-- Stage 1 (`I₁ = {approve, revoke}`): `store only may_execute` (2 classes, 1 bit) is sound. -/
theorem approval_I1_bool_checkpoint_sound :
    ∀ s s' : ApprovalState, mayExecute s = mayExecute s' → NerodeEquiv approvalI1 s s' := by
  intro s s' h
  refine nerodeEquiv_of_bisim approvalI1 (fun x y => mayExecute x = mayExecute y) ?_ h
  refine { obs_eq := fun hxy => hxy, en_eq := fun _ _ => rfl, eff_eq := fun _ _ _ => rfl, step_rel := ?_ }
  intro x y _ a _
  cases x with
  | mk tx ax =>
      cases y with
      | mk ty ay =>
          cases a <;> cases tx <;> cases ty <;> rfl

/-- Stage 2 (`I₂ = {select, revoke}`): exact 5-class minimal quotient (`target` forgotten when `none`). -/
inductive CheckpointI2 where
  | unapproved
  | approved (target : Version) (app : Version)
  deriving DecidableEq, Repr

def checkpointI2 : ApprovalState → CheckpointI2
  | (_, none)    => .unapproved
  | (t, some ap) => .approved t ap

def witnessesI2 : List (List ActI2) :=
  [[], [.select .v1], [.select .v2]]

theorem approval_I2_checkpoint5_iff (s s' : ApprovalState) :
    checkpointI2 s = checkpointI2 s' ↔ NerodeEquiv approvalI2 s s' := by
  constructor
  · intro h
    refine nerodeEquiv_of_bisim approvalI2 (fun x y => checkpointI2 x = checkpointI2 y) ?_ h
    refine { obs_eq := ?_, en_eq := fun _ _ => rfl, eff_eq := fun _ _ _ => rfl, step_rel := ?_ }
    · intro x y hxy
      cases x with
      | mk tx ax =>
          cases y with
          | mk ty ay =>
              cases ax with
              | none =>
                  cases ay with
                  | none    => rfl
                  | some vy => exact CheckpointI2.noConfusion hxy
              | some vx =>
                  cases ay with
                  | none    => exact CheckpointI2.noConfusion hxy
                  | some vy =>
                      dsimp [checkpointI2] at hxy
                      injection hxy with htx hvx
                      subst htx
                      subst hvx
                      rfl
    · intro x y hxy a _
      cases a with
      | revoke => rfl
      | select v =>
          cases x with
          | mk tx ax =>
              cases y with
              | mk ty ay =>
                  cases ax with
                  | none =>
                      cases ay with
                      | none    => rfl
                      | some vy => exact CheckpointI2.noConfusion hxy
                  | some vx =>
                      cases ay with
                      | none    => exact CheckpointI2.noConfusion hxy
                      | some vy =>
                          dsimp [checkpointI2] at hxy
                          injection hxy with _ hvx
                          subst hvx
                          rfl
  · intro h
    cases s with
    | mk t₁ ap₁ =>
        cases s' with
        | mk t₂ ap₂ =>
            cases t₁ <;> cases t₂ <;>
              (cases ap₁ with | none => _ | some v₁ => cases v₁) <;>
              (cases ap₂ with | none => _ | some v₂ => cases v₂) <;>
              first | rfl | exact False.elim (absurd_separatedBy approvalI2 h witnessesI2 rfl)

/-- Stage 3 (`I₃` full `Approval`): `(v1, none)` and `(v2, none)` agree on `[]` and EVERY
    depth-1 continuation, yet split at depth 2 under `[approve, select v1]`. -/
theorem approval_I3_depth1_indistinguishable (a : ActI3) :
    evalWord approvalI3 (.v1, none) [a] = evalWord approvalI3 (.v2, none) [a] := by
  cases a with
  | select v => cases v <;> rfl
  | approve  => rfl
  | revoke   => rfl

theorem approval_I3_depth2_replay_splits :
    obsAt approvalI3 (.v1, none) [.approve, .select .v1] = some true ∧
    obsAt approvalI3 (.v2, none) [.approve, .select .v1] = some false :=
  ⟨rfl, rfl⟩

def witnessesI3 : List (List ActI3) :=
  [[], [.select .v1], [.select .v2], [.approve, .select .v1]]

/-- Under `I₃`, all 6 raw states are pairwise Nerode-inequivalent (`⌈log₂ 6⌉ = 3` bits minimal). -/
theorem approval_I3_minimal_six_states (s s' : ApprovalState) :
    s = s' ↔ NerodeEquiv approvalI3 s s' := by
  constructor
  · intro h
    subst h
    exact nerodeEquiv_refl approvalI3 s
  · intro h
    cases s with
    | mk t₁ ap₁ =>
        cases s' with
        | mk t₂ ap₂ =>
            cases t₁ <;> cases t₂ <;>
              (cases ap₁ with | none => _ | some v₁ => cases v₁) <;>
              (cases ap₂ with | none => _ | some v₂ => cases v₂) <;>
              first | rfl | exact False.elim (absurd_separatedBy approvalI3 h witnessesI3 rfl)

/-- Neither `store only may_execute` (1 bit) nor `I₂`'s 5-state checkpoint can migrate in-place
    to `I₃`; hydrating with 1 retained `target` bit (`ext s := s.1`) repairs migration. -/
theorem approval_I3_rejects_bool_checkpoint :
    ¬ CheckpointSoundOn approvalI3 (fun _ => True) mayExecute := by
  intro h_sound
  have h_eq : NerodeEquiv approvalI3 (.v1, none) (.v2, none) :=
    h_sound (.v1, none) (.v2, none) True.intro True.intro rfl
  exact absurd_separatedBy approvalI3 h_eq [[.approve, .select .v1]] rfl

theorem approval_I2_to_I3_no_inplace_migration :
    ¬ (∃ μ : CheckpointI2 → ApprovalState, ∀ s : ApprovalState, μ (checkpointI2 s) = s) := by
  intro h_ex
  cases h_ex with
  | intro μ hμ =>
      have h_eq : (.v1, (none : Option Version)) = (.v2, none) := by
        rw [← hμ (.v1, none), ← hμ (.v2, none)]
        rfl
      injection h_eq with hv _
      exact Version.noConfusion hv

def hydrateI2ToI3 : CheckpointI2 × Version → ApprovalState
  | (.unapproved, t)     => (t, none)
  | (.approved t ap, _)  => (t, some ap)

theorem approval_I2_to_I3_hydrated_by_target (s : ApprovalState) :
    hydrateI2ToI3 (checkpointI2 s, s.1) = s := by
  cases s with
  | mk t ap =>
      cases ap <;> rfl


/-! ## Section 5: Theorem C2 — Z2-Graded Real 45°-Cone Composition & Gate Parity Monoid -/

/-- Z2-graded transpose-parity state signature `(d_+, d_-)`:
    `even` counts locally observable symmetric coordinates (`P^T = +P`),
    `odd` counts locally dark skew-symmetric coordinates (`P^T = -P`). -/
structure GradedDim where
  even : Nat
  odd  : Nat
  deriving DecidableEq, Repr

theorem GradedDim.ext {g₁ g₂ : GradedDim} (he : g₁.even = g₂.even) (ho : g₁.odd = g₂.odd) :
    g₁ = g₂ := by
  cases g₁
  cases g₂
  dsimp at he ho
  subst he
  subst ho
  rfl

/-- Coherent bidirectional real-port composition (`⊗_{Z2}`):
    two odd modes pair into an even globally observable relational invariant (`Y ⊗ Y`). -/
def gradedMul (g₁ g₂ : GradedDim) : GradedDim where
  even := g₁.even * g₂.even + g₁.odd * g₂.odd
  odd  := g₁.even * g₂.odd  + g₁.odd * g₂.even

/-- Classical or unidirectional boundary projection (`Π_+`), blocking odd-parity coherence. -/
def classicalProj (g : GradedDim) : GradedDim where
  even := g.even
  odd  := 0

/-- Composition across a classical / unidirectional wire. -/
def composeAcrossClassical (g₁ g₂ : GradedDim) : GradedDim :=
  gradedMul (classicalProj g₁) (classicalProj g₂)

/-- Single real 45°-cone rebit module (`{I, X, Z}` even of dim 3; `{Y}` odd of dim 1). -/
def realRebitGrade : GradedDim where
  even := 3
  odd  := 1

/-- Graded dimension of an `m`-cell bidirectionally connected real-cone component. -/
def componentGrade : Nat → GradedDim
  | 0     => { even := 1, odd := 0 }
  | m + 1 => gradedMul (componentGrade m) realRebitGrade

/-- Graded dimension across classical-wire-separated components of sizes `comps`. -/
def graphGrade : List Nat → GradedDim
  | []      => { even := 1, odd := 0 }
  | m :: ms => composeAcrossClassical (componentGrade m) (graphGrade ms)

def graphObsDim (comps : List Nat) : Nat :=
  (graphGrade comps).even

theorem nat_add_four_swap (x y z w : Nat) : (x + y) + (z + w) = (x + z) + (w + y) := by
  rw [Nat.add_assoc x y (z + w)]
  rw [Nat.add_comm y (z + w)]
  rw [Nat.add_assoc z w y]
  rw [← Nat.add_assoc x z (w + y)]

theorem two_mul_nat (n : Nat) : 2 * n = n + n := by
  calc 2 * n
    _ = (1 + 1) * n   := rfl
    _ = 1 * n + 1 * n := Nat.right_distrib 1 1 n
    _ = n + n         := by rw [Nat.one_mul, Nat.one_mul]

theorem gradedMul_comm (a b : GradedDim) : gradedMul a b = gradedMul b a := by
  apply GradedDim.ext
  · dsimp [gradedMul]
    rw [Nat.mul_comm a.even b.even, Nat.mul_comm a.odd b.odd]
  · dsimp [gradedMul]
    rw [Nat.mul_comm a.even b.odd, Nat.mul_comm a.odd b.even, Nat.add_comm]

theorem gradedMul_assoc (a b c : GradedDim) :
    gradedMul (gradedMul a b) c = gradedMul a (gradedMul b c) := by
  apply GradedDim.ext
  · dsimp [gradedMul]
    rw [Nat.right_distrib, Nat.right_distrib,
        Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc]
    rw [nat_add_four_swap
          (a.even * (b.even * c.even)) (a.odd * (b.odd * c.even))
          (a.even * (b.odd * c.odd))   (a.odd * (b.even * c.odd))]
    rw [← Nat.left_distrib a.even (b.even * c.even) (b.odd * c.odd),
        ← Nat.left_distrib a.odd  (b.even * c.odd)  (b.odd * c.even)]
  · dsimp [gradedMul]
    rw [Nat.right_distrib, Nat.right_distrib,
        Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc]
    rw [nat_add_four_swap
          (a.even * (b.even * c.odd))  (a.odd * (b.odd * c.odd))
          (a.even * (b.odd * c.even))  (a.odd * (b.even * c.even))]
    rw [← Nat.left_distrib a.even (b.even * c.odd)  (b.odd * c.even),
        ← Nat.left_distrib a.odd  (b.even * c.even) (b.odd * c.odd)]

theorem step_sum_algebra (e o q : Nat) (ih : e + o = q) :
    (e * 3 + o * 1) + (e * 1 + o * 3) = q * 4 := by
  calc (e * 3 + o * 1) + (e * 1 + o * 3)
    _ = (e * 3 + e * 1) + (o * 3 + o * 1) :=
          nat_add_four_swap (e * 3) (o * 1) (e * 1) (o * 3)
    _ = e * (3 + 1) + o * (3 + 1) := by
          rw [← Nat.left_distrib e 3 1, ← Nat.left_distrib o 3 1]
    _ = (e + o) * (3 + 1) := by
          rw [← Nat.right_distrib e o (3 + 1)]
    _ = q * 4 := by
          rw [ih]

theorem step_diff_algebra (e o p : Nat) (ih : e = o + p) :
    e * 3 + o * 1 = (e * 1 + o * 3) + p * 2 := by
  calc e * 3 + o * 1
    _ = (o + p) * 3 + o * 1               := by rw [ih]
    _ = (o * 3 + p * 3) + o * 1           := by rw [Nat.right_distrib o p 3]
    _ = (o * 3 + p * (1 + 2)) + o * 1     := rfl
    _ = (o * 3 + (p * 1 + p * 2)) + o * 1 := by rw [Nat.left_distrib p 1 2]
    _ = ((o * 3 + p * 1) + p * 2) + o * 1 := by rw [← Nat.add_assoc (o * 3) (p * 1) (p * 2)]
    _ = (o * 3 + p * 1) + (p * 2 + o * 1) := by rw [Nat.add_assoc (o * 3 + p * 1) (p * 2) (o * 1)]
    _ = (p * 1 + o * 3) + (o * 1 + p * 2) := by
          rw [Nat.add_comm (o * 3) (p * 1), Nat.add_comm (p * 2) (o * 1)]
    _ = ((p * 1 + o * 3) + o * 1) + p * 2 := by
          rw [← Nat.add_assoc (p * 1 + o * 3) (o * 1) (p * 2)]
    _ = ((o * 1 + p * 1) + o * 3) + p * 2 := by
          rw [Nat.add_assoc (p * 1) (o * 3) (o * 1),
              Nat.add_comm (o * 3) (o * 1),
              ← Nat.add_assoc (p * 1) (o * 1) (o * 3),
              Nat.add_comm (p * 1) (o * 1)]
    _ = ((o + p) * 1 + o * 3) + p * 2     := by rw [← Nat.right_distrib o p 1]
    _ = (e * 1 + o * 3) + p * 2           := by rw [← ih]

theorem componentGrade_sum (m : Nat) :
    (componentGrade m).even + (componentGrade m).odd = 4 ^ m := by
  induction m with
  | zero      => rfl
  | succ m ih => exact step_sum_algebra (componentGrade m).even (componentGrade m).odd (4 ^ m) ih

theorem componentGrade_even_eq_odd_add (m : Nat) :
    (componentGrade m).even = (componentGrade m).odd + 2 ^ m := by
  induction m with
  | zero      => rfl
  | succ m ih => exact step_diff_algebra (componentGrade m).even (componentGrade m).odd (2 ^ m) ih

/-- **Theorem C2 (Part 1 — Closed-Form Real 45°-Cone Component Law)**:
    For every bidirectionally coupled `m`-rebit component, `2 * D_+(m) = 4^m + 2^m`
    and `2 * D_-(m) + 2^m = 4^m`. -/
theorem theorem_C2_two_mul_even (m : Nat) :
    2 * (componentGrade m).even = 4 ^ m + 2 ^ m := by
  calc 2 * (componentGrade m).even
    _ = (componentGrade m).even + (componentGrade m).even :=
          two_mul_nat (componentGrade m).even
    _ = (componentGrade m).even + ((componentGrade m).odd + 2 ^ m) :=
          congrArg (Nat.add (componentGrade m).even) (componentGrade_even_eq_odd_add m)
    _ = ((componentGrade m).even + (componentGrade m).odd) + 2 ^ m :=
          (Nat.add_assoc (componentGrade m).even (componentGrade m).odd (2 ^ m)).symm
    _ = 4 ^ m + 2 ^ m :=
          congrArg (fun x => x + 2 ^ m) (componentGrade_sum m)

theorem theorem_C2_two_mul_odd (m : Nat) :
    2 * (componentGrade m).odd + 2 ^ m = 4 ^ m := by
  calc 2 * (componentGrade m).odd + 2 ^ m
    _ = ((componentGrade m).odd + (componentGrade m).odd) + 2 ^ m :=
          congrArg (fun x => x + 2 ^ m) (two_mul_nat (componentGrade m).odd)
    _ = (componentGrade m).odd + ((componentGrade m).odd + 2 ^ m) :=
          Nat.add_assoc (componentGrade m).odd (componentGrade m).odd (2 ^ m)
    _ = (componentGrade m).odd + (componentGrade m).even :=
          congrArg (Nat.add (componentGrade m).odd) (componentGrade_even_eq_odd_add m).symm
    _ = (componentGrade m).even + (componentGrade m).odd :=
          Nat.add_comm (componentGrade m).odd (componentGrade m).even
    _ = 4 ^ m :=
          componentGrade_sum m

/-- **Theorem C2 (Part 2 — The `10 - 9 = 1` Naive Local Quotient Anomaly & `m = 1..4` Table)**:
    Naive product of local observable dimensions gives `3 * 3 = 9`, missing the `Y ⊗ Y`
    relational parity coordinate (`10 = 9 + 1`). -/
theorem theorem_C2_two_cell_parity_anomaly :
    (componentGrade 2).even = (componentGrade 1).even * (componentGrade 1).even + 1 ∧
    ((componentGrade 1).even, (componentGrade 2).even,
     (componentGrade 3).even, (componentGrade 4).even) = (3, 10, 36, 136) :=
  ⟨rfl, rfl⟩

/-- **Theorem C2 (Part 3 — `O(|V|)` Multi-Component Factorization Across Classical Wires)**:
    Across classical/unidirectional boundaries (`Π_+`), observable dimensions multiply cleanly
    component-by-component without enumerating `4^(∑ m_ℓ)`. -/
theorem theorem_C2_graphObsDim_cons (m : Nat) (ms : List Nat) :
    graphObsDim (m :: ms) = (componentGrade m).even * graphObsDim ms :=
  Nat.add_zero ((componentGrade m).even * graphObsDim ms)

theorem theorem_C2_graphObsDim_eq_foldr (comps : List Nat) :
    graphObsDim comps = comps.foldr (fun m acc => (componentGrade m).even * acc) 1 := by
  induction comps with
  | nil         => rfl
  | cons m ms ih =>
      rw [theorem_C2_graphObsDim_cons m ms, ih]
      rfl

/-- Abstract ring with transpose/adjoint anti-involution `tr` (`(x * y)^T = y^T * x^T`). -/
structure InvolutiveRing (A : Type) where
  mul       : A → A → A
  one       : A
  neg       : A → A
  tr        : A → A
  mul_assoc : ∀ x y z : A, mul (mul x y) z = mul x (mul y z)
  one_mul   : ∀ x : A, mul one x = x
  mul_one   : ∀ x : A, mul x one = x
  neg_neg   : ∀ x : A, neg (neg x) = x
  mul_neg   : ∀ x y : A, mul x (neg y) = neg (mul x y)
  neg_mul   : ∀ x y : A, mul (neg x) y = neg (mul x y)
  tr_one    : tr one = one
  tr_mul    : ∀ x y : A, tr (mul x y) = mul (tr y) (tr x)

/-- Congruence action `U Q U^T`. -/
def conjTranspose {A : Type} (R : InvolutiveRing A) (u q : A) : A :=
  R.mul (R.mul u q) (R.tr u)

/-- Representation transformation `u` preserves relational parity observable `q` (`U Q U^T = ±Q`). -/
def PreservesParity {A : Type} (R : InvolutiveRing A) (q u : A) : Prop :=
  conjTranspose R u q = q ∨ conjTranspose R u q = R.neg q

theorem conjTranspose_comp {A : Type} (R : InvolutiveRing A) (v u q : A) :
    conjTranspose R (R.mul v u) q = conjTranspose R v (conjTranspose R u q) := by
  unfold conjTranspose
  calc R.mul (R.mul (R.mul v u) q) (R.tr (R.mul v u))
    _ = R.mul (R.mul v (R.mul u q)) (R.mul (R.tr u) (R.tr v)) := by
          rw [R.mul_assoc v u q, R.tr_mul v u]
    _ = R.mul (R.mul (R.mul v (R.mul u q)) (R.tr u)) (R.tr v) :=
          (R.mul_assoc (R.mul v (R.mul u q)) (R.tr u) (R.tr v)).symm
    _ = R.mul (R.mul v (R.mul (R.mul u q) (R.tr u))) (R.tr v) :=
          congrArg (fun x => R.mul x (R.tr v)) (R.mul_assoc v (R.mul u q) (R.tr u))

theorem conjTranspose_neg {A : Type} (R : InvolutiveRing A) (v q : A) :
    conjTranspose R v (R.neg q) = R.neg (conjTranspose R v q) := by
  unfold conjTranspose
  calc R.mul (R.mul v (R.neg q)) (R.tr v)
    _ = R.mul (R.neg (R.mul v q)) (R.tr v) :=
          congrArg (fun x => R.mul x (R.tr v)) (R.mul_neg v q)
    _ = R.neg (R.mul (R.mul v q) (R.tr v)) :=
          R.neg_mul (R.mul v q) (R.tr v)

/-- **Theorem C2 (Part 4 — Compositional Closure of Gate Parity Certificates `U Q U^T = ±Q`)**:
    Parity-preserving representation transforms contain `1` and compose under multiplication. -/
theorem theorem_C2_preservesParity_one {A : Type} (R : InvolutiveRing A) (q : A) :
    PreservesParity R q R.one := by
  left
  unfold conjTranspose
  rw [R.one_mul q, R.tr_one, R.mul_one q]

theorem theorem_C2_preservesParity_comp {A : Type} (R : InvolutiveRing A) (q v u : A)
    (hv : PreservesParity R q v) (hu : PreservesParity R q u) :
    PreservesParity R q (R.mul v u) := by
  cases hu with
  | inl hu_pos =>
      cases hv with
      | inl hv_pos =>
          left
          rw [conjTranspose_comp R v u q, hu_pos, hv_pos]
      | inr hv_neg =>
          right
          rw [conjTranspose_comp R v u q, hu_pos, hv_neg]
  | inr hu_neg =>
      cases hv with
      | inl hv_pos =>
          right
          rw [conjTranspose_comp R v u q, hu_neg, conjTranspose_neg R v q, hv_pos]
      | inr hv_neg =>
          left
          rw [conjTranspose_comp R v u q, hu_neg, conjTranspose_neg R v q, hv_neg, R.neg_neg q]

end Obelisk.Compiler.CheckedForgetting
```

# **Part VI. Execution Roadmap & Master Vigilant Disposition Ledger**

## **6.1 Prioritized Next Actions**

1. **P0 — Build `oblc` Compiler MVP (\~500 LOC)**: Parse `.obl`, lower to `authorization-workflow.json` with guard-completed observations O\_full, emit minimal checkpoints \+ host Rust/Python/TypeScript state updaters, generate shortest BFS failure replays (`approve; select(v1)`), and run `oblc check-diff` across I₁ → I₂ → I₃ and `Registry ⋈ Authorizer`.  
2. **P1 — 4-Workflow Held-Out Migration Benchmark (`lang.pdf` §8)**: Validate engineering-effort reduction and regression detection across versioned approval, delegated capability handoffs, LLM compaction tool-gates in Φ\_ext, and durable retry sagas.  
3. **P1 (Math Lead) — General-k ≥ 4 Depth-2 Observable Witness ε(k, θ, λ) \> 0**: Construct an explicit length-≤2 probability witness over {I, A, B, AA, AB, BA, BB} defeating the 6-state depth-1 tag cheat for both the standalone math paper and `oblc`'s probabilistic backend.  
4. **P2 — Package Decoupled Deliverables**: Ship the standalone Sharp Reusable Memory mathematical manuscript (`BM-001`–`BM-006` \+ General-k \+ Theorem C2 \+ `CheckedForgetting.lean`) cleanly separated from `oblc` developer tooling, while keeping irregular-k-gon necessity, `BM-007` on (s\_★, 3^(−1/4)\], the constant-permanent bound max dim V \= 2n − 3, and the unproved TY F-symbol analogy parked in separate tracks.

## **6.2 Master Vigilant Disposition Ledger**

| Unit / Claim | Disposition | Authoritative Formal Status | Provenance |
| :---- | :---- | :---- | :---- |
| Pre-metric 45° cone Δ \= x² \+ z² − t², K\_∂ \= 1/2, Common Entropy Boundary, Shared-Port Commutator \[A,B\]² \= 0 | **Promoted** | Proved analytically & formalized in `Obelisk/Bridges/FortyFive.lean` | `emergent cone.pdf` §§I–III; `example-9.com` pp. 4–14, 52–63 |
| `Val4` \= B\[ℤ₂\] symplectic F₂⁴ seal audit: rank ≥ 2, achiral rank ∈ {2, 4} (`0x0609`, `0x8421`), chiral rank 3 (`0x8025`, `0x8420`) killed | **Promoted** | Kernel-verified (`no_sub_lagrangian_seal`, `seal_rank_and_chirality_audit`, `composite_universal_clash_free`) | `foam.pdf`; `example-9.com` pp. 15–26, 45–81 |
| Exterior-only sealed agents in Φ\_ext, cospan coupling, `.obl` surface language → Boundary IR → Rust `AgentSeal`/`PortWire` | **Promoted** | Authoritative architecture (`swap_remove` bug and "Lean 4 macro as everyday app DSL" superseded) | `frontier.pdf`; `Google Gemini 4.pdf` pp. 193–238; `lang.pdf` §§1, 7–8 |
| Real 45°-cone parity invariant Q \= Y ⊗ Y (10 − 9 \= 1\) & multi-component dimension ∏\_ℓ (4^(m\_ℓ) \+ 2^(m\_ℓ))/2 | **Promoted** | Proved in `BM-001` & formalized as ℤ₂-graded calculus in `CheckedForgetting.lean` §5 (Theorem C2) | `transcript_verbatim.md` (`BM-001`); `CheckedForgetting.lean` |
| `BM-004` Theorem 1 (A\_U⁻¹ \+ B\_V⁻¹ ≥ 4\) & separation region {a b ≤ 1/√3, a⁻² \+ b⁻² \< 4} where rank \= rank\_+ \= 3 \< k\_common \= 4 | **Promoted** | Proved without common-stationarity assumption; 24-entry tolerance ε \= λ/375 | `transcript_verbatim.md` (`BM-003`, `BM-004`) |
| `BM-005` & `BM-006` Gram bound λ\_min(G) ≤ 1/2, δ\_\*(s, λ) \= λ r\_s / 2 iff λ ≤ λ\_max(s), and phase transition s\_★ ≈ 0.753936165235 | **Promoted** | Complete closed-form analytic proof via 5-step rigidity and 2\|θ₁(s)\| − α₀(s) \= π/12 | `transcript_verbatim.md` (`BM-005`); Turn 2 (`BM-006`) |
| General-k falsifications: raw k ≥ 4 trace bounds, 6-state depth-1 tag cheat (δ\_{ℓ=1} \= 0), and super-harmonic rational 4-kite (70203/59405) | **Rejected** | Permanently retired with exact rational/permutation counterexamples | Turn 3 General-k audit (`inspect_counterexample.cpp`) |
| All-k sub-harmonic dihedral threshold r\_word(k, θ), Universal Cycle-Chord Rigidity, and Clifford Bott staircase 2^(r \+ 1 − ν(r)) | **Promoted** | Analytically proved for all k ≥ 3 (0 \< θ \< π/k) and all r ≥ 2 (ν(8) \= 4 Hamming bi-simplex) | Turn 3 General-k & Clifford proofs |
| Theorems C1 (cospan full abstraction) & M1 (hydrated migration \+ `Approval` 2 → 5 → 6 kernel proofs) | **Promoted** | Kernel-formalized in self-contained core Lean 4 with zero `sorry`s | `lang.pdf` §§2–8; `CheckedForgetting.lean` §§1–4 |
| `oblc` MVP implementation, general-k ≥ 4 depth-2 witness ε(k, θ, λ), irregular sub-harmonic necessity, `BM-007`, and perm(J\_n \+ X) \= n\! (2n − 3\) | **Deferred (Open)** | Prioritized in §6.1 (`oblc` MVP and depth-2 witness active; remaining three parked in reserve) | `lang.pdf` §8; `foam.pdf`; Turns 2–6 |

