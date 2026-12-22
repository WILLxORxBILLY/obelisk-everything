# From paired words to independent sets

There is a polynomial-size **counting certificate** and a polynomial-communication **interactive proof** for each finite test in [the paired-word criterion](../README.md). The first consists of integer weights and two ordinary graphs with a comparison of independent-set counts. The second checks a single signed graph by fresh random challenges. A polynomial-time deterministic verifier of a short static witness remains open here. Counting is the expensive step in the static version.

The optimized weighted orthogonality bound can exceed the true answer by an arbitrarily large factor. A pair on 25 vertices already collides exactly. This rules out constant distortion, leaving open equivalence of vanishing alone.

## Finite construction

Let B be the marked simple anticommutation graph on m ≥ 1 letters, ordered arbitrarily. Take L the least power of two at least max(2,m), k positive, and send nonnegative integers a with total D between 1 and (2k+1)m. We construct a graph with H = L(1+m) parts. Each part is a clique. Each vertex is a partial assignment. Vertices in different parts conflict exactly when they assign different values to a shared variable.

* Slot t, for 0 ≤ t < L, has aᵢ copies of the assignment wₜ = i. Alternatively keep one vertex per letter with weight aᵢ, including zeros.
* Cell (t,j), with h = tm+j, has one row per letter i and incoming bits p,s. It sets wₜ = i, pₜⱼ = p, pₜ₊₁,ⱼ = p XOR [i=j], sₕ = s and sₕ₊₁ = s XOR (p [j>i] Bᵢⱼ). Drop rows violating p₀ⱼ = pᴸⱼ = 0 or s₀ = 0. Here pᴸⱼ denotes the final parity.
* In graph Γ₊ require the last outgoing s to be zero. In Γ₋ require one. Equivalently keep both and give each last row sign (−1) raised to its outgoing bit. All other cell weights are one.

Write N₊, N₋ for counts of independent H-sets in the two unweighted graphs. Equivalently, sum the products of vertex weights on independent H-sets of the single signed graph to obtain N₊ − N₋.

**Bijection.** An H-set takes exactly one row per part. Its slot choices give a colored word. Consistency forces every parity bit by induction on t and then every sign bit by induction on h. Conversely these bits give the unique extension whenever all multiplicities are even, with final s selecting the graph. The sign counts inversions of adjacent-in-B letters in the word. To see equality to paired crossings, delete the first occurrence and the next copy of that letter. Outside this interval every contribution involving those two copies occurs twice or zero times. Inside, each neighbor contributes once because exactly one of the two comparisons is inverted. This is exactly the recursive sign in Collapse.cross. Induction proves equality with Collapse.tally, including the zero for odd multiplicity. Summing gives Collapse.words, since prepending L letters visits each word with its product multiplicity.

Thus the exact static test is

    k^L |N₊ − N₋| ≤ D^L.

There are at most L(D+4m²) vertices per expanded graph. For sequence collapse it suffices to test k up to 2m by the earlier signed-norm bound. For arbitrary binary k use weighted slots, at most R = L(m+4m²) vertices and polynomial bit lengths. In that version R denotes the actual number retained and is independent of a. Construction and verification of the graph description take polynomial time. Two counting-oracle calls suffice in the expanded version. Weighted counts can also be obtained by guessing binary color indices below the slot weights. This removes the multiset search for the verifier given a, without giving an efficient way to find a.

For a sequence, require a pass eventually for every fixed positive k. By the bijection this is precisely the earlier test, hence equivalent to G tending to zero by Collapse.collapse_iff. The zero-storage transfer inherits the [original sandwich](../../README.md) with fixed positive failure allowance, fixed positive BSC crossover and fixed even shift weight. Variable prefactors tending to zero need separate analysis.

## Checking a signed count by interaction

Use a bit xᵥ per vertex of the signed graph and form the integer polynomial

    F(x) = ∏parts P (Σᵥ∈P weight(v) xᵥ)  ∏edges uv (1 − xᵤ xᵥ).

Its Boolean sum is the signed count. The edge factors kill every conflict and a missing part kills the first product. The total degree is at most d = H + 2|E|. Lean uses reversed challenge lists, which merely permutes cube coordinates.

Commit to a and signed integer x satisfying the threshold. For each remaining coordinate send coefficients of an integer polynomial f of degree at most d. Check f(0)+f(1) equals the current claim. Then draw a fresh uniform z in {0,…,q−1} and replace the claim by f(z). Finally check equality with F on the challenges. An honest message sums F over the remaining Boolean suffix with the next coordinate free.

One may cap absolute coefficients and the initial claim at

    2^(R+|E|) q^d ∏parts P max(1,Σᵥ∈P |weight(v)|).

This follows by multiplying coefficient one-norms, substituting challenges of magnitude at most q and summing at most 2^R terms. Horner evaluation also uses polynomial bits. Choose q a power of two above 4Rd. The verifier uses polynomial time and communication in m and log(k+1). The reference prover in [protocol.py](protocol.py) is exponential. The post-message challenges matter. A forged claim of 10 for a true count of 9 survives an all-zero transcript.

**Sharp guarantee.** With r rounds left, a false claim loses on at least (q−d)^r of the q^r challenge strings for every adaptive deterministic strategy. A valid first reply differs from the honest polynomial and agrees at at most d points. Induct on the other challenges. Private prover randomness can be fixed first. Thus perfect success is equivalent to truth for q>d. False acceptance is at most 1−(1−d/q)^R ≤ Rd/q < 1/4, reducible by independent repetition.

This is exact for the unrestricted integer-message game. With zero terminal function take b(X) = ∏ᵢ₌₁ᵈ (X−i), 1 ≤ d < q, and A=b(0)+b(1) ≠ 0. Start at A^r. With t rounds left send b times A^(t−1) times the product of b on earlier challenges. Exactly strings avoiding every root lose. Sharpness is for the general protocol, without imposing the graph threshold or the extra bit cap on the attacker.

## A collision for the best weighted orthogonality bound

For probability weights p let g(p) maximize the norm of Σ pᵢ σᵢ Uᵢ over signs. Let w(p) maximize the length of Σ pᵢ vᵢ over real unit vectors orthogonal on edges, with unrestricted dimension. Write G and W for the respective minima. Acting on a unit vector and taking real inner products gives g ≤ w because products along edges are skew-adjoint. Both objectives are convex and invariant under graph automorphisms. For g this follows from the paired-word identity for rational weights by taking high moments, then continuity. Thus transitive graphs admit uniform minimizers.

For the five-cycle C,

    G(C) = √(5+2√5)/5,       W(C) = 5^(−1/4).

For G, squaring a signed sum gives 5I plus twice the sum of five signed nonedge products. These Hermitian involutions pairwise anticommute by checking the parity of cross edges. Their sum squares to 5I and has symmetric spectrum by conjugation with the normalized difference of two signed terms. For W average the Gram matrix over rotations. Its first row is (1,0,c,c,0). The constant eigenvalue is 1+2c, the other two double eigenvalues are 1−φc and 1+c/φ for φ=(1+√5)/2, by the fifth roots of unity. Hence c=1/φ is feasible and optimal. The squared mean length is (1+2/φ)/5.

**Amplification.** In the lexicographic product A[B], distinct outer blocks are joined completely on edges of A and each block induces B. For transitive factors both minima multiply. Here are details to avoid assuming a tensor law for a relaxation.

* The product is transitive. For W use uniform weights and average each inner block. Its length is at most W(B) and the averages are orthogonal across outer edges. Divide by W(B) and pad each to unit length in a separate fresh direction, which can only increase the norm of the mean. Tensor products of optimizing vectors attain equality.
* For G choose finite involutions for each graph, for instance X on the indexed bit with Z on its earlier neighbors. Realize (i,j) as outer Uᵢ tensored with inner Vⱼ acting in a separate factor for block i. This gives exactly the right graph and the signed maximum is representation independent by the earlier word theorem. Diagonalize each signed inner average on its own factor. Each joint block is an outer average with real multipliers of magnitude at most G(B), hence has norm ≤ G(A)G(B) by convexity on a box. To attain this, use the same maximizing inner signs and eigenvector in every block and multiply each block's signs by maximizing outer signs.

On P = C[C] and K = K₅ padded with 20 isolates, W(P) = W(K) = 1/√5. For K, vectors on the clique can be orthonormal with all isolates pointing along their sum. For g the clique sum squares to its squared coefficient length times I. Isolates commute with it and with each other, so one can align their signs on a joint eigenvector. In both cases the minimum is uniform on the clique. But

    G(P) = (5+2√5)/25 < 1/√6 < G(K) = 1/√5.

Thus the target bit [6G² ≥ 1] is 0 and 1 respectively. [Local recovery](local.json) and [core finite replay](core.json) encode W⁻² as the common record 5. These engines check the two-row repair after the mathematical values have been supplied.

On the lexicographic power P raised to 5t factors, (W/G)² exceeds 2^t for every positive t. Indeed G(P)<19/50 and 2(19/50)^10 < (1/5)^5. Both quantities vanish on this sequence. These are marked graph examples. They can be realized by independent binary shifts sharing a fixed core and one distinct bit each, extending the prescribed alternating form from their span and taking a triangular cocycle. No assertion about the full weight shell follows from restricting to that submenu.

## Reproduction and proof boundary

[Poly.lean](Poly.lean) imports the existing Collapse object. It proves completeness, adaptive soundness, exact acceptance, sharpness, the polynomial section bound for graph expressions, and sequence equivalence for any graph encoding obeying the displayed count identity and degree budget. The graph compiler's bijection and size estimate are written proofs above. The Lean theorem takes that encoding identity as an input. The operator and vector product arguments are written proofs too. Lean checks the numerical amplification inequality in powerGap. [Lean output](lean.txt) lists the axioms.

[Integer checks](tests.txt) compare weighted and expanded transversals against the earlier parity DP for 450 cases, including zero weights. They also check low moments, extremal false claims and an interactive example. These finite checks serve as regression tests.

~~~sh
zsh check.sh
python3 -B verify.py
python3 -B protocol.py
shasum -a 256 -c prior.sha256
~~~

## 1. What the record forced

The two independent-set counts recover the signed paired moment exactly. For each finite test the weighted graph and the perfect-success game decide the same inequality, including equality.

## 2. What it did NOT force

The orthogonality record loses the threshold bit even at equal size. Its distortion is unbounded. A predetermined transcript can accept a false answer. Polynomial graph size alone supplies no deterministic polynomial-time algorithm for counting.

## 3. Exact minimum repair

For the two graphs P and K one extra bit is necessary and sufficient. For general graphs the count comparison suffices. No minimum general certificate length is claimed. For the integer game the worst-case rejection fraction is exactly (1−d/q)^R.

## 4. Next foundational reduction

Decide whether a sequence with W bounded away from zero can have G tending to zero. Equivalently, seek a positive lower bound on G for each fixed lower bound on W, allowing arbitrary nonlinear dependence. Separately, remove the counting oracle or interaction from the static verification problem.
