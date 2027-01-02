# Core concordance XIV — native masked memory has an exact all-party Hamiltonian requirement for dynamism

January 2, 2027. Continue [Core XIII L2/L3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7469d688144cb1906e6d43c0a1ffcd49762502ad/new/joint-acquisition-frontier/core-concordance-v1/L2-L3-STATE-LAW-AND-NATIVE-INTERFACE.md), [Core XII parity recovery](https://github.com/WILLxORxBILLY/obelisk-everything/blob/76dbd9d73b7e1512726ed192987ba284b0ac640c/new/joint-acquisition-frontier/core-concordance-v1/PARITY-DESCENT-AND-COHERENT-RECOVERY.md), [Core XI hidden resource](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md). This is an explicit theorem about the represented native signed algebra and its full hidden-coherent-memory contract, not a physical derivation of the running Hamiltonian. It connects L3 to the actual interaction order needed to keep all the relational information intact.

## 1. Setup: the exact masked logical algebra

Use the signed grade words of either original E/U chart, d=16, J_a J_b=(-1)^eta(a,b) J_(a+b), with real matrix trace orthogonality and every nonidentity grade traceless. For odd n≥3 defined in Core XI, the algebra embedding

    j_n(X)=U_n†(X⊗I_env)U_n,
    j_n(J_a)=J_a^{⊗n}

follows from the explicit parity/difference permutation. Denote its range by A_n. It is a full matrix algebra on the logical factor tensored with identity on the environmental factor. Normalized encoded states are Ω_n(σ)=j_n(σ)/d^(n−1); preserving the entire encoded state family means preserving A_n, not only recovering a selected terminal answer. Every proper marginal is uniform under this family. The norm below is normalized Hilbert–Schmidt: ||X||_{2,N}²=tr(X†X)/dim.

The Hilbert–Schmidt orthogonal projection E_A onto A_n is the trace-preserving conditional expectation: in the unpacked coordinates it replaces the environment by its normalized partial trace. It is a bimodule map, E_A(XY)=E_A(X)Y and E_A(YX)=Y E_A(X) for Y∈A_n. These are immediate finite matrix identities. Every operator supported on a proper subset of the n physical shares has scalar E_A, since its inner product with J_a^{⊗n} is zero for all a≠0 (one omitted trace factor is zero). Thus a sum of such terms also has scalar E_A.

## 2. Exact all-party Hamiltonian theorem

**Theorem.** Let H be any Hermitian sum of terms each acting on strictly fewer than n of the physical shares (terms may have arbitrary overlap, strengths, signs and noncommuting local actions). If its continuous unitary flow preserves the entire masked state family, it induces zero logical dynamism: every Ω_n(σ) is stationary under H. The minimum interaction order for a nontrivial continuous, exact, all-input mask-preserving Hamiltonian is precisely n.

Proof. Preservation for every t implies [H,A_n]⊆A_n by differentiation at zero. For any X∈A_n, this commutator therefore equals its conditional expectation,

    [H,X] = E_A([H,X]) = [E_A(H),X] = 0,

because E_A(H) is scalar for all proper-support Hamiltonian terms. Conversely, for any intended logical Hermitian G with nontrivial action, the Hamiltonian H=j_n(G) implements exactly e^(−itG) on σ and preserves the full encoded family. Its nonidentity terms have full n-party support, because j_n(J_a)=J_a^{⊗n}. This is a constructive sharpness statement in the supplied algebra, not a claim that native .obl already supplies arbitrary real coefficients or an n-party interaction.

Equivalently for any mask-preserving H (with any supports), H decomposes as j_n(G)+H_commuting with H_commuting in A_n's commutant, and E_A(H)=j_n(G)+scalar. To prove this, unpack to logical⊗environment, expand in environmental Hermitian basis with its traceless nonidentity terms, and use [H,X⊗I]∈A_n for every X to force those nonidentity environmental coefficients to be scalar on the logical factor. Thus only the actual full diagonal-word projection induces the logical generator. Any genuine physical model with extra supplied memory, changing state domain, active intervention or measurement is outside this simple closed Hamiltonian theorem; it must not be quietly treated as its counterexample.

**Direct L2/L3 consequence.** In the later ratified quantum-field scope, for any positive valid L2 and physical running H as above, C_H(Ω_n)=0, because [H,Ω_n]=0. Accordingly m_dyn=0, L3=1 and D=0 regardless of purity or connectivity. The hidden state can contain exactly recoverable coherent information, even the flat-ray 5/8 resource, while admitting no nontrivial continuous logical motion under proper-support Hamiltonians that preserve the full masked relation. This is an exact form of the rest/activity distinction: activation and availability of information are not logical use. It joins the original R-046 dynamism formula, Core XI separability and the three-copy memory code.

This is not a generic denial of local physical motion: if the local Hamiltonian takes the state out of the mask family, it can give positive full-state D. Such a D is not evidence of successful *continuing encoded* logical operation. It is exactly what the native interface must test, rather than count any possible state motion as ability to retain the relationship.

## 3. If temporary leakage is permitted: exact first- and lower-order obstruction

Even if H does not preserve A_n, the decoded first derivative is zero for every X∈A_n:

    E_A([H,X])=[E_A(H),X]=0.

For a Hamiltonian written as k-local terms (1≤k<n), the r-th nested commutator expansion for X=J_a^{⊗n} involves only terms whose union of supports has size ≤rk. For rk<n, each product outside this union retains the unchanged J_a. Therefore its projection on J_b^{⊗n} for b≠a is zero by trace orthogonality of that omitted share. Thus the projected Heisenberg evolution has no off-diagonal logical grade mixing through order r<ceil(n/k); only within-grade scalar change may occur. This is an assertion about a Taylor expansion of an actual declared bounded finite H, not a physical time axiom at primitive level.

For k=1 this order threshold is sharp. Choose a charged v and a symmetric a with B(v,a)=1. On every individual share apply the same signed continuous rotation R_v(t)=e^(tJ_v). Up to the forced product signs, conjugation of J_a is cos(2t) J_a+sin(2t) J_(a+v). The product of n such transforms, projected onto the masked algebra, keeps only the two diagonal tensors, with coefficients cos^n(2t) and sin^n(2t). The latter starts precisely at order n. The intermediate off-diagonal tensors are outside the protected mask. At a generic small nonzero time this is not unitary logical rotation and loses logical coefficient norm; at exact quarter-turn endpoints the mask returns. Do not price that intermediate as staying in the original logical algebra. Identifying discrete signed-vector return with continuous coherent control was the earlier pitfall.

## 4. Exact product-unitary classification and sharp half-angle gap

For any unitary product across the n original shares T=⊗ U_i, suppose T A_n T†=A_n. For each input word J_a, expand U_i J_a U_i† in the grade basis. Their tensor product lies in the span of diagonal word tensors J_b^{⊗n}. The support of its expansion is the cartesian product of the nonzero supports of each local coefficient vector; therefore every support must contain exactly one grade, the same grade across all i. Each local U_i is a Pauli-normalizing Clifford unitary with a common symplectic grade map (independent allowed signs or phases). The induced logical gate is Clifford, not an arbitrary continuous native rotation. Conversely for the real signed native Clifford group, taking the same representative on every share realizes its logical gate (odd n preserves signs). For arbitrary complex Clifford C, use one C and (n−1)/2 pairs C and its complex conjugate: because the J words are real, the paired coefficients are conjugates and their phases cancel, while the grade map is common. All complex Clifford logical gates therefore have exact product realizations. These results concern the specific mixed subsystem code, not a generic stabilizer subspace classification.

Even allowing the attempt to leave the masked algebra, the **sharp worst-grade Heisenberg error** for a product unitary trying to implement one logical non-Clifford half-angle e^(πJ_v/8) is

    min_T max_a ||T j_n(J_a) T† − j_n(R J_a R†)||_{2,N}
       = √(2−√2),

where the minimum is over products of n independent local unitaries and R=e^(πJ_v/8).

Proof. Choose a with B(v,a)=1. The target is the equal-magnitude sum of two distinct orthonormal diagonal tensors, hence has two equal Schmidt coefficients 1/√2 across any nontrivial cut of the operator Hilbert spaces. A product-unitary image of J_a^{⊗n} is itself a normalized product tensor, whose overlap magnitude with that target is ≤1/√2. The distance is at least √(2−√2). The identity product attains this maximum: commuting grades are unchanged, anticommuting ones have exactly that norm distance from their original word. This lower bound uses a normalized operator-space discrepancy, not diamond norm, target channel infidelity or a lab fault probability.

The exact Clifford classification and min error bound also apply to transversals across any partition into at least two cooperative blocks, with one nuance: an even block's repeated words form an abelian character representation rather than a full Pauli matrix algebra, so its unitary need only normalize those character sectors, not act as a usual Clifford on all unused block degrees. At least one odd block exists, and orthogonal product support forces a common signed grade map on all blocks; the induced logical action remains Clifford. Every nontrivial cut still yields the same two-term Schmidt obstruction. A single global block, or the conditional inter-block mechanism of Core XII with paid record and clean re-encoding, is the different contract where non-Clifford action can be possible.

## 5. A robust version: near-preservation forces near-local Clifford actions

Take n individual shares. Let a product T=⊗U_i have squared leakage ≤δ<1/18 from A_n for **each** normalized Hermitian encoded word (replace J_a by its Hermitian phase P_a inside the same complex matrix span). The diagonal projection weight is Σ_b ∏_i |c_{i,a,b}|² where c are the orthonormal Hermitian Pauli coefficients of U_i P_a U_i†; phase conventions in j_n(P_a) do not change this weight. Since it is at least 1−δ, each marginal coefficient distribution has one maximum ≥1−δ. All local maximizers must agree: otherwise independent samples from two such marginals disagree with probability at least (1−δ)²>δ. Put ε=√(2−2√(1−δ)); each local conjugate lies within ε of a signed Hermitian Pauli with this common label.

For each i, distinct input Pauli directions remain orthogonal, and 2ε<√2 gives injectivity of the chosen output labels. Compare products on two input words: actual multiplication is exact, the product of the approximants differs by at most 2ε, and comparison to the approximation of the sum word adds ε. Since 3ε<√2 for the stated δ, equality of the resulting Pauli products is forced (different grades or phase factors have normalized separation at least √2). The label map is linear, symplectic and signs respect multiplication. Hence there is an exact Clifford C_i inducing that signed map (full matrix algebra automorphism). Let W=C_i†U_i. Averaging over Pauli words yields

    (1/d²) Σ_a ||W P_a W†−P_a||_{2,N}²
      = 2(1−|tr W/d|²) ≤ ε².

So after a common local phase choice,

    ||U_i−e^{iφ_i} C_i||_{2,N} ≤ ε.

This is a uniform per-word leakage statement, not an average laboratory certification with finite observations. The premise must be established for the relevant full grade bank. The approximate proof identifies exactly the discrete stable grade map and phase information to be certified by the actual .obl/Force continuation questions. No claim that δ is optimal; the half-angle discrepancy in §4 is sharp.

## 6. Prior art and operational directions

General transversal-universality obstructions are established, especially [Eastin–Knill](https://arxiv.org/abs/0811.4262) and [approximate covariance/error correction](https://arxiv.org/abs/1902.07714). This hidden-state construction is a different mixed subsystem representation (complete information loss on erasure, not a conventional erasure-correcting code). Here the all-party Hamiltonian locality condition, finite-order projected mixing, exact Clifford product classification and sharp half-angle bound are derived directly from the native grade diagonal embedding. World priority for these scoped results is not certified.

This is the next load-bearing connection to L2/L3 and quantum causal deterministic computation. The original eight roots and exact signed table generate the grade algebra; the odd-copy permutation stores a quantum state entirely in the relation; the mathematical model can force the precise type of interaction required to make its D nonzero without destroying the stored relation. It does not force the next actual encounter. The protected conditional operation, source-bound reference, higher-order coherent preparation and supplied running generator are now concrete necessary resources, not generic added abstractions.

Test in both E/U charts: use original charged grade 1 and symmetric grade 54. Independent exact row-mask checks give q(1)=1, q(54)=q(55)=0 and B(1,54)=1 in both E and U; eta(1,54)=0, so J1 J54=J55 in both. The finite grade rule T_1 sends 54 to 55, so the formula in §3 and §4 uses precisely these two actual grades and their common native product sign. Verify actual source-bound full interaction H=j_n(G) or explicitly charged intermediate leakage and restoration. Compare positive L2, full-state motion, logical zero first derivative, entropy factor and the real signed/phase-sensitive control of Core XIII. Do not claim an operational .obl synthesis until it has been generated and executed with the original interpreter. Runtime and geometry lanes should also carry the declared p_X and κ, not substitute finite comparison rank for spatial fragmentation.

No historical code changes, physical tests, Lean reruns, or universal-priority claims here. This is an additive written theorem and acceptance target on the existing isolated common branch.
