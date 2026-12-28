# The price of keeping a path record

[Interactive figures](index.html) · [Native checks](audit.log) · [Previous return experiment](../return-witness-3e80/Proof.md)

Can consistency require interference? Bare reversible permutations admit a classical model closed under every finite continuation. Even a quantum controller can encounter a fully classical memory. Here we compute the least reversible recording capacity needed to make that happen in a precise model of path information.

## What the record forced

### The Echo Subgroup Theorem

Let G act transitively on a finite set X with chosen start o. Use a finite alphabet of reversible words generating G. A recorder has r classical positions, initially t. Each letter acts by a fixed permutation of those positions independent of x. A word updates both systems. Only at the end of a requested batch is the recorder dephased in its position basis. No further history leaks. The controller can coherently select any finite list of words, including idle, in one batch. Amplitudes of the underlying permutations are +1. The controller may keep probes and choose additional batches. The device starts in |o,t⟩. Only the controller's outputs are tested. The cut is between batches. Count every surviving quantum system of the simulator, allow free classical memory and exclude a separate entangled link.

In particular, two words ending at the same recorder position retain relative phase. This is a physical access assumption. Reversible updates of the recorder coexist with irreversible loss of interference between *different* positions at batch boundaries.

Let J be the group of paired permutations generated on X and the recorder. Positive words suffice for inverses in a finite group. Project the stabilizer J_t to G and call its image B. Put D=B o. Write w(B) for the largest dimension of an irreducible complex constituent of the permutation action on D. Then

    exact quantum link dimension = w(B)
    minimum reachable recorder positions for dimension ≤ m
        = min { [G:B]  |  B ≤ G and w(B) ≤ m }.

**Upper proof.** For each reachable recorder position s choose a word carrying t to s, with X action a_s. In its local coordinates the accessible basis is D because all words ending there have X actions in a_s B, and all of those occur. Each branch going from s to u acts in these coordinates by a_u⁻¹ g a_s ∈ B. Dephasing makes u a classical flag. Decompose ℂ[D] into irreducible factors V with multiplicity spaces M. Every branch acts by a matrix on V times identity on M. Trace out M and sample the block initially. Off-block terms never influence any controller effect, even with adaptive coherent ancillas. This simulates every batch with at most w(B) levels.

**Lower proof.** Choose one word for each h in B fixing the recorder position t and realizing h on X. In a uniform superposition of their controls implement

    |ψ⟩ ↦ |B|^(−1/2) Σ_h |h⟩ U_h |ψ⟩.

For an irreducible unitary matrix ρ of order d, the vectors with coefficients √(d/|B|) ρ(h)_{ij} form an orthonormal Fourier family. Indeed averaging ρ(h) A σ(h)† intertwines σ and ρ, hence vanishes between inequivalent irreducibles and equals tr(A) I/d on identical ones by irreducibility and trace. Apply this to matrix units. Changing the controller basis accordingly sends |j⟩ in that block to

    d^(−1/2) Σ_i |ρ,i,j⟩controller |i⟩device,

leaving multiplicities alone. The initial basis vector has positive weight in each occurring isotypic block since its B orbit spans the whole space. Record ρ before the cut. Retain i as an isolated reference, discard j. Repeat the same operation after the cut with a fresh control. The second j register is now maximally entangled with the first i. The tester sends no quantum register across to the decoder. A simulator with m levels and arbitrary classical flags creates only mixtures of Schmidt rank at most m, by resolving all local channels into Kraus operators. Exact simulation requires m≥d on every positive branch. This argument uses no hypothesis about its internal representation.

Finally [G:B] ≤ [J:J_t] ≤ r by projection. Conversely the recorder on left cosets G/B starting at B realizes exactly B via left multiplication. This proves both formulas for arbitrary finite reversible recorders, including ones that distinguish words representing the same group element. ∎

### The Complement Rigidity Theorem

Use the [clique-tail experiment](../descent-3e80-ports/Proof.md) with k≥1 invisible bits, n=k+3 and sensor 1–2. At the return boundary write the labels as (0,0,1,2x₁,…,2xₖ), modulo the simultaneous frame convention. The crossing is (a,b) ↦ (2a−b,a) mod 4 with lower pivot. On any adjacent pair of hidden sites take A,B from site 3 to the first and second, and C between them. AA toggles the first bit, BB the second, BBBCA swaps the pair in execution order. This follows by substitution on the four assignments, with minority 3 equivalent to 1 by reflection. A single hidden site needs only the toggle. All returns transport bits by permutations and flips. Thus G = F₂ᵏ ⋊ Sₖ on the binary cube, o=0. We use whole return words as letters.

**Exactly 2^(k−1) reversible positions are necessary and sufficient to reduce the link to classical memory. For k≥3 the minimum recorder is unique up to relabelling on reachable positions. It records x modulo simultaneous complement.**

Indeed w(B)=1 precisely when the restricted image on D commutes, by simultaneous diagonalization of commuting permutation matrices. Let P=B₀ ≤ Sₖ. Every p in P fixes every y=g0 in D, since p(g0)=g(p0). If P has c coordinate orbits of sizes n₁,…,n_c, then

    |D| ≤ 2^c,       |P| ≤ ∏ nᵢ!,       |B| = |D| |P| ≤ 2 k!.

For the last step k!/∏nᵢ! counts strings of these multiplicities and is at least c! by concatenating constant runs in all orders. Also c!≥2^(c−1). Hence [G:B]≥2^(k−1). Equality for k≥3 requires c=1. For c≥3 the factorial inequality is strict and for c=2 the binomial coefficient is at least k>2. Consequently P=Sₖ and D={0,1ᵏ}. Then B is exactly Sₖ times the common flip. Equality of the two indices forces J_t to be the full preimage of B, so the recorder action is the coset action. This proves uniqueness even for word-dependent recorders.

Conversely the affine updates preserve complement pairs. Store the pair and only two basis points remain possible in each position. Their return group is abelian. A sampled symmetric or antisymmetric sign suffices. The remaining sign is a real classical resource. At k=2 there are three optimal subgroups, so uniqueness there would be false. ∎

### The Five-Bit Persistence Theorem

Restrict the recorder's permutation group to be solvable, meaning repeated passage to the subgroup generated by commutators eventually reaches identity. Allow arbitrarily many positions. For k≤4 the minimum quantum dimension is one. For k≥5 it is exactly

    max over 0 ≤ j ≤ floor(k/2) of C(k,j) / (2 if 2j=k else 1).

**Proof.** Let E be the even-weight translations and Aₖ the even permutations. For k≥5 the derived subgroup of G is R=E ⋊ Aₖ. Translation parity and permutation parity kill all commutators. Conversely commuting a toggle with a swap generates pair flips, and commutators of transpositions give three-cycles, which generate Aₖ. Moreover R is perfect. A three-cycle is the commutator of two transpositions after multiplying both by the same disjoint transposition to make them even, with orientation chosen appropriately. Commuting a pair flip with a three-cycle moving one endpoint and fixing the other gives another pair flip. These generate E.

If the recorder has derived length l, the lth derived group of J acts trivially on it and projects onto G^(l), since projections carry commutators onto commutators. Thus B contains R even when the recorder updates depend on the chosen word. The statement is for each recorder, with no common bound on the required word length. For a given length bound, nested commutator words with genuine inverse updates work uniformly.

Use just the R returns. From zero their orbit is E. Fourier labels on E are subsets modulo complementation. Two characters coincide on E exactly when their difference annihilates all pair flips, hence is constant. Aₖ is transitive on each weight layer since a permutation can be parity-corrected inside the subset or its complement. Thus the layer sizes are as displayed. Translations separate all these characters, so averaging them with character signs gives singleton projections. Sandwiching permutations between projections supplies every matrix unit within an orbit. Each orbit is irreducible. The Echo Subgroup proof gives the lower bound. A four-position recorder tracking the two parities realizes exactly R, attaining it. In fact storing only translation parity gives B=E ⋊ Sₖ with the identical dual orbits, hence two positions suffice. For k≤4 the complement recorder works since S₄ has the descending normal series S₄,A₄,V₄,1 with abelian quotients and adjoining translations preserves solvability. ∎

At k=5 a solvable recorder of any size still leaves a ten-dimensional quantum link. This is the full unrecorded maximum. For odd k≥5 the maximum is unchanged. For even k≥6 it drops to C(k,k/2−1). For k=2a≥6 this follows because C(2a,a−1)/C(2a,a)=a/(a+1)>1/2. Thus a single parity bit attains every possible saving for even k≥6, and zero bits already attain the optimum for odd k≥5. The two factors of two in the construction occur in different places. Complement pairs on the original cube classify optimal classical recorders. Complement pairs in the dual classify characters of even translations.

## What it did NOT force

Classical requests alone see the same history under an unrecorded permutation lift and the complement recorder. Even perfect classical inversion and all word identities survive in the coset recorder. At k=2 an alternative optimal recorder tracks permutation parity. Compare idle with BBBCA on the zero state. Both return zero, and their classical observations agree. With a plus control, recombination gives plus with probability 1 without tracking and 1/2 with parity tracking. The Core replay uses the exact reduced control channels. This test separates this pair only. The complement recorder itself passes that particular echo.

If every letter leaks its own permanent distinct record, dephasing occurs inside a batch, violating the endpoint assumption. Then even the persistence result can fail. The mere existence of reversible update rules cannot prohibit this. A classical simulator here means zero quantum memory through the cut, with quantum processing on either side permitted.

## Exact minimum repair

For a constant sensor on the hidden cube, the target x modulo complement is recovered exactly when the auxiliary record separates every pair outside the same complement class, by Obelisk.recovery_iff_constant_on_fibres. The bits xᵢ XOR x₁ attain the k−1 bit minimum. The subgroup argument establishes why this target itself is forced for optimal classicalizing recorders when k≥3. That necessity does not follow from counting a preselected target.

## Next foundational reduction

The exact remaining physical dependency is whether equal endpoint records exhaust all distinguishability in the environment. The same observed endpoints admit a laboratory leaking an independent history copy. Thus the native classical equations cannot imply the required erasure of that copy. The theorems quantify the cost once endpoint dephasing is the full permitted leakage mechanism.

[Lean](Echo.lean) checks the fibre equivalence, complement criterion, fixed-point implication and factorial inequality. The subgroup, quantum and solvability proofs above are mathematical arguments. [Replay](audit.py) checks small cases independently. No claim of a literature priority search is made.
