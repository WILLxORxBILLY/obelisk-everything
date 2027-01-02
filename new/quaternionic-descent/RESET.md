# One reset certifies storage

[Native execution](reset.obl) · [Exact simulation](reset.py) · [Lean](Reset.lean) · [Two forward calls](EMERGENT.md) · [Interactive](anchor.html)

**How little external apparatus can force an independent carrier?** One fixed yes/no detector after private grade randomization and one interaction suffices. No incoming Bell pair, external quantum memory, retained secret challenge, known initial state, second bank, direct access to the environment or inverse of the interaction is needed. Hidden purity is consumed. The storage need not be repeatable.

## 1. What the hardware must supply

Apply [Obelisk §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) at enactment. Cases are deployments, the record is a binary sample, the targets are live memory dimension and transfer quality, and the costs are hidden dimension, private settings and actual invocations. Equality of records refers here to the probability law. A single pass does not determine that law.

* There is **one** installed copy A of the original bank on S with d=16 levels, acting as the signed real matrices J_x tensored with identity on all remaining levels E. Write m=dim E. [Memory](MEMORY.md) identifies the algebra behind this promise. A fixed rank-one detector on S tests the ray φ. It can test four specified binary outcomes together. A detector moving with every substitution cannot establish absolute identity.
* Start with **any** state on SE. Issue a privately uniform grade x on S. The setting may be discarded immediately. Apply an otherwise unknown unitary T on SE. Read φ on S. Denote the true pass probability by h. Count all latent memory, instruction leaks, purification resources capable of interacting and unobserved outputs. A free discard-and-prepare operation could pass with no storage at all.
* The randomization is physical. The replay builds each x as the product of two members of the 120-actor closure from the eight positives. On a grade z the conjugation sign is the product of two native comparison characters. Only z=0 survives their average, by the actual nondegenerate comparison table. Thus the state reaching T is exactly I/d ⊗ σ with σ the original hidden marginal. The same statement holds with arbitrary spectators. This destroys the original visible payload.

## 2. Sharp one-call result

Always h≤m/d. Indeed T†(|φ⟩⟨φ|⊗I)T is a projection of rank m and the incident state is bounded above by I/d. If T commutes with I⊗P for a nontrivial hidden projection P, split into its two blocks. Off-block coherences do not contribute to the readout. Each block obeys the same bound at its own size.

Consequently with m≤16, **h>15/16 forces m=16 and no sealed hidden block**. This proves the independence condition of [the universal handle discriminator](EMERGENT.md#2-one-blind-interaction-with-no-swap-or-reversal-promise) by a one-call statistic. Partial exchange of the first 15 visible levels with 15 hidden levels, starting E at zero and detecting visible zero, attains 15/16. One inert hidden level makes it reducible at m=16. Conversely 17 levels can hide an inert extra level behind a perfect 16-level exchange. Even without an upper bound, a decomposition into invariant hidden sectors all smaller than 16 is excluded above the threshold.

**What is stored?** For the same T and the same initial hidden marginal σ, define the channel

    Λ(X) = tr_S T(X⊗σ)T†.

Under the cap, when h>15/16, some unitary W from S to E satisfies

    ½ ‖Λ − W(·)W†‖_⋄ ≤ 16(1−h).

The constant and the whole curve are sharp, including against entangled inputs. This concerns a fresh independent input in place of the randomized S. To use that channel one must be able to install such an input while retaining σ. The test itself does not give that ability, reveal W, decode the output, or restore the state consumed during the test.

**Proof.** Write λ_i for the eigenvalues of σ in a hidden eigenbasis and K_i=⟨φ|T|i⟩ for the maps from S to E. Put u_i=tr(K_i†K_i)/d. At m=d both λ_i and u_i sum to one and h=Σ λ_i u_i. Each distribution has a maximum at least h. These maxima agree in index. Otherwise the term at the largest λ_i contributes at most 1−h since u_i≤1−h, and the remaining λ terms sum to at most 1−h. Write λ,u,K for that index. Then

    h ≤ λu + (1−λ)(1−u),
    1−λ + dλ(1−u) ≤ d(1−h)

because du≥1. Since K is a contraction, I−K†K has norm at most its trace d(1−u). Thus λK†K ≥ (1−r)I with r=d(1−h). At h=1 the hidden input is pure and T maps S⊗|i⟩ unitarily onto |φ⟩⊗E. The unobserved output after the test is then exactly tracial.

For the approximate case undo the polar unitary W of K at the output. One Kraus operator is now positive A=√λ |K| ≥ aI with a=√(1−r). For any pure input including an arbitrary reference put t=⟨A⟩ and s=⟨A²⟩, suppressing the reference identity. The other Kraus terms have trace 1−s. The difference of the initial rank-one projector and its unnormalized image under A has trace norm √((1+s)²−4t²), by diagonalizing on their span. The chord inequality s−a²≤2(t−a) follows on every eigenvalue in [a,1]. Hence t²−a²≥2a(t−a)≥a²(s−a²). Substitution gives

    [√((1+s)²−4t²) + 1−s]/2 ≤ 1−a² = r.

Taking the supremum gives the stated channel distance. Mixed inputs follow by purification.

**Attainment.** Start E pure. Send each basis vector j<15 to |φ,j⟩. Send 15 to √(1−r)|φ,15⟩+√r |φ⊥,0⟩ with a fixed unit vector φ⊥ orthogonal to φ. Extend the isometry to a unitary. Then h=1−r/16. No input gives population above 1−r on hidden level 15. For every proposed unitary W choose the input W†|15⟩, which would give population one. This forces distance ≥r. At h≤15/16 the output can miss a level entirely. In S⊗span{0,…,14} choose fifteen orthogonal success vectors and sixteen orthogonal failure vectors on the two visible outcome spaces. Mix each of the first fifteen isometric columns between its two vectors with squared success amplitude 16h/15 and use the last failure vector alone for column sixteen.

A reset on one initial hidden state does not force T to be a global exchange. Alter T arbitrarily on the orthogonal input sector while preserving unitarity. The same one-call test is unchanged.

## 3. How much entropy buys the ceiling?

Among distributions on the original 256 masks, uniform is **necessary** for the universal 15/16 ceiling with arbitrary initial state, one unknown unitary and any fixed rank-one detector. If the distribution is nonuniform, some nonidentity comparison character has nonzero expectation by Fourier inversion. Rephase its traceless grade to a Hermitian involution H. Feed (I+H)/16 on S, uncorrelated with a pure E. The masked S is not maximally mixed. Its largest fifteen eigenvalues therefore sum to more than 15/16. With m=15 choose T to send their fifteen eigenvectors on the populated hidden input into the fifteen-dimensional success space. This proves necessity, and prices the universal threshold at eight private Shannon bits for this menu. With at most fifteen possible settings, even a pure S input always has output rank at most fifteen, permitting perfect deception. Leakage of every setting permits perfect local undoing on a known ray.

The price changes if the previous outcome has prepared a known computational ray. The sixteen translations from the span of the native grades 6,9,105,151 give all sixteen basis states. Uniform sampling then costs exactly four bits. A mixture of pure translates equal to I/16 needs at least four bits by the entropy bound for mixtures. A ready-made tracial replacement is another physical service. A deterministic computation of 256 labels is no source of private entropy.

## 4. A memory law without an external clocked refresh

Repeat randomization, T and the rank-one test n times, continuing on success. Allow different fixed unitaries and specified output rays along the all-pass branch. Count all hidden systems, with no replenishment or feedback from the mask settings. Let H_n be the probability of n consecutive passes. Then

    H_n ≤ min(1,m/16ⁿ).

Two proofs give different information. The unnormalized pass map on E is Ψ(X)=⟨φ|T(I/d⊗X)T†|φ⟩, so Ψ(I)=I/d. Positivity iterated from σ≤I proves the result. Alternatively replace each tracial input by a fresh register and defer all readings. This gives one unitary on the n input registers and E and one rank-one test on their output product, since previous outputs are never touched again. This rewriting is valid for the branch probability even when the physical bank is reused. The incident registers have dimension D=16ⁿ. Apply §2 with d replaced by D.

At m=D and H_n>1−1/D the **whole** channel into final E is within half diamond distance D(1−H_n) of a unitary from the n input registers. The channel is evaluated on independently installed inputs in that sequential circuit, including inputs entangled across time. At H_n=1 the n returns certify reversible storage of 4n qubits in this sense. Under the cap m≤D a perfect score forces m=D. The price is attained by n hidden slots initialized to zero. Each interaction emits the oldest slot, shifts the rest and appends S. It is one fixed permutation. With one hidden slot a plain exchange gives H_n=16^(1−n), saturating the multi-step bound too. At m=16 even two unrefreshed perfect resets are impossible.

**A repeatable test with no direct hidden reset.** Prepare visible φ and call T once **before** each scored round. This extra invocation is charged. Exchange refreshes the hidden slot this way, and partial exchange with m=15 and φ=0 achieves the null ceiling each round. In the latter case all hidden levels are in the active block, so charging resets the hidden input to zero. With a fixed 16-level cap, zero implementation allowance, fresh private masks and a preselected all-pass rule, 47 out of 47 exclude the reducible or smaller null at level 1/20. Forty-six do not. This uses the conditional bound on every trial. Without the refresh, the stronger stream law applies, even to the alternative. No shots are claimed.

## 5. Force the whole exchange with real visible rays

Keep the charging step and test the **same** ray as was prepared before charging. T is fixed at both times and across settings. No inverse, Bell input, inaccessible preparation or controlled T is supplied. The hidden state at the start of each test can differ. Under m≤16, perfect scores for a menu of pure rays force T to be an exchange up to local unitaries with T² scalar **if and only if** the rays span the visible space and their nonorthogonality graph is connected. Here necessity means some other T passes whenever the condition fails.

Indeed by §2 there is a hidden unit vector ξ_i for each tested ray ψ_i and a unitary W_i with

    T(v⊗ξ_i) = ψ_i ⊗ W_i v     for all v.

Taking pairwise inner products gives ⟨ξ_i,ξ_j⟩I = ⟨ψ_i,ψ_j⟩ W_i†W_j. Each edge therefore identifies the two unitaries up to phase. Absorb phases into the ξ_i to make all W_i a single W. The adjusted Gram matrices agree, so a unitary U takes ξ_i to ψ_i. Spanning implies T=(U⊗W)SWAP on the whole specimen. Charging then testing returns UWψ_i on the visible side. Each ray is fixed, so nonorthogonality and spanning force UW scalar. This supplies a physical realization of the second bank by T, an original operation, then T again. Controlled signed bank operations still require their own coherent implementation.

If the rays fail to span or split into components, choose a nontrivial orthogonal partition P,Q of S with each tested ray lying entirely in one side. Identify E with S. Apply the sign I−2P⊗P before SWAP. On a ray in either side the sign acts only on the other register. Both calls therefore return that ray perfectly regardless of the hidden state and the intervening mask. Yet the sign entangles equal superpositions across the partition, so T is no local exchange. At least sixteen rays are necessary. A minimal **real** menu is e₀ and (e₀+e_j)/√2 for j=1,…,15, all expressed in the real coordinates of the signed bank. Installing the superposition preparations and projectors is an explicit additional service.

## 6. Robust certification from two real bases

At m=d take the computational and real Walsh bases. Their diagonal algebras are spanned respectively by the native sign and translation subgroups from [calibration](calibration.py). For each basis j let h_j be its mean charged reset score over the sixteen rays. Arbitrary initial hidden states are allowed **even separately for each ray**. Let p be the normalized projection overlap of T† A T and A′. Then

    p ≥ max(1/256, h₁² + h₂² − 1).

For example two mean scores of 0.99 imply overlap at least 0.9602. This bounds the algebraic exchange. It does not bound the phase of T².

**Proof.** Consider the mathematical channel F(X)=tr_S[T†(X⊗I/d)T]. The probability for a ray ψ with hidden state σ just before randomization is tr(σ F(|ψ⟩⟨ψ|)). Thus the purity of each corresponding output is at least the squared probability. Average and apply Jensen. As in [the Bell proof](EMERGENT.md), p is the normalized Choi purity of F and equals the mean squared normalized Hilbert–Schmidt norm of F on all 256 grades. Likewise the corresponding average over either diagonal subgroup equals that basis's mean output purity by orthonormal change of basis.

To see why the two subgroup deficits add, take a Stinespring representation of the **unital** F as V†(X⊗I)V and put P=VV†. With ordinary matrix trace and C_G the average of conjugations by G⊗I, the average squared normalized norm over a subgroup G is tr(P C_G(P))/d. The two subgroup averages are commuting orthogonal projections, since the original grades commute up to scalar. Their product is the full grade average since the two subgroups generate uniquely up to scalar. For commuting projections C,D one has I−CD ≤ (I−C)+(I−D). Take the quadratic form at P and divide by d. The identity grade supplies the separate 1/256 floor.

This estimate only needs the second T to stay fixed. The charging step may even be an unknown preparatory process in this inequality. The self-inverse conclusion in §5 uses equality of the two calls.

## 7. Evidence

Run `python3 -B reset.py "$OBELISK_LANG"` and `lean Reset.lean`. The [Rust input](reset.obl) checks the charged pair synthesis and the four translation tests with deletions. The [finite replay](reset.py) checks every matrix unit under the signed erasure, all one-grade omissions, the partial exchanges, a two-slot history, the sharp damping family, the two-call contrast and real probes. [Lean](Reset.lean) verifies the scaled transfer and trace inequalities, memory exponent and all-pass arithmetic. The general operator proofs are above. See [source and prior-art ledger](ANCHOR-SOURCES.md) for the cooling, no-hiding and private-channel precedents.
