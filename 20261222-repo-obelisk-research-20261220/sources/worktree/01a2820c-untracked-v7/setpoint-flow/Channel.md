# A delayed boundary question determines the whole channel

**Written theorem.** A maximum run of sharp questions that reveal nothing about the original answer constrains the next question to a disk. Field symmetry reduces the disk to a diameter. Preservation of the simultaneous exchange sign picks the endpoint with certain reversal. For a general point of the diameter the whole channel after one cycle is a fermionic product channel, with its coefficient fixed by that single sign.

## The experiment and its exact assumptions

Take one sharp binary question A with both answers on a Hilbert space of dimension 2ᵐ, m≥1. Use the same unital completely positive map T on the full matrix algebra each step, in the Heisenberg picture. A trial at lag j makes only the final read of A, so its input observable is Qⱼ=Tʲ(A). Sign expectations range from −1 to 1. No generator, coherent implementation, locality, binary word representation, or traversal of a gap is assumed.

Set L=2m. Suppose that for j=1,…,L−1

1. Qⱼ is sharp and nonconstant, meaning Qⱼ²=I with both signs possible.
2. At each fixed j, the answer law is the same on **all** preparations certain of A, pooling both signs of A. The common law may depend on j. No particular probabilities are prescribed.

This is a loss of predictability relative to one original comparison. It leaves open what can be read from coherences. Agreement just on two calibration states, or a single trace correlation of zero, would be weaker. If a faithful stationary state exists it suffices to check sharpness and nonconstancy at L−1. Indeed I−Qⱼ₊₁² ≥ T(I−Qⱼ²) ≥ 0 by Schwarz. Pairing with that state propagates zero defect backwards, and a constant would stay constant. With no faithful state we use condition 1 as stated.

For the field-symmetric conclusion assume a fixed Hermitian involution J with JAJ=−A and

    T(J M J) = J T(M) J   for every M.

In the [section construction](Generator.md) J exchanges every side and A compares the first with the fixed cap. **Covariance** under this relabeling is weaker than **conservation** T(J)=J. No λ is supplied as input. We first solve the problem even without J.

## 1. One comparison forces the full Clifford algebra

Write Qⱼ in the two A blocks. By polarization condition 2 makes both diagonal blocks the same scalar c. In Qⱼ² the off-diagonal block is then 2c times the original off-diagonal block. If c≠0 the latter vanishes, leaving the excluded constant. Hence c=0. All the early laws are fair, and AQⱼ=−QⱼA.

For every i≤L−2, T acts multiplicatively on either side of Qᵢ. Here is the finite proof. Write T(M)=V*π(M)V with V the isometry stacking its Kraus operators and π a direct sum of copies of M. The squared norm of (I−VV*)π(Qᵢ)V on a vector is the quadratic form of I−Qᵢ₊₁², hence zero. Thus π(Qᵢ)V=V Qᵢ₊₁, and the adjoint identity handles the other side. This is the sharp-element case of the multiplicative domain [described in Rahaman, Theorem 1.1 and Theorem 1.2](https://arxiv.org/pdf/1701.06205#page=4).

Apply T repeatedly to the anticommutation of A and each delayed question. At each shift the earlier factor is in the multiplicative domain. All Q₀,…,Q_L₋₁ now anticommute in pairs. Also Q_L anticommutes with Q₁,…,Q_L₋₁ by applying T once more to the corresponding pairs with Q_L₋₁.

Every nonempty ordered subset product of the first L has trace zero. For an even subset conjugate by a member, for an odd one conjugate by a nonmember, available since L is even. Either choice changes its sign. Distinct products are therefore orthogonal under normalized trace, since a product against another reduces up to sign to their symmetric difference. There are 2ᴸ=4ᵐ such products including identity. They are a basis. Thus the first L questions already generate **the entire algebra**, with no unused multiplicity. Simultaneous exact access in the earlier memory problem needs m coherent qubits. A convenient comparison for this Clifford basis and its final complementary generator is [Wehner and Winter, section I](https://arxiv.org/pdf/0710.1185#page=2).

The size assumption can be weakened. The relations themselves give matrix units for a copy of M_(2ᵐ), by mapping the standard subset products in [Generator](Generator.md) to these products with the same multiplication and adjoints. Its diagonal matrix units have equal rank because the off-diagonal ones map their ranges isometrically onto one another. Thus any finite dimension below 2^(m+1) which supports the hypotheses must already equal 2ᵐ. Extra spectator blocks at twice this dimension can carry different answers and invalidate a single scalar law.

## 2. Solve for the missing image

Put H=iᵐQ₀⋯Q_L₋₁ and W=iᵐQ₁⋯Q_L₋₁. Thus H is a Hermitian involution anticommuting with all L questions, H=Q₀W, W²=−I, WQ₀=−H, WH=Q₀. Conjugating each basis product by an individual Qⱼ multiplies it by (−1) to the power of its size minus membership of j. To be negative under every j=1,…,L−1, an even subset must contain all these indices and so is the full set. An odd subset must avoid them all and so is {0}. Consequently for real a,b,

    Q_L = a Q₀ + b H,      a²+b² ≤ 1,
    T(H) = W Q_L = b Q₀ − a H.

The disk bound follows from Q_L²=(a²+b²)I and positivity. The second line uses multiplicativity on the first L−1 factors. In fact **these images determine T on every matrix**. An ordered product has at most one occurrence of the last question. Pull all earlier factors through T.

Every point of this disk occurs for a fixed admissible initial Clifford frame. On the circle the shifted list is another sharp anticommuting frame. It gives a unital *-automorphism by sending the ordered product basis to the new one. Convex combinations of circle maps agreeing on the first L−1 images fill the disk and preserve all stipulated early iterates. This also proves sufficiency without assuming that every contractive prescription for quantum data is implementable. Without field symmetry even a perfect early run allows the next question to be H.

## 3. Field symmetry, conservation and exact return

By covariance J anticommutes with every Qⱼ, including Q_L. The only basis direction odd under all first L questions is H, so J=±H. Since H itself is J-even, b=0. Write λ=−a. It follows that

    T(J) = λ J,        −1 ≤ λ ≤ 1,
    Tᴸ(A) = −λ A,      T^(rL+s)(A) = (−λ)ʳ Qₛ   for 0≤s<L.

All these cases occur. On a definite initial sign the chance of getting the same sign is ½ at every nonmultiple of L and (1+(−λ)ʳ)/2 at rL. For λ=1 the first reversal is certain and the first signed return is exactly 2L. For λ=−1 the first signed return is L. For λ=0 the answer stays fair at every positive time. The two extremal cases are automorphisms, even though the hypotheses allowed noise. [Flow.lean](Flow.lean) checks the central sign argument for arbitrary odd numbers of crossings once the ordered product is preserved.

Conservation has a direct physical meaning in this experiment. T(J)=J holds **if and only if** every Kraus operator commutes with J. The isometry argument in section 1 gives necessity component by component, and unitality gives sufficiency. This condition already implies covariance. In the local construction every internal axis commutes with J, so conservation follows from the chosen resources. In a merely covariant device the environment can instead carry away a sign. In particular relabeling symmetry is insufficient to select the reversing endpoint.

There is a sharp obstruction to extending the early run under field symmetry. If Q_L were sharp and nonconstant and also independent of A on definite preparations, it would have to be fair there. The formula forces λ=0, making Q_L zero and unsharp. The maximum such run is therefore L−1 delayed questions. The local sweep attains it.

## 4. The entire loss law

For an ordered product M of k distinct Q's,

    Tᴸ(M) = (−λ)ᵏ M.

During L shifts each factor crosses the last position once. Multiplicativity on all other factors applies regardless of where this one occurs in the product. No two positions collide. Equivalently, apply the one-step formula to an ordered monomial, reorder with the anticommutation signs, and follow the factors back to the original order. All reordering signs cancel. By linearity this specifies the channel on every input. At |λ|<1 every nonscalar component decays. The existence of even **one** nondecaying nonscalar observable forces |λ|=1, so it already forces an exact recurrence, with the sign still to be resolved. At λ=0 the device is completely depolarizing after L steps. At λ=1 the half-period map is J-conjugation.

After removing conjugation by J if needed, this is exactly the equal-attenuation case of [Bravyi's fermionic product channels](https://arxiv.org/pdf/quant-ph/0507282#page=1). The channel family is known. The implication here runs from the early operational conditions to its emergence as the L-th power of an initially arbitrary channel. For example, in the canonical order the sign Zᵣ is proportional to the product of the first 2r−1 questions. At L=6 the two cap responses are therefore −λ and −λ⁵. A different sweep can give different word degrees for specific physical probes. The degree law always refers to the actual first L questions.

For a concrete realization use the positive coherent sweep U of [Generator](Generator.md), with T₊(M)=U M U*. Follow it on observables by the mixture of identity and conjugation by W, with weights (1+λ)/2 and (1−λ)/2. W commutes with Q₁,…,Q_L₋₁ and reverses Q₀. Thus only the wrap from Q_L₋₁ changes. For three gaps W equals YXX up to phase. In Schrödinger order use Kraus matrices proportional to U* and U*YXX. The [native example](receipts/echo.in.json) takes amplitudes 4/5 and 3/5, giving λ=7/25, with exact rational probabilities. This family maps *all* ordered products as above.

## 5. What the hypotheses cost

* Drop sharpness. A fully depolarizing step gives every early fair answer but generates no Clifford frame. Reading and discarding the original side after each coherent step is another failure in the native experiment.
* Drop early loss. Identity conserves J, keeps every question sharp and leaves A unchanged. A generic tilted gate can retain some early information and avoid any exact period.
* Keep covariance only. All values of λ occur, with identical first L questions. Even an exact early quantum calibration cannot choose between those futures.
* Drop the fixed channel. Agree up to lag L−1, then choose the last step freely. The shifted anticommutators used above no longer follow.
* A setup with no actual update can still carry the entire static algebra and every formula for possible updates. A prediction for repeated use is not an explanation of why the first use occurs.

## 6. Which classical record can survive?

**One-step consequence.** Allow an arbitrary implementation with an extra classical report, or with arbitrary retained environment memory, provided that ignoring the extra output still gives the stipulated system channel. This is a different question from restricting the quantum system itself to be classical. In the covariant case every extra output depends on the input through the binary sign

    R = −i A J.

This is Hermitian and squares to I. It is ±iW, and in the example R=YXX. It is fixed by the original end comparison and simultaneous field exchange, regardless of which intermediate questions occurred. It can be defined before the update is selected.

To see this, take T₊ to be the λ=1 automorphism for the actual frame. It is implemented by a unitary, as follows by carrying one system of matrix units to the other. The classification gives T(M)=p T₊(M)+(1−p) R T₊(M) R, with p=(1+λ)/2. Equality holds on *every product* since R reverses only Q₀ among the shifted frame axes. Thus a dilation in state order first applies

    ψ ↦ √p ψ ⊗ |0⟩ + √(1−p) Rψ ⊗ |1⟩,

then applies the coherent unitary on the system. After tracing out the system the two diagonal entries of the environment are p and 1−p. The off-diagonal is √(p(1−p)) times the initial R expectation. Equivalently its state is a mixture of the two pure flag states

    f± = √p |0⟩ ± √(1−p) |1⟩

with the input R probabilities. This identity extends to entangled inputs by linearity on matrix entries. With a reference one retains the corresponding two subnormalized reference states.

There is no better implementation exposing a different statistic. For 0<p<1 the two system Kraus operators in this dilation are linearly independent. Stack their vectorizations as columns K. For any other dilation, its column matrix L satisfies LL*=KK* by equality on the input matrix units. Ranges coincide. Applying a left inverse gives L=KC with CC*=I. Thus the larger environment differs only by an isometry on the flags, followed possibly by discarding an output. When p is an endpoint the single Kraus operator gives a constant environment. In particular every classical instrument refining this channel is a measurement of these two flags.

For equal priors on the two definite R signs, the optimum chance of a correct guess and the chance of reversing A at L satisfy

    Pguess = (1+√(1−λ²))/2          Preverse = (1+λ)/2
    (2 Pguess−1)² + (2 Preverse−1)² = 1.

Indeed the difference of the two flag density matrices has off-diagonals 2√(p(1−p)) and zero diagonal. Selecting its positive eigenspace attains the maximum binary success probability. Any actual report can do worse. The second identity uses a different initial preparation, definite for A, and L uses of the same *unconditioned* channel. Conditioning feedback on previous reports would change that channel model. This is a familiar two-state distinguishability calculation. The restriction to this particular record and the appearance of its overlap in a delayed response follow from the classification.

At p=16/25 the best flag read is 49/50 correct, while the original answer reverses with probability 16/25. At λ=0 an exact report of R is possible and the system loses every initial distinction after L steps. At |λ|=1 the system returns exactly and the environment carries no input information. A measurement of R never distinguishes the two A eigenvalues on their definite preparations, since R anticommutes with A. A classical record of a *different* sign cannot silently be substituted.

The zero-leakage condition alone in this experiment forces one of the two exact recurrences. Selecting λ=+1 specifically still needs preservation of the whole exchange sign. The result concerns what an implementation can reveal, even if an experimenter chooses never to read the flag.
