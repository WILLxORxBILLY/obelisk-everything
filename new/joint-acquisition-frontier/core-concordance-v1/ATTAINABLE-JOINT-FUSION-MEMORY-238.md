# Core concordance XXIX — exact attainable joint categorical memory: 238 binary distinctions over the same grade action

2027-01-02 13:31 UTC. This closes the attainable residue question in [XXVIII](GLOBAL-FUSION-CONTROL-MOD-FOUR-NONSPLITTING.md), for the **specific, constructed, fully pair-and-triangle-repaired 16-axis library** of XXV–XXVIII. It is an exact generated group theorem, not a free cardinality bound on all possible controls.

## 1. Compile the actual lifts into the mod-four center

Use the two original rank-eight B tables, the sixteen charged axes of XXV, the exact scalar tensorators of XXVI, and the deterministic GF2 correction vectors of XXVIII. In hyperbolic coordinates c=B^T a,b, a grade x with a zero high-digit half-braid label has h_x(y)=i^(c_x·b_y). For the lifted turn g with tensorator alpha, the new half-braid of g x at y has value

    h'_gx(y) = h_x(g⁻¹y) alpha(x,g⁻¹y)/alpha(g⁻¹y,x).

Subtract the baseline exponent c_gx·b_y. The remainder is twice the dual character bit. Read it on each of the sixteen coordinate vectors; this constructs every column of the mod-four center matrix. The actual graded mix and signed cochain repair are not assumed away.

Exact checks for every one of 32 matrices: involutivity, grade reduction, preservation of q_4 on every basis vector and pair sum (sufficient for a quadratic form); all 240 pair relations and all 118 triangle relations of XXVIII reproduce as matrix identities. The component construction is exact integer arithmetic, does not run the native interpreter, and is conditional on the fixed pointed associator model.

## 2. Attainable kernel lower bound: a single relation collision per chart

Full orbit of a nonzero charged grade has 32,640 members in each chart. Generate this orbit by BFS with the supplied 16 axes. At a grade, a chosen word W transports seed axis 1 to it. At the categorical level this gives the involution W G_1 W⁻¹; two different transports of the same axis can differ by a nontrivial kernel element.

With one-based catalogue indices, found the following exact witness (words are chronological; empty history does not identify a physical occurrence):

| chart | same hyperbolic grade | path A | path B |
|---|---:|---|---|
| E |64626|3 1 7 3 4 12 10 16 5 8 11|3 1 7 3 4 12 10 16 5 8|
| U |49318|3 1 2 11 8 13 5 10 14 16 11|3 1 2 16 5 8 10 13 14|

The resulting product of the two involutions is identity on binary grades but is I+2X on the center. Write M=JX, an alternating 16×16 binary matrix, with upper triangular pairs in lexicographic order. The witness M bit masks are

    E: d001000f280c05e4e027c9a0000000
    U: a2ba9d3eb4dd360029b00014d85360.

Conjugating a kernel element by an installed turn transforms M by grade pullback, because the kernel is elementary abelian and g preserves J. Take the GF2 span of this one explicit form and close under all sixteen pullbacks. The exact ranks are 119 in E and 119 in U. Every vector in the generated span is actually attained by a product of conjugates of the verified witness word. This differs from counting formal available cochains.

## 3. Sharp upper bound via a derived Clifford norm

We prove the 119 rather than 120 distinction exactly for this installed compiler. Work over R=Z/4 with its hyperbolic Clifford algebra: generators e_i,f_i satisfy e_i²=f_i²=0, e_i f_j+f_j e_i=δij, and same-family anticommutation. They act by exterior multiplication and contraction on the exterior module of R^b. This is the full matrix algebra: the number projectors e_i f_i and 1−e_i f_i select individual exterior basis states, and multiplication/contraction gives all matrix units between them. The converse dimension bound follows by reordering the 2b generators using the defining relations. In particular the centralizer of every vector is scalar.

Let τ reverse Clifford products and fix each vector. If invertible P implements an orthogonal transformation g by ordinary conjugation on vectors, τ(P)P commutes with every vector (apply τ to the conjugation identity). It is therefore a scalar unit. Two implementers differ by a scalar unit; units of R have square one, so N(g)=τ(P)P is independent of the implementer. It multiplies under composition. We only need this on transformations with explicit implementers below, so no general Skolem–Noether theorem is assumed.

For kernel element I+2X, M=JX is alternating. Such elements multiply by adding M. For basis M_{e_i,e_j} or M_{f_i,f_j}, a corresponding implementer is 1+2 f_i f_j or 1+2 e_i e_j. For off-diagonal M_{e_i,f_j}, i≠j, use 1+2 e_j f_i. Each norm is one, since reversal changes sign at most, which is invisible next to coefficient2. For diagonal cross M_{e_i,f_i}, use P=1−2e_i f_i; τ(P)=−P and P²=1, giving norm -1. These implementers are checked by the displayed anticommutation relations. Thus

    N(I+2X)=(-1)^σ(M),    σ(M)=Σ_i M_{i,i+b} mod 2.

For a unit-norm vector s (meaning q(s) odd), the reflection R_s=I−q(s)^(-1) s C(s,·) lifts its binary transvection. Ordinary conjugation by s is minus the reflection, so multiply its Clifford operator by Γ=Π_i(1−2e_i f_i), which negates vectors. Its norm is (-1)^b q(s). Here b=8, even.

For each installed lift G_j, take s_j in binary hyperbolic coordinates as a mod-four vector. Compute R_s directly; G_j R_s is a kernel map. The formula gives N(G_j)=q(s_j)(−1)^σ(G_j R_s). Exact values on all sixteen E generators are +1; on all sixteen U generators are -1. Each has determinant -1: reflection has determinant -1, the kernel I+2X has determinant 1 since tr(JM)=0 mod2 for alternating M. Thus every word with trivial grade reduction has even length, and its norm is +1 in either chart. The kernel of the actual installed compiler is contained in σ=0. The explicit lower bound just proved fills this 119-dimensional hyperplane:

    K_E = K_U = ker σ,   |K_E|=|K_U|=2^119.

The norm signs are common within each chart because the chosen lifts are conjugate; the exact census is in receipt. More generally every assignment satisfying the pair braid relations on a connected hit graph has uniform norms along those edges, so its kernel must be norm-one under the same representation contract. The attainment proof here is for the constructed library, not all such assignments.

## 4. Joint library: both 119-dimensional residues are independently attainable

The actual two charts share a common chronological word; independence is not assumed. Each grade projection is full O^+(16,2), since the transvection orbit reaches all nonsingular axes as in XXV. The standard finite orthogonal-group theorem gives the simple index-two even subgroup Ω and the Dickson invariant (see [Wilson §3.8.2](https://cjhb.site/Files.php/Books/Book%20Series/GTM/GTM251.The.Finite.Simple.Groups%2C.Robert.A..Wilson.9781848009875.pdf#page=91)). The twelve different hit pairs between E/U include axes 1,11 (silent E, hit U) and 4,11 (hit E, silent U). The square of a pair product then has identity grade in one chart and nontrivial order-three grade in the other. Normal closure in the surjective projection contains Ω, by simplicity. This in both charts proves the joint grade image is precisely

    {(g_E,g_U): Dickson(g_E)=Dickson(g_U)}.

Now compute the action of Ω on K_E and K_U. The 15 products T_1 T_j, j=2..16, generate the even grade subgroup (any even word is a product of pairs involving axis1). On a basis of 119 attained alternating forms, the span of all (T_1T_j)^*M+M has rank119 in each chart, from 1,785 differences per chart. Exact finite coinvariant computation, not an assumption of irreducibility.

Let H be the jointly generated mod-four group, N its joint grade kernel. Its projection on either individual control group is onto by definition. Given k_E in K_E, pick h in H over it; for an arbitrary g in Ω_E pick j in H with grade (g,1), which exists by the grade image theorem. The commutator [j,h] lies in N and E component equals g·k_E+k_E. The exact coinvariant rank proves projection of N onto K_E is all of K_E; similarly onto K_U. Finally, for any n in N, [j,n] has U component zero because j_U has identity grade, both U components belong to the abelian kernel. Its E component is g·n_E+n_E. Again the full rank proves K_E×0 is contained in N. Repeat with U. Hence

    N = K_E × K_U,
    dim N = 238,
    |N| = 2^238.

The full joint lifted group has exactly 2^238 times the size of its grade image. Both charts' categorical residue distinctions really are independently attainable by common native grade words, despite the synchronized Dickson parity and individual norm law. This is a proof of a generated algebraic action, not of physical realization or arbitrary independent supplied gates.

## 5. Exact information and composition law

Admit all center-action questions, including the sign difference for each grade/dual basis pair. For a fixed current binary grade pair there are exactly 2^238 distinguishable joint continuation classes in this generated compiler. One can read 119 independent bilinear bits per chart: leave any one of the eight cross-diagonal entries out of the 120 and reconstruct by σ=0. Thus 238 bits are necessary and sufficient in a fixed-grade exact classical category-action record. This is a probability-free version of the critical binary exponential. Uniform entropy would equal 238 bits only if that weighting were independently stipulated. There is no claim that physical quantum storage must be 238 qubits, that a fixed experiment reaches every class, or that the same history length attains them all.

A present state (g_E,g_U,M_E,M_U) with a specified choice of representative lift suffices for future center actions. The update is finite deterministic composition in the mod-four group; Section XXVIII proves it cannot be a direct grade-only action. It is a genuinely compositional Markov *expression-state* construction under the explicit pointed model, not a Markovian assertion about the underlying physical process. This is precisely analogous to the original force law: the grade-only fiber has two incompatible answers (indeed 2^238); the least complete record factors them by the actual relation action. Keeping a full record need not identify source, encounter grouping, time or hidden environmental leakage.

## 6. Connect to the other fronts, not just this branch

Live board at 13:25 UTC: 61 refs named and pinned, visible new integration session active; main tip still 243185ca at the check, archive preserved. Read recent accessible Codex outcomes, including:
- [Native Arithmetic](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6c5c25129f52e34e7ee114355925d888d171b6ca/new/field-acquisition/DIMENSION.md): exact F18 disclosure dimension threshold n=2r−1 at which worst-case cost stabilizes. Our rank238 class distinction is not its turn complexity, but it now gives a concrete input class for future disclosure and compression calculations.
- [reducibility](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5341a10ebfa70d4d5c958dbd66ba9fa27c850d72/new/discovery-feedback): 4,320 signed states with min adaptive 19 reads and six turns. Its independent-sign and unique-elimination condition is the actionable template for reducing the new center acquisition cost: the 238 direct pair-query bits are an exact information count, not an adaptive turn minimum.
- [Encounter Boundary](https://github.com/WILLxORxBILLY/obelisk-everything/tree/af56e9a001dad135ad6492674e5654853cb5907e/new/encounter-boundary): full ordered elementary trace still admits two minimal eight-turn groupings, k extra bits for k blocks. The new 238-bit result is an effect refinement; grouping is a separate question even after that refinement. Do not collapse them.
- [Blueprint 36](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a0cc3495d051a917f58eb658304060b2d8f571f4/new/blueprint-obligation36): a repeatable nonsynchronized substitute can survive an entire returned observation bank. It shows actual resident identity is independent of even a complete algebraic action record.
- [Papers Correspondences 24](https://github.com/WILLxORxBILLY/obelisk-everything/tree/47f4e89be9223e32ebb7bde9864956be84eb6209/new/correspondences/24): under sharp-input, finite-reversible closed workspace and coherent repeated comparison, supplies the exceptional rotation with k/2−1 protected comparisons. This is the complementary physical resource construction to the 16 charged turn types; its additional assumptions must be checked, not inferred from this algebraic result.
- [Observer 51](https://github.com/WILLxORxBILLY/obelisk-everything/blob/662c4b6e30e31974e1766960a2b4c6a441590793/new/observer-composition/encounter/First.md): positive predecessor changes the next encounter, graph state recovers reduced history only under a distinct permission law. This is precisely why the Markov expression-state assertion above is scoped to the generated group rather than an automatic law of physical causation.
- [Symmetry and Entropy Papers 24](https://github.com/WILLxORxBILLY/obelisk-everything/tree/910f216c6508c1d8d893a1273adf7b690dbf852c/new/paper-frontier/24): exact delayed quantum/classical acquisition and transport bounds. Match its actual query model to the center-action distinctions before claiming a qubit or entropy reduction.
- Master VII and Integration 33 in XXVII distinguish retained coherence, escaped information, and quantum-channel message dimension. None are interchangeable with the discrete state count here.

Highest leverage next bridge: compile the actual 119+119-bit center record directly into the original .obl force/derive/reuse continuation schema, with positive and negative equal-grade kernel witnesses. Then prove the cost of a real permitted center read or show exactly why no read family can access the derived phase. Price L2/L3, actual source continuity and physical error separately. The next geometric acquisition pass should try the sharply optimal adaptive policies of reducibility rather than assume all center pair queries are equally cheap.

This report uses standard Clifford algebra and orthogonal-group mathematics; the explicit norm proof, actual E/U generated subgroup and exact 238-bit joint result are the synthesis. No novelty priority claim, no new Lean/native runtime or hardware claim. Reproduction scripts use the actual original comparison rows and correction vectors from XXVI–XXVIII. 
