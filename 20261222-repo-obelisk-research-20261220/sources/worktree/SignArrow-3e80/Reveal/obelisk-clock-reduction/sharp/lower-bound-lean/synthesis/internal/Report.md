# The Seven-Corner Theorem
## How a two-port device observes its own path, and what that costs

**The device can generate its own escape flag. An informative flag cannot remain independently readable while the data pass every interference test of the original unobserved motion.** These assertions have different reference experiments. The distinction determines the memory cost.

The proof is in [Internal.lean](Internal.lean). The [kernel log](Internal.log), [native receipts](native.log) and [audit](audit.log) separate the all-size mathematical claims from the finite replays.

| Required experiment | Memory charged | Exact answer |
|---|---|---|
| Supplied same/change signals | Live register | 4 distinguishable states |
| Raw internal port labels, same decoder at all ages, arbitrary future suffixes | Live register with free disposal | 7 distinguishable states |
| Raw labels, externally distinguished first step | Live register with free disposal | 6 distinguishable states |
| Closed realization of the monitored process, with coherent access at each port use | All retained and hidden environment dimensions, starting pure | 2ⁿ at depth n for every fair device |
| Closed realization of the monitored channel with only final data tests | Same | 2ⁿ in the worst case over fibre ranks |
| Original unitary data for all tests, plus an independently readable binary flag at depth n | Arbitrary finite instrument | Possible exactly for a scalar flag effect |

The live counts are Hilbert dimensions if the register is quantum. The seven states fit in three binary cells. All seven may be classical, so the open implementation requires **zero persistent coherent qubits** beyond the data when classical storage and disposal are free. A closed pure recorder instead needs n extra qubits through step n. No assumption makes the two accounting conventions interchangeable.

## 1. What the record forced

### The Center Register Theorem

Take the fair six-site unitary device from the guarded TwoPortVisibility module. Each site has rank d. A label b selects one of the two involutions of the alternating hexagon. A history remains covered if every visited vertex fits in a single three-site arc. The target escape effect at length n is the sum of K(w)†K(w) over uncovered words, where K(w) is the chronological product of routed maps. This is the monitored target in the earlier horizon theorem.

At the current site i the only possible centers are its 1-neighbor, its 0-neighbor and i. Let (a,b,c) say which of those three arcs contain the entire path. Start at 111. The update is

    0    (a,b,c) ↦ (0,c,b)
    1    (a,b,c) ↦ (c,0,a)

A move removes the opposite neighbor. The two surviving candidates exchange their roles. This proves the rule by intersection with the new site's possible centers. The exact bit 000 means escape. The recursion works at all starting sites. See Centers.intersect, Centers.centers and Centers.native.

The bits also answer three counterfactual questions. Would the extended path remain covered after 10, after 01 and after 110, respectively? Centers.threeProbes proves equality for every word. The continuations need never be performed to calculate the bits.

| A prefix | Answer to 10 | Answer to 01 | Answer to 110 | Covered now |
|---|---|---|---|---|
| empty | 1 | 1 | 1 | yes |
| 0 | 0 | 1 | 1 | yes |
| 1 | 1 | 0 | 1 | yes |
| 01 | 1 | 0 | 0 | yes |
| 10 | 0 | 1 | 0 | yes |
| 010 | 0 | 0 | 0 | no |
| 011 | 0 | 0 | 1 | yes |

The sole missing corner is 110. Either move zeros a neighbor, while the empty history starts with all three candidates. The suffix 110 is a valid probe even though **the response triple** 110 never occurs.

### The Internal Port Theorem

Let T₀ and T₁ be the routed parts of U. The guarded local lifting lemma and unitarity imply ⟨T₀x,T₁y⟩ = 0 for every x,y. At distinct source sites lift each part back to a vector localized at its source and apply preservation of the inner product. At equal source sites the destinations are distinct. Summing the source projections proves the assertion for arbitrary coherent inputs. Monitor.ports and Monitor.singleStep check the argument.

An internal gate on two copies of the data space acts by

    (x,y) ↦ (T₀x + T₁y, T₁x + T₀y).

Quantum.unitary and Quantum.reversible prove inner-product preservation and bijectivity. Feeding (x,0) produces both branches. Quantum.append proves the chronological update. No incoming switch signal is needed. The blank qubit, gate and wiring are supplied physical resources.

The open implementation reads the port in that basis and updates the center register. Its Heisenberg recurrence for seven arbitrary final data effects F is

    P₀(F,s) = F(s)
    Pₙ₊₁(F,s) = Σᵦ Tᵦ† Pₙ(F, update(s,b)) Tᵦ.

Live.expansion proves equality with the fine-word sum for every F and every depth. Live.noSensor specializes it directly to the native escape operator. Consequently a coherent input is handled with the original branch probabilities. One never replaces a sum of separate branch contributions by the squared norm of their amplitude sum.

## 2. What it did NOT force

### The Transparent Flag Theorem

Suppose the data after forgetting a flag must agree with Uⁿ on every input and every subsequent coherent test. In a finite instrument let Bⱼ be the components of its output along an orthonormal environment basis refining the binary flag. Clear is the polarized data-channel equality. The theorem Rigidity.allTimes proves

    Clear  ⟺  Bⱼ = cⱼ Uⁿ for every j, with Σⱼ |cⱼ|² = 1.

Indeed the environment vectors with components ⟨p,Bⱼx⟩ have the Gram matrix of the scalars ⟨p,Uⁿx⟩. Choose one pair with scalar 1. The squared distance of every vector to its scalar times that reference vector is zero. Comparing coordinates proves the factorization. Scalar.escape_iff proves the exact consequence at any specified depth

    a transparent escape readout exists  ⟺  Eₙ = p I,  0 ≤ p ≤ 1.

Sufficiency uses branches √p Uⁿ and √(1−p) Uⁿ. This is an input-independent coin. The theorem concerns one specified flag at one specified depth. A family of scalar marginals alone does not specify a full multi-time instrument.

### The Lost Fringe Theorem

Fabric.model 3 is a fair permutation device with 40 coordinates per site. Use its two orthogonal launch vectors u and v for 000 and 010. Their sites are 0,1,0,1 and 0,1,2,3. The first path stays covered and the second escapes. Interference.sharpBit proves certainty of the opposite marks from the monitored path sum.

For a perfect binary record let B₀ and B₁ map into any output Hilbert space including all private memory. Then B₁u = 0 and B₀v = 0. For **every** subsequent pair of linear maps R₀,R₁ that keeps the outcomes separate, the sum of squared output norms is the same on u+v and u−v. This is Interference.loss. It even allows branch-dependent recovery.

Undo U³ and project onto (u−v)/√2. With normalized plus and minus inputs the untouched experiment gives 0 and 1. Any persistent perfect record makes the two scores equal. The simple unread marking in the rational replay gives 1/2 for each. Lean proves equality in general, without imposing that particular common value. Interference.noTransparent proves the contradiction. The replay embeds each logical path in two coordinates, giving exact amplitudes ±1/2.

With coherent joint access one may invert the write gate and erase the mark before interference. Recohering the two sectors while keeping a perfect independent copy of the path answer is excluded. Self-observation here is an available operation. Neither a deadline nor an obligation to observe follows from a pair of matchings.

## 3. Exact minimum repair

### The Future Separation Theorem

Centers.repair applies Obelisk.recovery_iff_constant_on_fibres directly. For any record of the prefix, a decoder for every future covered/escaped answer exists exactly when equality of records implies equality of the three center bits. Necessity follows from the three test suffixes. For sufficiency, apply the update along the requested continuation and test for a nonempty center set. Seven.repair and SwitchRecord.repair give the finite versions.

A collision already occurs for 0 and 1. Both are covered, while appending 10 distinguishes them. Three binary probes suffice for the complete set of seven classes, and two probes have at most four answer strings. Interference.phaseRepair applies the same Obelisk theorem to the sign collision. One extra bit suffices to label the two promised input phases **if supplied before loss**. The lost phase cannot be inferred from a dephased output, and a finite promise label cannot restore an arbitrary unknown superposition.

Seven.dimension strengthens classical distinguishability to a mixed-state quantum bound. Write a memory state as an ensemble of subnormalized vectors. A continuation splits each vector linearly into two orthogonal outcome registers, with the joint inner product preserved. A zero wrong-answer probability is a sum of nonnegative terms, so every wrong component vanishes. Two prefixes that require different answers to a common suffix must have orthogonal supports. Taking one nonzero vector per prefix forces the dimension. Seven.minimum constructs the matching basis encoding and projective decoder. Live.autonomous applies the lower bound to prefix ensembles with a common suffix decoder. Seven.switches applies the same method to the supplied-switch problem.

The lower bound assumes the register is the only surviving source of prefix information for a fresh continuation. A reset can discard the data between port uses. Quantum.prepare proves that either next label can be made certain on every fair device. Indeed if one port vanished, the other would preserve an edge, contrary to fairness. Local lifting then supplies a nonzero input confined to the desired port. A fixed suffix of resets gives the required test. Access to an uncharged copy of the prefix would invalidate the register accounting.

A first-use signal lets the initial state be supplied separately. All six remaining states occur together at depth three. Live.layer, Live.ticked, Live.sixUpper and Live.first prove the matching six-state result. A clock that distinguishes initialization is an extra resource.

### The Coherent History Theorem

For the monitored process, require a pure implementation starting from a blank environment. Count all hidden outputs and any environment that would otherwise be thrown away. The data need to reproduce the monitored process on every allowed continuation. They need not reproduce the unobserved unitary.

The upper bound uses the internal gate with a fresh qubit at each step. After n steps the joint state is

    Σ_w K(w)x ⊗ |w⟩.

Monitor.isometry, Monitor.attain and Monitor.nativeEffect check the isometry, flag and exact effect. Reading the diagonal partition of words requires no independent stored output bit. The three-bit record can be evaluated when needed. The proof counts persistent environment dimension and allows arbitrary gates and uncomputed temporary workspace. It excludes permanent external copies of the answer.

There are two lower bounds with different access assumptions.

* **Final data tests alone.** Fabric.model n is an actual fair device of fibre rank (n+2)2ⁿ. It stores a program word and a cyclic position per site. The last two forced moves 0,1 ensure no invariant subspace can remain on one edge. For program w there is a launch and an endpoint whose amplitude on path v is the Kronecker delta δ(w,v). The monitored Gram identity forces 2ⁿ orthogonal environment vectors. Monitor.sharp is a worst-case theorem over ranks. It imposes no demand to output w.
* **Coherent interventions between uses.** Fix any fair device. In one slot a probe prepares x and postselects p. Each label contributes ⟨p,Tᵦx⟩. Taking products gives Ports.amp. A common device must work on coherent superpositions of whole probe sequences. Equivalently we may test the squared norms of two such response vectors added with relative coefficient z. The map from a trial to its environment amplitude must be the same for all trials. Formal probes use unnormalized vectors. Physical postselection implements their scaled versions, with the known common normalization restored. Ports.selector uses nonzero, orthogonal ports to select either label. Product selectors isolate each word. Quantum.polarized recovers all cross terms from probabilities at relative phases ±1 and ±i. The selectors therefore give 2ⁿ orthonormal response vectors even when the flag is ignored. Ports.fixedDevice and Quantum.probabilityBound give the sharp dimension in this model. The link from laboratory preparation, controlled projection and recombination to product amplitudes is the stated intervention model. The Lean proofs work directly with those amplitudes and probabilities.

Quantum.noBounded rules out a finite closed recorder for all depths in the latter model. Quantum.dump proves that a live environment of dimension m and a discarded one of dimension e must obey me ≥ 2ⁿ. Disposal moves the missing dimensions outside the persistent register. It explains how the seven-state open realization can coexist with a growing closed dilation.

## 4. Next foundational reduction

### The Boundary Between a Flag and a History

The sufficient statistic for the escape language is the set of surviving centers. A different question asks which linear combinations of histories may be forgotten when control access is restricted. For a fixed passive device at one depth, the two flagged completely positive maps have Kraus families K(w) separated by the final flag. Within each flag the minimum number of amplitudes is the dimension of their linear span. To see this, vectorize the operators. The sum of their outer products has range equal to their span. Any other realization of the same map gives the same matrix by evaluating matrix units. A spectral factorization attains its rank. Orthogonal flags add the two ranks. This finite-dimensional argument is a written deduction. It does not give a common streaming implementation attaining every separate depth minimum.

Thus a fixed passive device can cost much less than 2ⁿ. The theorem for a fixed device above explicitly permits coherent interventions. Event probabilities for a single initial state, passive repeated uses, and full coherent intervention statistics are different specifications. The results here supply no general claim that perfect pairings alone select among them.

### Verification and scope

* [Internal.lean](Internal.lean) imports the guarded v7 module and Obelisk.Recovery. [Probe.lean](Probe.lean) checks the parent Obelisk interface. The combined file has 93 lemmas and theorems including six from the unchanged switch monitor. Every declaration and Obelisk recovery has a printed axiom record. Only propext, Classical.choice and Quot.sound occur. The [version](version.txt) is Lean 4.36.0.
* [Native checks](native.log) use obelisk-core quantum and finite with expected SHA-256 replays, and obelisk-local memory and recovery. The two-state phase witness, seven-state quotient, three probes, and all 8,191 raw histories through length 12 were checked. [Older adversarial fixtures](replayed) were replayed separately. Finite experiments do not supply the universal quantifiers.
* [Display checks](display.log) cover the register transitions and phase calculations. The optional two-path display uses equally weighted pure paths and real nonnegative marker overlap r. Its minus probability is (1−r cos θ)/2. The best path guess is (1+√(1−r²))/2, obtained by diagonalizing the difference of the two equiprobable pure marker projectors, whose nonzero eigenvalues are ±√(1−r²). Intermediate overlap values illustrate a separate two-path calculation. The sharp endpoints are the experiment in the proof.
* On the designated machine, run `sh replay` in the study folder. It uses the shared read-only cache and local outputs only. The distribution includes the exact source and checked requests. [Before](before) and [after](after) record the parent manifest. The work did not run a Lake build.
* The proof is local. No formal conclusion relies on a third-party model or simulation. General background on the channel information–disturbance tradeoff is available in [Kretschmann, Schlingemann and Werner](https://arxiv.org/abs/quant-ph/0605009). The arguments above derive the exact finite claims directly.
