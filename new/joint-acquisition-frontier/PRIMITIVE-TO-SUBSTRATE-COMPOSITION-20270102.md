# Obelisk: from primitive distinction to a composable causal substrate
January 2, 2027 UTC. Read alongside the [whole-board convergence](WHOLE-BOARD-CONVERGENCE-20270102.md), the [full historical theorem and program register](ALL-HISTORICAL-RESULTS-COMPOSITION-INDEX-20270101.md), and [historical composition](MASTER-HISTORICAL-COMPOSITION-20270101.md). This is a synthesis at the level of mathematical interfaces rather than another collection of recent proofs. Exact finite theorems below are proved here; they are not claims of a primitive derivation of Hilbert space or global novelty.

## I. The central object is not a gate, a measure, a vector, or a state

The central object should be **an admitted relational history and the distinctions its permitted continuations force**. Otherness and charge specify how two already available things can differ and act. The 32 words should describe and enact operations on those distinctions. The Obelisk algorithm should generate the smallest refinement needed when a proposed reading is insufficient. Its output is not yet a physical operation: admissibility, actual occurrence, persistence, and the ability to recompose the outcome are logically different.

The proper chain is:

1. primitive otherness, charge and actual available participants;
2. admitted combinations/turns, actual source-bearer continuity, and refusal;
3. exact pair/question orthogonality and force on nonempty fibres;
4. causal continuation closure (the same reading is reusable only if no admitted future distinguishes it);
5. the smallest surviving classical distinction and the smallest compatible signed representation, with source and occurrence records separately counted;
6. geometry as relations among admissible readings and their inverses; entropy as counting or valuation of genuinely possible alternatives; time and dynamics as actual ordered repeated enactment;
7. executable language/algorithm, compiled on the same admitted relations, compared to standard computation with all construction/read/restore costs;
8. physical quantum realization with independently tested coherence, charge and scale.

No step can be exchanged for a metaphor. There are two coupled arrows: **force determines which questions a given relation answers; enactment determines whether the required relation is actually produced and reusable**. The whole project depends on closing that loop.

## II. One exact common composition test, without presupposing probabilities

Take a finite set H of admitted histories, including intermediate histories at which operations and questions are required. Generate H and its permitted continuations from the original grammar, not from the desired answer. For the following representation test only, suppose a signed read is implemented by a pure record vector e_h and that specified updates must be reversible on the retained record. A classical deterministic record is a special case in which vectors are signed coordinate vectors.

Specify:
- a set D of unordered pairs of histories required to be perfectly distinguished by a retained read;
- a set C of pairs required to preserve a definite relative coherence, each with a specified complex overlap of modulus one (or real sign in a real representation);
- for every scheduled action a, a domain H_a of live input histories, a successor f_a:H_a→H, and unit-modulus multipliers z_a(h) in the proposed representation;
- when relevant, a common conserved additive charge, with its allowable sectors, not a free preparation or external record;
- further exact overlap data from any calibrated signed geometric reading, if those data are actually part of the contract.

Histories and prescribed pairs are combinatorial. No probability measure is needed to define this feasibility problem. The inner product/record-vector ansatz is a **declared realization class** to be derived or refuted, not a primitive.

### Theorem A (exact finite coherent continuation and record criterion).

A realization in dimension at most d exists, by pure normalized vectors and an independently defined unitary U_a per declared action on that same carrier satisfying U_a e_h=z_a(h)e_{f_a(h)} on H_a, iff there is an H×H Hermitian matrix G satisfying all of:

- G positive semidefinite, G_hh=1, rank G≤d;
- G_hk=0 for (h,k)∈D;
- G_hk equals its specified overlap for (h,k)∈C and for other declared readings;
- G_hk=conj(z_a(h)) z_a(k) G_{f_a(h),f_a(k)} for every h,k∈H_a.

If all input records for a declared charge sector have that same eigenvalue, records from different sectors must have zero Gram entries, action constraints must preserve their sector, and the same criterion applies blockwise with the corresponding available sector dimensions. An actual physical implementation must justify that sector model.

**Proof.** Necessity is preservation of inner products under the required unitary, normalization, exact distinguishability of pure states, and the prescribed overlaps. Conversely factor G=V*V and take its columns as record vectors in rank G dimensions. For each action the Gram identity ensures that the linear rule on generators is well-defined: any linear dependence among the input columns has norm zero, so its proposed image has norm zero. The rule preserves all inner products, thus is an isometry between subspaces of equal dimension, and can be extended to a unitary on the same finite carrier by choosing orthonormal bases on the complements. For fixed sectors use this argument separately in each block. Every prescribed read with a finite output alphabet is realized on its specified input domain if all pairs assigned different outputs are orthogonal: the corresponding output-class spans are mutually orthogonal, then extend the projectors to the complement. This does not demand that incompatible reads commute. No single simultaneous read is certified unless its joint constraints are included. QED.

Consequences:
- The minimal dimension in this specified pure reusable record class is the minimum rank of a feasible G; if no G exists, changing the compiler cannot solve the contradictory interface without changing some actual requirement.
- A rank-two code for an arbitrary single-step output is not evidence that repeated updates on that same code exist. The extra Gram constraints distinguish such models.
- A unitary can have many different completions outside the reached span. Representation existence does not choose one physically, supply a source of symmetry-breaking, or determine the first act.
- When the action domain is partial, the criterion proves local extensions on the specified live histories, not arbitrary off-code operation. Relations between action words on all inputs must be imposed if required. On the span of explicitly reached records, equal prescribed actions on all generators give equal restricted operators.
- Minimum rank is a mathematical optimization, not a polynomial-time algorithm. The existing native 32-word compiler must generate and realize the solution; there is no free oracle for its existence or its cost.

### Theorem B (coherence, history and holonomy before any geometry).

If |G_hk|=1, normalized vectors lie on the same ray with exactly the prescribed relative phase. Collapse all such edges. A unit-modulus constraint cycle with nontrivial product is inconsistent; any required exact distinction inside one collapsed component is inconsistent. If the only constraints are exact orthogonality or fixed unit overlaps and there are no update/other overlap constraints, the conditions are sufficient for some finite carrier: assign orthogonal coordinate vectors to the components, with phases recovered along paths. More sharply, the minimum dimension equals the minimum dimension of a complex orthogonal-vector labeling of the quotient distinction graph; restricting to coordinate rays gives the chromatic number. This is a precise algebraic form of the record/coherence tradeoff, not an equation of classical bits with qubits.

Proof: equality in Cauchy–Schwarz gives the phase transport; multiply phases along a cycle. A distinct read inside a ray contradicts zero overlap. Factoring through consistent phases leaves only pairwise zero constraints between components, so graph realizations give exactly the optimum. With all future distinctions specified and all actual read values known on a common domain, the classical full read graph is complete multipartite by distinct answer tuples. Its colors are exactly the continuation classes. If an arbitrary partial graph is used, its coloring alone need not implement the live update. Theorem A supplies that missing test.

**The essential higher-order check.** For three records a,b,c, PSD requires
det G=1−|G_ab|²−|G_bc|²−|G_ca|²+2 Re(G_ab G_bc G_ca)≥0.
For instance three overlaps of magnitude 4/5 with negative cycle product violate this inequality: 1−48/25−128/125=−243/125. Each pair alone is a valid two-vector geometry. Jointly they cannot be implemented. Pairwise observations, alleged sign agreement, or local sector certificates therefore cannot replace global composition. This is a finite Gram obstruction, not an identification of this phase with Q8 higher cohomology or with physical curvature.

### Theorem C (binary loss, geometry, entropy, and hidden record are one exact variable on a declared two-history sector).

Consider two unit records e_0,e_1 with c=⟨e_0,e_1⟩. The probability-free geometric quantities are overlap magnitude, the determinant 1−|c|² of their Gram matrix, and the separation of their rays. With a declared equal-weight ensemble, the mixed record has nonzero eigenvalues (1±|c|)/2 (including a zero at |c|=1). Its entropy is h2((1−|c|)/2), maximum exactly at c=0. A logical superposition whose two outputs retain those respective records loses off-diagonal coherence by the factor c. Compared with target relative phase 1 its balanced-input trace-distance error is |1−c|/2. Perfect distinguishability of the two records is possible iff c=0; this implies error 1/2 on that logical input. Perfect coherence with zero residual phase requires c=1, and then no record read can distinguish the two occurrences. The equal-prior optimal pure-state read success is (1+sqrt(1−|c|²))/2: diagonalize the difference of rank-one projectors, whose two nonzero eigenvalues are ±sqrt(1−|c|²), and measure their signs.

The same scalar determines the binary ray geometry, exact visibility, interference, and equal-weight counted entropy; no measure is needed to define the first two. The entropy maximum is a **conditional sector statement**, not a general derivation of the Obelisk continuous radial r²=1/2 from this formula. Such a derivation must equate the original calibrated geometric comparison with c in the actual native fixture. Likewise the historical F09 operator defect is a projection residual; whether it equals the two-ray determinant is a concrete matched-interface proof obligation, not a general identity.

For M mutually constrained distinct pure records with |G_hk|≤ε on every off-diagonal, rank G≥M/[1+(M−1)ε²]. This follows from (Tr G)²≤rank G Tr G² and Tr G²≤M+M(M−1)ε². At ε=0 this gives exactly M; weakening distinctions can reduce the persistent dimension. This is a simple universal lower bound, not always sharp at nonzero ε.

## III. Why the older results are the same structural question rather than unrelated topics

| Historical result/family | Where it enters this one composition test | What still has to be established |
|---|---|---|
| Original question/pair perpendicular and double-perpendicular; force logic, 32 words | Produce H and D from actual admitted cases and joint future queries before choosing vectors | Source and admissibility must not be inferred from value equality; no free oracle |
| Critical binary exponential, F01/F02 | Full r-dimensional XOR closure produces 2^r classes and 2^r−1 nonzero comparisons; if every class is readable without error, G is identity on these labels and requires 2^r dimensions | Exponential query count is not exponential gate cost; sharp quantum observable memory has a different noncommuting input task |
| F09 compression defect, exact entropy orthogonality, geometric centre and swept-area count | Tests whether a coarse reading is stable under an action, and whether the conditional geometry actually fixes a binary overlap or distribution | Do not substitute the continuous r²=1/2, discrete sustainable 16/21, 265-dimensional carrier, and 512-phase race memory for one another |
| Original five entropy readings and five velocities | A calibrated inverse problem generates D by unequal reading tuples; the 5,10,14,17,19+trace ranks determine which hidden alternatives become separable in the finite binary curvature fixture | Derive the calibrated read and physical scale from the admitted relation; Lorentzian/Jacobi hypotheses are not inherited from Gram positivity |
| Ordinary vs eventual P/NP orthogonality, SAT prefix and Beal | Finite distinguishability and exact attainable fibres generate decoder/selection obligations; uniform complexity over increasing H is a different quantifier | Prove uniform compiler time/space bounds or reductions in a standard model, not just finite feasibility |
| Shared-wire product minima, Blueprint31, reciprocal 261-bit compiler, reducibility | Produce H and f_a by invoking the actual native algorithm; the same live grammar must realize the record, not just verify an externally designed solution | Include initialization and construction costs, arbitrary input size, product/bit/turn costs, actual contact and erasure |
| Hidden return, unbounded memory, Integration28 and F22 | Theorem A enforces same-carrier all-step behavior, unlike one-shot output fitting; affine/integer or time-dependent constraints give different attainable models | Infinite horizons demand a single consistent carrier, not separate finite optima; mixed-state quantum models require a separate channel criterion |
| Sharp quantum memory r−s, S1 block-rank preparation, S2 NPT, Wyner noisy parity, S10 fermionics | The sharp noncommuting algebra uses reusable observable rather than perfectly readable classical label. Generation, preparation and live execution are distinct optimization contracts. Equal-weight entropy requires a declared ensemble | Extend the common test to operator systems, arbitrary channels and jointly constrained preparations rather than identifying distinct costs |
| Ising braid, Q8×C2 gauge, signs, phase quotient, Pfaffian/Gauss, topological higher-order tests | Coherent phases are composition data; (B) is the first cycle consistency test and determinant the first genuine joint overlap test | Actual charge/phase representation, higher loop/associator obligations, non-Clifford control: not all generated by a pairwise Gram test |
| Finster shared-frame vs independent draws, 24-cell, five-direction population, observer | One global Gram/record structure cannot be replaced by independently optimized pair observations or one-draw marginals | Actual common frame and multi-copy contracts, no free stochastic coupling |
| B03a CSS permutation CNOT, native source continuity, network cuts | Conditional realization candidates for transport and error protection on one shared carrier. A valid global record is not a proof that distributed local hardware realizes it | Joint local encoders, source continuity, gauge constraints, actual fault handling and charged control |
| Ellis time, regeneration, Turok linkage, five-velocity curvature | Ordered action on a common record is a causal dynamics candidate; exact reversible and recurrent paths constrain readings of time | Progress, first act, stable physical scale, continuum limit, geometry and dynamical law must be derived or separately stated |

These are instances or tests of the same **joint feasibility and continuation problem**, not claims that a theorem in one column proves every other column. The historical independent paper portfolio must continue even if the general substrate closure remains open.

## IV. Immediate matched fixture and why this is newly actionable

On the actual six-phase same-slot circuit, the [signed-local routing theorem](delayed-production/SIGNED-LOCAL-ROUTING.md) proves that the 27-step classical Toffoli has a collision at its local actor/target interface, whereas a 36-step signed quarter-rotation schedule avoids it. In Theorem A the two distinct local records at that collision must be orthogonal as input phase states; successor equality requires overlap of modulus one. The update Gram equality fails: 0≠1. Including the extra X control as part of that action's actual carried input changes the domain and may resolve the conflict, but must be priced. The 36-step route supplies a consistent declared orthonormal geometry locally. Add actual externally readable hit totals 12 vs9 to D and preservation of full logical coherence to C, even a single overlapping required pair makes the no-extra-record contract impossible. The full quarter-rotation library also has scalar commutant, ruling out nontrivial additive local charge without a compensating degree of freedom or restricted encoding.

This is why the latest master session finding on the older 34-turn gate matters: it reports seven of nine history labels can remain distinguished with the specified signed gate read, after an additional native product. That is exactly a **joint distinction/equality/interface** result, not simply a new gate. As of this write the master update is in-progress evidence, not a read-back proof or validated final branch. Compare its actual D,C and paid transition map to the six-phase contract before claiming the numbers apply to both.

The major goal now is to construct H directly by Obelisk's original collision/minimum-repair/closure procedure and find a matched realization with the physically intended charge, geometric read, and true causal update on a single interface. If the finite constraints contradict one another, the witness identifies which supposed free identification cannot coexist with the desired computation or read. If they are feasible, produce and charge an actual native compiler, and then a physical realization or sharply state its extra law. Do this on the original rank-eight E/U fixture and the strict real six-phase fixture separately until a lawful common embedding is proved.

## V. What would constitute a foundational advance, rather than another report?

- A primitive-to-interface representation theorem: determine the admissible signed overlap and update structure from otherness, charge, and combinatoric relations **without assuming it as input**. Recover known closed comparison and critical-count laws as special cases; characterize which additional assumptions, if any, are necessary. Competing countermodels and uniqueness must concern actual allowed operations, not repeated arbitrary mathematical encodings.
- A single all-size composition theorem that yields least record requirements, actual geometry, signed feedback, query/compute cost, and the relevant physics calibration from one declared model; it must reproduce old exact inverse and memory laws with their own hypotheses. State no probability before a count or measure is admitted.
- A common finite reduction and executable language test: algorithm-generated native relations, no external truth tables, continued coherent nonlinear updates, matching reference records, physically conserved charge and recurrent detector scale. Rigorous classical and quantum resource comparisons including the construction phase.

The first decisive missing implication is **from native admitted relation to the jointly realizable signed action and read structure**. Theorem A makes the target precise for finite pure reversible records, but does not itself derive that structure. This is the highest-leverage interface because geometry, memory, the language, computation, occurrence and coherent control meet there. It is not a reason to abandon the broader geometric, complexity, arithmetic, or paper programs. Rather, direct their strongest independently proved results toward that same compatibility theorem, and keep genuine separate advances separate.

Archive and current branch sources remain as pinned in the whole-board survey. All source statements should retain their exact proven/conditional/open status. No external novelty claim is made for the elementary Gram representation argument or its matrix inequalities; the proposed synthesis is the matched Obelisk composition target.
