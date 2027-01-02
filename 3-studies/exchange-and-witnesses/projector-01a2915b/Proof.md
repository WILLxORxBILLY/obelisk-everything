# What must cross the fusion boundary to prepare its own reference?

[Interactive experiment](index.html) · [Source reconciliation and verification](Evidence.md) · [The prior reference](../reference-01a2915b/Proof.md)

**Result.** The previous construction asked for coherent subtraction and disposal. An exchange followed by a reciprocal return gives a more specific criterion. With one closed, reversible two-mode port, a single whole-return probability of one forces the two character lines of the half-turn, without a chosen sign, phase table, calibrated splitter, or state supplied in either line. That port and reversible Boolean wiring implement the previous real preparation. Keeping the preparation registers allows complete uncomputation for each of the four fixed contact channels. With only a repeated balanced port of unknown complex phase, a doubled interaction still implements the exact projector. Preparation then has a sharp failure-record bound in the uniform model below.

## 1. The tested exchange is already a port word

At the [mixed star](../reference-01a2915b/Boundary.md) 14,15,16, pairwise fusion yields 45,46,56. Total fusion gives 23. With the earlier allowance to compose generated profiles, their two-turn update C acts on the observed replies as (h,k) → (k,1+h). Use j=h⊕k, b=h. This is a lossless renaming, with orbit index j+2b. The induced law is

    C(j,b) = (1⊕j, b⊕j)         X = C² sends (j,b) to (j,b⊕1).

The charge-one square S and marked slip M in the frozen port reading act as (j,b⊕j) and (1⊕j,b). C traverses S then M. Both SMSM and MSMS traverse to the same central change X. [Probe.lean](Probe.lean) uses the actual ClosureMemory.central_sign to connect this action to the joined relation. The identification is on the two replies, with one chosen C orbit for the four-position carrier. Supplying orthonormal positions and coherent wiring is a realization assumption.

Use |j,b⟩ for these positions. Define

    eⱼ = (|j,0⟩ + |j,1⟩)/√2       dⱼ = (|j,0⟩ − |j,1⟩)/√2
    P = (I + X)/2                  Q = (I − X)/2.

P and Q are the projectors onto the even and odd subspaces. The desired reference ρ★ = Q/2 is the [normalized reply correlation](../reference-01a2915b/Proof.md) on this orbit. The exact preparation contract from that study is

    E(A) = QAQ + Σⱼ ⟨eⱼ|A|eⱼ⟩ |d₁₋ⱼ⟩⟨d₁₋ⱼ|.

Here A is any input matrix, not just an input probability law. This map fixes every odd matrix unit, prepares ρ★ on each raw position, and is covariant under C. The prior uniqueness proof used reality, covariance, and preservation on all odd states. We implement this specific map even for some complex ports. We make no uniqueness claim among all complex maps.

## 2. A single return criterion

Let U be a lossless two-mode transformation on the b wire with its actual adjoint available. Assume identical action independent of j and no hidden output. No balance or phase condition is imposed. Send an ordinary label 0 backward, apply X, then send it forward. Define

    R = |⟨0| U X U† |0⟩|².

The following three conditions are equivalent.

1. R = 1.
2. Each output probability of U is unchanged by interchanging the two inputs of any coherent state.
3. For some unknown bit s and arbitrary output phases α₀,α₁,

       U[y,b] = exp(i αᵧ) (−1)^((y⊕s)b) / √2.

**Proof.** U†|0⟩ is a unit vector. Unit return implies equality in the inner-product bound, so X maps it to a multiple of itself. Squaring X forces that multiple to be ±1. Each eigenspace on this one bit is one-dimensional. The orthogonal second row must occupy the other line. This gives 3, which implies 2. Taking the state U†|0⟩ in 2 gives 1. Thus even equal splitting is derived for this port. The truth of the return premise remains a realization question.

For a general normalized first row (a,b), R = 4 Re(a conjugate(b))². The infidelity of U†|0⟩ to the nearer exchange eigenline is (1−√R)/2. A finite collection of flawless experimental samples by itself does not prove exact return.

**Why this is more than a relabelling.** A lone classical input can never distinguish the real balanced matrix H from (I+iX)/√2 by output frequencies. Here H has rows (1,1)/√2 and (1,−1)/√2. Both pass the doubled projector test below. Their return probabilities are 1 and 0. A single extra binary outcome separates these two hypotheses deterministically. [Core and Local](native/testcut.log) also find exactly one sufficient probe in the declared discrete phase menu. This is a promise problem. A single sample does not classify an arbitrary continuous phase.

**Hidden record rival.** Let U=(H⊗I) SWAP on the visible bit and an initially blank hidden bit. Then U(X⊗I)U†=I⊗X. Every initial visible label returns, and the hidden bit flips. The [two native outcomes](native/hidden.result.json) agree visibly and disagree on the full state. Even the visible forward frequencies on basis inputs are fair. Neither the frozen no_end relation nor the Boolean query grammar alone proves the clean two-mode premise.

## 3. Coherent preparation using the same unknown port four times

Take an initially blank helper h and a blank branch register w with three useful values. They are ordinary basis labels. No outcome is communicated to a controller. Let A be the following fixed composition.

1. Apply U† to h. The result is the exchange eigenvector of sign (−1)^s, up to a common phase.
2. Use b to toggle h by the reversible XOR (b,h) → (b,h⊕b). This multiplies the b component by (−1)^(sb), while leaving h factored.
3. Apply U to b. The unknown input sign cancels. The even vector now has sorted bit 0 and the odd vector has sorted bit 1. The two row phases remain.

Apply the permutation T of [Sew.obl](Sew.obl), then undo A. Thus V = A† T A. On blank w, the permutation leaves (j,1) intact and sends (j,0) to (1−j,1), recording j only in the latter case. The resulting isometry is

    V |dⱼ,blank⟩ = |dⱼ,blank⟩
    V |eⱼ,blank⟩ = exp(i(α₀−α₁)) |d₁₋ⱼ, wⱼ⟩.

The helper is blank in both outputs. The two wⱼ are mutually orthogonal and orthogonal to blank. Tracing w gives E exactly. No row-phase estimate entered. Omitting the helper sends the entire prepared state into the wrong sector on the exchanged-label control. [Test](native/lift.log)

**Exact discrete cost.** Write w=(f,q), initially (0,0). In XOR notation the forward wiring is

    y=f⊕b⊕1,     z=q⊕yj,     i=j⊕y,     c=b⊕y.

The outputs are (i,c,y,z). From these recover b=c⊕y and j=i⊕y, followed by q=z⊕yj and f=y⊕b⊕1. The unit is the witnessed positive edge, not an unearned Boolean constant. On the blank slice z=(1⊕b)j has a nonzero mixed second difference, so one paid scalar change is necessary and sufficient for this encoding in the affine-plus-change model. This counts forward Boolean wiring, not the inverse, blank resources, or U. Three orthogonal environment labels are necessary for E in a pure environment because Q and the two rank-one transfer operators are linearly independent Kraus directions. Two binary registers provide three used labels and one spare. The unused fourth label is covered by the checked permutation.

### No disposal in a completed contact

Suppose a fixed contact maps each data position x to a permutation π(x) and rotates the reference by k(x), with common parity p. Keep every preparation register. Perform V, the controlled contact, a fixed C^(−p) on the reference, then V†. Since C² acts as −I everywhere in the output sector of V, the total operation is

    |x⟩ |raw,blank⟩  ↦  (−1)^((k(x)−p)/2) |π(x)⟩ |raw,blank⟩.

This identity holds on superpositions, even with arbitrary initially entangled raw reference and data. It follows on each position tensor and extends by linearity. The preparation record can return because the desired operation is already scalar on its entire support. Erasing an arbitrary preparation record on its own is a different task.

For A,R,B,S in the [prior four-contact calculation](../lifecycle-01a2915b/Contact.md) the parity is respectively 1,0,0,0. For the two-survivor exchange k=1+2ℓ and the multiplier is (−1)^ℓ. ℓ is still a permitted mixed comparison such as 24. The common shift is fixed by the contact type. The omitted global factor i^p cancels from each data channel. It matters if distinct contact types with different parity are coherently selected. This result does not orient i or implement such a controlled collection. For an isolated binary sign, even U X U† = ±diag(1,−1) suffices when a reversible calculation of the controlling bit and its inverse are available.

## 4. A weaker port gives the exact projector

Assume instead two matched uses of an arbitrary balanced complex two-mode unitary, plus coherent encoding, joint disagreement measurement, and adjoint return. No single-port return premise is needed. Encode b as 01 or 10, by reversible wiring with a blank companion. Use U⊗U. Record only the XOR of the output bits and reverse both unitaries and the encoding.

The antisymmetric vector (01−10)/√2 is multiplied by det U and never leaves the unequal outputs. The symmetric vector (01+10)/√2 has unequal-output amplitude equal to the permanent of U divided by √2 on each unequal label. For any unitary U with |U₀₀|²=p, its permanent is (2p−1) det U. Its false-positive probability is (2p−1)². Thus balance is both necessary and sufficient in this matched test. A joint XOR cut followed by adjoint return implements exactly Q on disagreement and P on agreement. Reading each output and forgetting the finer record later need not preserve this instrument.

Equivalently the very same Q is the negative-character projector for the order-two word X, the orthogonal projector onto the two signed comparison columns, and the pullback of the unequal-output projector under this doubled wiring.

For two different unitaries U and W, perfect transmission of the odd vector forces each corresponding pair of rows to be proportional. The two equal-output amplitudes are precisely their row determinants divided by √2. Hence W=D U for an output phase diagonal D. Perfect rejection of the even input then additionally forces balance. If both are balanced but have input column phase mismatch δ, odd and even pass with probabilities cos²(δ/2), sin²(δ/2). An overall row phase is harmless. [Exact discrete checks](native/sort.log) include a swapped verdict, complete ambiguity, and an imbalanced false-positive rate 49/625.

## 5. An autonomous repeatable operation and its lower bound

The immediate repeated projector has QP=0. A rejected input stays rejected. On the even branch allow one additional operation, a complete position dephasing with the environment retaining the label. In the following recipe the gates are fixed. Conditional routes use local outcome wires and run without human intervention.

1. Sort. Keep the odd branch intact.
2. On the even branch dephase the position (j,b), then sort again.
3. On newly odd output flip j. Leave the remaining even branch in place.

The measured bit b makes the even and odd components equiprobable. The record of j removes coherences between the two even inputs as required by E. In [Routing.obl](Routing.obl) with first and second sort bits s,t, use u=t⊕st, ready=s⊕u, j′=j⊕u. The second outcome is irrelevant on first success. On all eight rows with the two outcomes independently supplied, the mixed second difference forces one paid change. If the second wire is already suppressed to zero on first success, u=t on that restricted domain and XOR suffices. Selection is then supplied by the apparatus. The native constraint test [selects only 010](native/wiring.result.json) among the eight constant flip policies on first success, second success and persistent failure, under preservation and consistency with E.

Let L exchange the j labels at fixed b, and Bᵢ be the raw position projectors. The Kraus operators are Q, LQBᵢP and PBᵢP for each i. The sum of K†K over these operators is identity. On a matrix A the nth iterate, for n≥1, is

    Φⁿ(A) = QAQ + Σⱼ ⟨eⱼ|A|eⱼ⟩ [(1−2⁻ⁿ)|d₁₋ⱼ⟩⟨d₁₋ⱼ| + 2⁻ⁿ|eⱼ⟩⟨eⱼ|].

Direct substitution proves n=1. The two odd lines stay fixed and each even line leaves half its weight on itself. This proves the formula by induction. The trace distance to E on a density A is exactly 2⁻ⁿ tr(PA), by the orthogonal supports of the positive and negative error terms. The same identity holds with an untouched ancillary system, using the subnormalized ancillary blocks. The worst error is 2⁻ⁿ. This is a single time-independent local channel. n counts compositions, with no global clock.

If a ready wire is used for release, eventual readiness occurs with probability one, with mean two renewal attempts from an even input. The first-success distribution depends on the initial parity weight. Releasing only the runs ready by a finite deadline biases a raw input away from ρ★. The infinite-limit reduced map is E. This weaker protocol consumes a dephasing resource and leaves a record. It is not the clean finite echo of section 3.

### Exact obstruction for uniform finite preparation

A circuit required to work for every matched balanced complex U must work for U₀=(I+iX)/√2. This port and its inverse preserve the sum of amplitudes up to a common phase. So do basis permutations and adjoining a basis blank. Allow ordinary basis projections, finite classical branching, and discarding registers. Resolve discarded registers in the basis at the leaves. No additional signed gates or coherent control over whether U₀ acts are granted. A controlled U₀ can expose its otherwise common phase, so granting it changes the theorem.

For an unnormalized pure branch let m be the sum of its position amplitudes. A partition into measurement outcomes has m equal to the sum of the child values before subsequent gates. The triangle inequality therefore gives Σ_leaves |m| ≥ |m_initial|. A successful output wholly in Q has m=0, also when entangled with remaining workspace. A raw basis start has m=1. Thus no finite protocol in this menu deterministically prepares even just odd support for all matched balanced ports. This includes protocols with finite adaptive classical feedback.

**Sharp cost for extendible approximations.** Require EΦ=E so applying the intended completion later cannot change the final answer. Start with eⱼ. Since E(eⱼeⱼ*) is the pure d₁₋ⱼ state, each terminal vector after resolving other registers lies in span{eⱼ,d₁₋ⱼ}. Indeed all positive contributions to the orthogonal odd line must vanish. Write it aᵣeⱼ+bᵣd₁₋ⱼ. Its amplitude sum is √2 aᵣ. Initially the sum was √2. Hence Σ|aᵣ|≥1. If N resolved leaves have nonzero even amplitude, Cauchy gives

    remaining even probability = Σ |aᵣ|² ≥ 1/N.

Our update has exactly 2ⁿ failure leaves on eⱼ after n encounters, each with amplitude 2⁻ⁿ on that line. Equality holds. Each failed retry leaves two equal possible position records and j is fixed. N counts the resolved records in the specified physical protocol, not the minimum Kraus rank of the reduced map. This is a record bound, not a lower bound for all possible hardware or an unrestricted circuit-depth claim.

## 6. Remaining implication

The frozen join proves the central exchange. Static comparison alone admits an implementation by permutations of raw positions with no mixing and gives no physical obligation to supply U. Even matched balanced mixing admits the flat-sum rival. A stronger realization with a closed two-mode exchange return supplies the finite reversible solution.

The next precise question is whether a permitted fusion cut provides an actual inverse, preserves the full port record, and makes the backward label return with probability one after the central exchange, uniformly on the spectator positions. A hidden environmental flip already falsifies visible-only certification. This is the experimental and formal target left by the reduction.
