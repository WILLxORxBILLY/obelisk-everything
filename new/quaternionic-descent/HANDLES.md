# Do both handles act on the same physical subsystem?

[Independent-use test](MEMORY-CUT.md) · [Single-specimen alternative](MIXER.md) · [Locating the operation](LOCATOR.md) · [Native cases](handles.obl) · [Replay](handles.py)

A label on a qubit wire can move along with the state. Before asking which physical handle received an action, can one check whether two handles even refer to the **same physical matrix factor**, allowing for completely unknown orientations? Yes under either of two explicit additional interventions. With the two handles alone there is an exact obstruction even if we grant every pairwise sign, coherent access and unlimited time.

## 1. What survives every original cross sign?

Use [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol). At one cut take a finite specimen S⊗E, d=dim S=16. Two named handles carry unital copies of the full matrix algebra. After one fixed choice of coordinates their words take the form

    A_x = J_x ⊗ I,        B_y = U (J_y ⊗ I) U†.

This follows by choosing matrix units in each algebra, using equivalent equal-dimensional diagonal ranges. E has arbitrary finite multiplicity. An independently specified reversible evolution between two positions can be included in U by pulling the second action back to the cut. U is fixed across tests unless stated otherwise. The target is equality of the spans A=B. This allows a change of basis on S. It asks nothing about the name assigned to a microscopic object outside this algebra.

**First collision.** In an aligned common frame, A_x B_y = (−1)^b(x,y) B_y A_x where b is the actual [comparison](bank.py). For disjoint commuting handles the hot pair 1,2 instead commutes. Interfere the two orders by surrounding the single B₂ invocation with a controlled A₁ and its controlled inverse on the same branch. A minus result distinguishes the aligned case perfectly. Scalar lift choices cancel. With an arbitrary frame, coherently average all 256 such conjugations at any fixed nonzero y. The zero component is the conditional expectation onto A′, the commutant, by character orthogonality. It kills every common local traceless B_y and fixes a commuting B_y. This separates the promised dichotomy on **every** input. Intermediate cases require more.

**Classification.** Suppose the aligned cross equations hold as operator identities, even just for the 8×8 generator pairs. They then hold on the entire bank by multiplication. Expand B_y in the J basis on S. Under all A conjugations the only possible grade is y because the comparison rows separate. Thus

    B_y = J_y ⊗ D_y,      D_0=I,      D_y D_z = D_{y+z}.

The last identity uses the *same signed multiplication section* at the two handles. The η sign cancels. Therefore the D are commuting unitary involutions. All characters are native, since b is nondegenerate. In particular

    D_y = Σ_g (−1)^b(g,y) P_g

for orthogonal projections partitioning I_E. Conversely every such hidden choice is realized by U=Σ_g J_g⊗P_g. The algebras coincide precisely when one projection exhausts E. Two nonzero projections always give a y distinguishing them. Even a single hidden bit controlling J₁ already defeats the inference. The A twirl also gives exactly the common answer on this example.

**Absolute limit with these controls.** Every sequence of A and B operations, arbitrary coherent choices, ancillary work and adaptive measurements restricted to these operations is block diagonal in the hidden projections before reading the external record. Tracing E removes all cross terms. With a product initialization the transcript is precisely a mixture over legitimate common handles with fixed orientations J_g, for any number of queries. The same argument holds for several specimens sharing the same hidden block. A procedure required to accept every honest orientation with certainty must accept this unequal pair with certainty. For bounded error, its distinguishing advantage against the corresponding honest mixture is zero. Even a phase-sensitive implementation of the two families does not repair the collision. A supplier allowed to replace **all** interventions together by equivalent ones is still beyond reach.

## 2. A complete test if the hidden degrees can be refreshed

Replace the S input by a private state, leaving a fixed E state σ independent of it. Extract the state at B. In these coordinates the transfer channel is

    N(X) = tr_E [ U† (X ⊗ σ) U ].

This requires physical injection and extraction. Ignore any unrelated register carrying the former input. Use two independent realizations of this same channel. Let ρ be its normalized Choi state. The [eight-wire experiment](MEMORY-CUT.md#1-what-is-actually-interrogated) with Bell input x and output y reads a sign of expectation

    p_σ = tr ρ²,       Pr[reject] = (1−p_σ)/2.

All grades and their exchange eigenvalues come from the bank. The reading has no unknown orientation parameter. In particular the **same** physical model on two copies must include independent hidden states. Without that independence the reading is an exchange on a joint process. [Memory cost](MEMORY-CUT.md) quantifies the resulting substitution.

**Exact criterion.** For full-rank σ, p_σ=1 if and only if A=B. More generally it is equivalent to a single Q on S and isometry W on the supported multiplicity such that

    U†(v ⊗ e) = Qv ⊗ We     for all v ∈ S and e ∈ supp σ.

Indeed purity one is Kraus rank one, so trace preservation gives a unitary Q. Diagonalize σ. In a basis of E every Kraus operator √σᵢ ⟨j|U†|i⟩ for σᵢ>0 must be proportional to Q. The scalar coefficients after dividing by √σᵢ give W, isometric by unitarity. The converse follows by substitution. Hence this support reduces all B actions, and on it B_y acts as Q†J_yQ on S. With full support U is a product. Conversely equality of the algebras gives an automorphism of the full matrix algebra, implemented by a unitary on S by choosing matrix units. Removing that unitary leaves an operator in the commutant, so U is a product. No conclusion about unprepared blocks can be inferred from p_σ alone. Take σ supported entirely on one of two hidden orientations.

For a commuting split the output is constant, giving p_σ≤1/16. For the hidden family in §1 let π_g=tr(σP_g). The induced channel is the mixture of orthogonal grade conjugations and p_σ=Σ_g π_g². Two independent fair hidden choices give p_σ=1/2, shared choices give exchange mean one. The uniform independent 256-way mixture gives p_σ=1/256. Under the aligned cross promise a *stronger* experiment is to read the transfer Choi grade on each independent use. It is distributed exactly as π. A disagreement then rejects with probability 1−p_σ. For these cases the Rust engine checks the two-draw obstruction and repair on all sixteen pairs of the first hot plane. No single equal pair certifies a point mass.

## 3. Turn approximate agreement into a guarantee for future words

Fix a purification ξ of σ and consider the isometry Vv=(U†⊗I)(v⊗ξ). A top eigenvector of ρ gives a unit environment vector ζ for which D=(I⊗⟨ζ|)V is a contraction with tr(D†D)/d=λ_max(ρ)≥p_σ, by the Schmidt decomposition of the purified Choi vector. Extend its polar factor to a unitary Q. Then tr(Q†D)≥tr(D†D) by the singular values. Consequently

    ‖V−Q⊗ζ‖_op ≤ ‖V−Q⊗ζ‖_F ≤ √[2d(1−p_σ)] = ε.

Here Q⊗ζ denotes v↦Qv⊗ζ. On input v⊗ξ, replace any single B block U(C⊗I)U† by (Q† C Q)⊗I. The forward substitution costs at most ε in vector norm. The backward substitution costs at most ε by applying the forward bound to the desired preimage and using unitarity. This also holds with an external reference and C acting jointly on that reference and S. Telescope with earlier blocks ideal so ξ is unchanged. **Any strategy with ℓ B blocks interleaved with arbitrary A and external interventions differs from the single common-frame implementation in output trace distance by at most min(1,2ℓε).** Measurements and classical feedback follow by dilation. Consecutive B operations count as a single block. The strategy has no independent access to the multiplicity, and a time-dependent application needs the same reversible identification throughout. This is a state-dependent guarantee. Even full support with negligible weight on one exceptional block permits large worst-case error there.

For n independent pairs and no rejection a one-sided level α lower limit on p_σ is max(0,2α^(1/n)−1). It follows by inverting ((1+p_σ)/2)^n. Finite passes cannot prove exact equality. Use fixed n and include all trials. Unaccounted noise or leakage invalidates this calibration.

## 4. A sharp joint test for approximate signs and approximate common support

Use tracial preparation σ=I_E/m, m=dim E. Write τ for normalized trace on the space indicated by the argument, use normalized Hilbert–Schmidt norms, and put p=p_σ. For the orthogonal projections onto the two operator spaces the following quantities are identical.

    p = Tr(P_A P_B)/256
      = (1/256) Σ_{x,y} |τ(A_x† B_y)|²
      = Σ_{g,h} |τ(U_g† U_h)|²,         U=Σ_g J_g⊗U_g.

Indeed the transfer matrix of N in the normalized grade basis consists of the overlaps in the middle expression up to conjugation or transposition. In matrix units its squared Frobenius norm is d² times normalized Choi purity by rearranging entries. The last expression follows by expanding U† in the channel formula. The Choi state in the vectorized J_g† basis has the coefficient Gram matrix up to transpose. Thus p is also operator Schmidt purity of U. In particular ‖P_A−P_B‖²_F=512(1−p), with the ordinary operator-space matrix norm here.

Now let δ be the average failure probability of the **cross-sign** interference in §1, with x and y independent uniform including zero and the whole specimen tracial. On an arbitrary U put

    M_g = U_g U_g†,     π_g=τ(M_g),     c=Σ_g π_g².

These M form a positive operator valued measure since tracing UU† over S gives Σ M_g=I. The π are obtainable as individual Choi grade probabilities. The new constraint on the two experiments is

    p − 2δ  ≤  c  ≤  p,         max_g π_g ≥ c.

**Proof.** Expand B_y=Σ_z J_z⊗F_{zy}. Conjugation by A_x supplies exactly the character of z. The signed interference at x,y is the sum of (−1)^b(x,z+y) ‖F_{zy}‖² over z. Averaging x keeps only z=y. In U(J_y⊗I)U† that coefficient is Σ_g (−1)^b(g,y) M_g. Parseval over y gives 1−2δ=Σ_g τ(M_g²). By Cauchy against the normalized identity,

    |τ(U_g†U_h)|² ≤ τ(M_g M_h).

The left side summed off the diagonal is p−c, and the right side summed there is 2δ. The final maximum bound follows by averaging π_g with weights π_g.

**Sharpness and interpretation.** A fair hidden choice between 0 and 1 has δ=0 and p=c=1/2. Conversely U=(I+J₁)/√2 on S alone gives p=1 and c=1/2 with δ=1/4. Thus the coefficient 2 cannot decrease, and the two losses distinguish different failures. More generally replacing J₁ by J₁⊗Z with Z a diagonal involution gives p=(1+τ(Z)²)/2. No absolute phase is read in either experiment.

The largest π is the best process fidelity to **one fixed native grade** (inverse signs irrelevant). Use that grade as Q in §3. The environment component along its Choi vector has norm √max π, so choosing the normalized component gives ε≤√[2d(1−√max π)]. In particular p and δ force a single approximately valid orientation simultaneously for every future word, up to the explicit length loss. If its name is needed, draw Choi labels independently. For p−2δ>1/2, a strict majority identifies it except with probability at most exp[−2n(p−2δ−1/2)²] by the Bernoulli tail bound. This is a **frame** certificate. Identical physical injections and extractions can still mask arbitrary exchanges between the cuts.

## 5. Execution

Run `python3 -B handles.py "$OBELISK_LANG"` and `lean Handles.lean`. [Native program](handles.obl) reuses [all 32 words](native-plane.obl) byte for byte and extends that same first plane by comparison, XOR, intersection, coverage and forcing. [Python](handles.py) checks the interpreter receipt, all 65,536 cross signs using the native rows, the eight indispensable character coordinates, the native swap character sums and the independent versus shared examples. [Lean](Handles.lean) proves rigidity and a concentration consequence for arbitrary finite integer multiplicities (including any rational weights on clearing denominators). The matrix arguments are above. The [complement intervention](MIXER.md) reaches the same p on a single specimen without the independent hidden draws.
