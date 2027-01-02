# From blind grades to an operational sign

Two physically distinct questions now have short tests.

* Can a relative minus be **produced** without a preinstalled signed pulse? A coherent switch of two orders of four ordinary positive pulses suffices. Four is minimal for universal opposite outputs with the same multiset of issued pulses. Reuse of the incoming state costs additional work.
* Can the **actual amplitude action** of an unknown device be certified when it may leak out of the tested subspace? Supply common coherent routing against identity. The hidden grade measurements and two interference correlations per letter suffice for a quantitative test. Without a phase reference, the sign of an isolated letter is unidentifiable.

These are conditional operational results. A device answering questions from a detached copy, a path-dependent reader or a controller leaking the private challenge does not meet the contract.

## 1. A balanced sign reference

For any two produced actors x,p compare chronological words xxpp and ppxx. Write R_x=(I+J_x)/√2. An actor may even have its own fixed reversed orientation, and an arbitrary fixed scalar unit phase per letter. On the same data both arms have the same phase and orientation prefactors. Their remaining operations are J_p J_x and J_x J_p. The relative phase is exactly (−1)^B(x,p). Thus routing a superposition of orders reads one native comparison deterministically, on arbitrary data, with **no idle amplitude arm**. Addressing x=1 or 7 against p=39 reads a variable bit. Compare a silent pair as the zero control. Both branches act identically on the adjoint algebra.

The exact requirement is the controlled isometry with these two words and a common ancillary output. An unknown relative route phase multiplies the answer. With normalized route records e₀,e₁ the X bias becomes (−1)^B times Re⟨e₀,e₁⟩. Even a perfect grade permutation on both arms gives no lower bound on this visibility. Under common-path calibration one can compare a hot and silent case. This uses the established commuting-versus-anticommuting order experiment. Its control qubit is supplied. Ordinary controlled routing suffices when available.

**Minimality in this model.** Remove the common phases. At length below four no two permutations of one multiset of positive R letters give opposite matrices. At two, distinct letters have positive identity coefficient in the expanded numerator. At three, all equal is trivial. With one repeated a and another b, the J_a coefficient is positive in every order. The cubic term has grade b. With three distinct letters the identity coefficient is one unless their sum is zero. In that dependent case all three anticommute. The identity coefficient is zero or two. If it is zero write the ordered units as A,B,C so ABC=−I. Then AB=C, BC=A, AC=−B and the numerator is 2(A+C). Two such sums cannot be negatives in the fixed basis. Lengths zero and one allow only one order.

After four pulses the data has a common residual operation that can depend on x. Append the reverse list of doubled letters for one arm to **both** paths. In the ordinary positive convention that arm now gives I, the other (−1)^B I, agreeing with the [eight-pulse lower bound](ENACT.md) for the clean scalar task. Arbitrary unknown phases still give an overall common phase for a fixed input. Coherent superpositions of different input labels require tracking that extra dependence too.

## 2. The two-port test

Use the same state, locations and marginal questions as [ROBUST](ROBUST.md). The tested device supplies a fixed Bob unitary U (include any memory and the initially blank environment). Its bypass is the identity on that same enlarged domain. Supply a trusted relative phase convention, coherent superposition of bypass and action, and an X read on the route. Require that the same measurement maps are used without knowledge of the route, arm or whether a baseline is scored. The operation is fixed before the independent private questions. Model a general terminal POVM by the same local dilations in all runs. U acts trivially on dilation registers. These assumptions are essential.

To test actor a choose x uniformly from F_a and put y=x+a. Send Bob x and Alice a uniformly incident line L at y, then use her y answer. Set

    M = s A_{L,y} B_x,            s=(−1)^η(x,y).

These are Hermitian compatible signs on separate wings. Measure m=E[M] on the baseline, and u=E[X], v=E[XM] on the controlled run, averaging also over the choices. For R_a the score

    δ_a = 2 + m − √2 (u+v)

is nonnegative and equals the mean squared residual

    E ‖Uψ − (I+M)ψ/√2‖².

Expand the square, use M²=I and the two off-diagonal terms of the route density. **Keeping m** removes a normalization error for imperfect devices. For the inverse pulse flip M. For the scalar negative of either target reverse the interference sign. For target J_a alone use 2−2v. A negative empirical estimate is possible at finite sample size. Use upper confidence bounds on the true residual.

### The certificate composes even with leakage

Use the same V and normalized extracted state Ω=Φ₁₆⊗aux from ROBUST. Extend the encoded unitary on Bob to a unitary Û on Bob's enlarged output, by identity off the image. Define ρ_a=√δ_a + 233√ε. Then

    ‖(Û_a−R_a)Ω‖ ≤ ρ_a,
    ‖(Û_{a_n}⋯Û_{a_1}−R_{a_n}⋯R_{a_1})Ω‖ ≤ Σ_i ρ_{a_i}.

Here ε is one shared baseline loss. Each δ uses the same initialized spaces. No invariant-subspace promise, known dimension or known Pauli realization is made.

Indeed in V A_y B_x ψ replace the Bob operator by extracted J_x, keeping Alice on the left of the input isometry on her own side. That step costs the x intertwining error since A_y acts unitarily on a different system. Replace Alice on ψ by B_y by consistency. Then extract J_y on Bob. The result before the sign correction is J_x J_y Vψ. Each x or y marginal for a fixed a has density at most 100/36 relative to uniform H. Conditional on y its line is uniform. Thus the RMS error for V Mψ versus J_a Vψ is at most

    (5/3)(40+2+40)√ε.

Divide by √2 for a rotation. The residual identity and Minkowski give an error ≤√δ_a+97√ε on Vψ. Replacing both copies of Vψ by Ω adds at most 2·68√ε. In a telescoping product take the earlier operations ideal. Any ideal prefix on Ω equals its transpose on the extracted Alice factor, which commutes with both Bob operations in the next difference. Each term therefore costs at most the one-letter bound. Blindly assuming the estimate on arbitrary post-pulse states would have been unjustified.

There is also a uniform input consequence. Hold the same auxiliary purification fixed. The normalized maximally entangled test computes exactly 1/4 of the Hilbert–Schmidt norm of the difference of the two isometries from the ideal 16-system to the enlarged output with this auxiliary input. The operator norm is at most the Hilbert–Schmidt norm, even after tensoring with a spectator identity. Thus any normalized input, including one entangled with an outside system, has vector error at most 4Σρ on that encoded domain. This statement requires access to the encoding to use it as a service. It does not give a laboratory preparation procedure.

### Why the extra read matters

For a perfect baseline and a common unitary, m=0 and the ideal u,v are both 1/√2. A negative rotation gives δ=4. Reversal or a fully orthogonal route record gives δ=2. Even if no population returns to the tested space, a small score still bounds total amplitude error, because the norm calculation counts the leaked component. Leakage probability is at most the squared vector bound for a projection orthogonal to the target. A scalar phase e^(iθ) gives δ=2−2cos θ. The square-root order for amplitude error is exact.

Conversely every experiment built only from the individual channels, classical choices of words, and end measurements is invariant under U_a↦e^(iθ_a)U_a. Equal-count route comparisons also have this invariance. Thus even the instrument in §1 cannot certify the global sign of a single pulse relative to identity. The comparison sign, the central element of the realized spin lift, the parity of a physical subsystem and the identity of a historical source live at four different interfaces.

For finite independent shots estimate each bounded mean in [−1,1] to tolerance τ. For b means, ⌈2 ln(2b/α)/τ²⌉ trials per mean suffice by Hoeffding and a union bound. Add (1+2√2)τ to the empirical residual and the appropriate confidence allowance to the baseline loss before using these inequalities. The full bank has 120 commands. This is ordinary inverse-polynomial estimation for a requested accuracy with polynomial accumulation in word length. No unconditional noise threshold for hardware follows.

## 3. The whole signed word, including its scalar

A second route tests an arbitrary word directly. With perfect baseline the 256 mixed correlations v_g obtained by using x+y=g give exactly

    v_g = Re ⟨J_g Ω, Û Ω⟩.

This includes zero by taking x=y. All 120 skew units are obtained from separated symmetric readings. For any known orthogonal word W=Σ c_g J_g its signed squared vector error is exactly 2−2Σ c_g v_g. The coefficients are real and Σ c_g²=1 by trace orthogonality. This identity has no promise that the unknown action is an orthogonal word. With imperfect baseline the two-port estimate above bounds each coefficient discrepancy on Vψ by (410/3)√ε, so the overlap bound costs at most 16 times that on Vψ. Replacing Vψ by Ω in the final vector distance costs ≤136√ε.

For an actual signed rotation word with grade action T the coefficient support is one coset of image(I+T), of size 2^r with r=rank(I+T), and every nonzero coefficient has modulus 2^(−r/2). Indeed W J_x = ±J_{Tx} W forces equality of magnitudes along translations x+Tx. For each x fixed by T the same identity forces a character constraint B(g,x) on the occupied positions. Nondegeneracy gives exactly one allowed coset since the image equals the orthogonal complement of the fixed space. Thus given the adjoint action including its signs a **single** nonzero coefficient selects the remaining scalar sign, with absolute bias at least 1/16. This last sign test presumes membership in that two-element fiber. Under no such promise use the whole overlap. Section changes conjugate the tests. A detached source sending the right labels can still pass a replay of the formulas without enacting any of the amplitudes.

[Integer replay](bypass.py) checks all 14,400 ordered pulse pairs and all 10,000 hidden port pairs in the real model. It compares direct signed expansion with one-coefficient inversion using the interpreter's actual compiled grade actions and sign responses for 896 word prefixes, covering every support size 1 through 256 in powers of two. The sampled words exercise the general proof. They are not an enumeration of the rotation group.
