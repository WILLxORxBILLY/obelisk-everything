# An exact collision at W = 1/2

**Yes.** On simple marked anticommutation graphs one can have G tending to zero while W equals 1/2 at every step. Consequently no dimension-independent lower bound G ≥ f(W) with f(1/2) positive can hold. The earlier product examples lost both quantities. Here one stays fixed.

[Interactive graph and Walsh explorer](explore.html) · [Lean source](Separate.lean) · [Lean receipt](lean.txt) · [Finite checks](tests.txt)

![Finite bounds and a Walsh block](separation.png)

## Model and statement

Use the [previous definitions](../README.md). On a nonempty simple graph F take Hermitian involutions Uᵢ, anticommuting on edges and commuting elsewhere. For probability weights q, let g(q) maximize ‖Σ qᵢ σᵢ Uᵢ‖ over independent signs. Let w(q) maximize ‖Σ qᵢ vᵢ‖ over real unit vectors orthogonal on edges. G and W minimize the respective quantities over q. Acting on a unit vector and taking the real part of the inner product gives G ≤ W. The [paired-word result](../../README.md) makes G independent of the representation. The estimates below work for every realization.

For every odd prime p put

    m = 2^(3p) = 8^p                     host vertices
    N = m^(2m)                            vertices per block
    b = Σ_{0 ≤ j < p} binom(3p,j)         monomials per parity

There is a simple graph Fₚ with mN vertices satisfying

    W(Fₚ) = 1/2
    G(Fₚ) ≤ min(1, 6b/m) ≤ 6 (27/32)^p.

The size is enormous. Only the host parameter and local block are needed to describe it. The proof makes no efficiency claim about constructing the full matrix.

## Two layers of the graph

1. Use the binary cube of dimension 3p. Join x and y when their Hamming distance is 2p.
2. Replace x by independent vertices (x,a) indexed by binary labels of length log₂ N. Across a host edge join (x,a) to (y,c) precisely when a·c is odd. There are no other edges. Write Hₐ꜀ = (−1)^(a·c). Then HHᵀ = NI by character cancellation, or by doubling the order-one matrix with blocks H,H,H,−H.

Every such simple graph has a concrete realization. Order the vertices. For vertex i use X on qubit i and Z on earlier neighboring qubits. A pair has a single X/Z clash exactly on an edge. This also realizes a binary cocycle via the triangular sign rule. To realize a marked submenu of distinct weight-d shifts for any fixed d ≥ 1, use a shared core of d−1 coordinates and one new coordinate for each vertex. These shifts are independent. Prescribe the alternating form on them and extend to a basis. Arbitrary unmarked shifts are outside the comparison. In particular this does not establish a separation for a whole fixed-weight shell.

## Exact vector value

Copy the same vector throughout block x. Take its first coordinate √p and the remaining 3p coordinates (−1)^(xᵢ), then divide by 2√p. The resulting vectors have unit norm and inner product 1 − dist(x,y)/(2p). In particular they are orthogonal on every lifted edge. The common first coordinate is 1/2. Every probability average has length at least 1/2.

Split the bits into three p-bit chunks. Repeat each bit of 000, 011, 101, 110 throughout its chunk. Every pair differs in two chunks. Using the same label of weight one gives four pairwise adjacent lifted vertices. Uniform weights there give length exactly 1/2 in every admissible vector system. This also proves the clique number is exactly four.

## Why the independent sets shrink

Write a = 2b. Every independent host set T has at most a vertices. Split T by parity of Hamming weight. Within a part, off-diagonal distances are positive even integers at most 3p. The only possible positive even multiple of p is 2p, which independence excludes. Over the field of p elements, the functions on one part

    y ↦ 1 − dist(x,y)^(p−1)

are therefore the coordinate indicators by Fermat's identity. For fixed x the distance is affine in the bits of y. On Boolean inputs any positive power of a bit reduces to the bit. The indicators lie in the span of the b squarefree monomials of degree below p. Comparing dimensions gives the bound. Lean proves the spanning claim by induction, multiplying each monomial by a distance bit and either inserting an index or subtracting the inserted monomial.

The binomial theorem gives b 2^(−p) ≤ (1+1/2)^(3p), hence b 4^p ≤ 27^p. This supplies exponential decay of a/m without a limiting entropy approximation.

## Uniform operator estimate

Fix arbitrary signs and absorb them into the involutions Uₓₐ. Set Xₓ = Σₐ Uₓₐ/N. Each Xₓ is a self-adjoint contraction. Nonneighbor blocks commute. For a host edge put Uₐ = Uₓₐ, V꜀ = Uᵧ꜀ and D꜀ = Σₐ Hₐ꜀ Uₐ. Then

    (Σ Uₐ)(Σ V꜀) = Σ V꜀ D꜀
    Σ (V꜀ D꜀)* (V꜀ D꜀) = Σ D꜀* D꜀ = N² I.

The last equality uses orthogonal rows. The operator Cauchy inequality (Σ fᵢ)* (Σ fᵢ) ≤ N Σ fᵢ* fᵢ follows by summing (fᵢ−fⱼ)* (fᵢ−fⱼ) ≥ 0. Thus

    ‖Xₓ Xᵧ‖ ≤ 1/√N = m^(−m).

The unnormalized N^(3/2) norm bound is attained by all-positive X translations against Z characters on an N-dimensional binary register. Their sums are N times the projections onto the uniform vector and the origin, whose overlap is 1/√N. This local equality does not imply equality for the entire graph.

Let S = Σ Xₓ. In any word containing a host edge, choose the earliest position with a later neighbor. Commute its letter to its first later neighbor through all intervening nonneighbors. The product has norm at most m^(−m). Words with independent support lie in one of at most 2^m sets with at most a choices per position. Since m is dyadic, self-adjointness and the C-star identity give

    ‖S‖^m = ‖S^m‖ ≤ m^m m^(−m) + 2^m a^m
                     = 1 + (2a)^m ≤ (1+2a)^m ≤ (3a)^m.

Uniform weights on the lift give S/m for every signing. This proves the claim. The prior sequence criterion now implies paired-word collapse. Under the [earlier fixed-parameter sandwich](../../../README.md) the associated zero-storage visibility collapses on these marked menus too.

## The sharp upper endpoint for the vector bound

![Sharp limiting endpoint](endpoint.png)

The same construction also gives a stronger written result. **W can approach 1/√2 from below while G tends to zero.** Set n = 2p + t with t = ⌊p^(2/3)⌋, m = 2^n and keep distance 2p and N = m^(2m). The independent-set proof only needs n ≤ 3p. With b now summed on n coordinates, b/m is the probability that a fair binomial variable of mean n/2 and variance n/4 is below p. It is at most n/t² by Chebyshev. Thus G ≤ 6n/t² tends to zero. Replace √p by √(4p−n) in the common coordinate. The denominator stays 2√p. Hence W² ≥ (4p−n)/(4p) tends to 1/2. Every edge gives W² ≤ 1/2 by balancing its endpoints.

The endpoint itself cannot be maintained during collapse. For any odd cycle of length l take uniform cycle weights. For any admissible unit vectors vᵢ let u be their mean. The average squared distance of (vᵢ + vᵢ₊₁)/2 from u equals 1/2 − ‖u‖². Equality at ‖u‖² = 1/2 would make all pair averages equal, forcing vᵢ = vᵢ₊₂ and hence all vectors equal, impossible. The maximum exists by compactness of the l-by-l positive semidefinite Gram matrices with unit diagonal and the edge zeros. Therefore W = 1/√2 requires a bipartite graph with an edge. For every weighting one side has mass at least 1/2 and commutes internally. Align signs there on a joint eigenvector. Averaging the remaining signs cannot reduce the maximum below that mass. Thus G ≥ 1/2. Edgeless graphs have G = W = 1. This proves the sharp supremum of possible limiting W during collapse. The endpoint extension is separate from the fixed-W Lean theorem.

## Proof boundary and reproduction

[Separate.lean](Separate.lean) imports the existing Collapse object. Its final theorem `Lift.separation` constructs, for every positive integer k, a finite nonempty simple graph with both `Floor` and `Ceiling k`. The former supplies the scaled Euclidean coordinates, Gram constraints and weighted lower bound W ≥ 1/2. The latter supplies the earlier `Collapse.Spectral` threshold for every system in a nontrivial ordered C-star algebra with star order. Choosing k tending to infinity is the sequence statement. No independent-set estimate, Walsh existence, or convergence hypothesis is supplied to the final theorem.

The finite Pauli realization of any simple graph, equality W = 1/2 via the particular four-clique, the padded control and the physical submenu interpretation are written arguments. The Lean counterexample only needs the lower bound on W. The general Walsh structure in Lean does not require a negative diagonal entry. The explicit binary dot-product matrix above does have one.

[verify.py](verify.py) checks all scalar and Pauli signing pairs through order eight, all host difference patterns at p = 3, exact integer thresholds at selected primes and the four-clique construction. The finite engine outputs check recovery from supplied records. Neither engine calculates the graph norms. The explorer uses rounded decimals for display. The tests check the inequalities with integers.

Run from this directory. The drawing conversion uses macOS sips. The Node check exercises the interactive controls with a mock document.

~~~sh
zsh check.sh
python3 -B verify.py
python3 -B draw.py
sips -s format png separation.svg --out separation.png
sips -s format png endpoint.svg --out endpoint.png
node test.js
(cd .. && shasum -a 256 -c separation/old.sha256 && shasum -a 256 -c prior.sha256)
~~~

## 1. What the record forced

The full marked signs constrain products of signed block averages. An orthogonal matrix of cross signs forces an inverse square root bound on each edge product. The small independent-set fraction then controls the full signed sum. Both facts survive arbitrary rephasing by signs.

## 2. What it did NOT force

Compare Fₚ with a four-clique padded by isolated vertices to exactly mN vertices. On the control both G and W equal 1/2. For the lower bound, put total mass t on the clique. Its operator sum has absolute eigenvalue equal to the Euclidean length of its four coefficients, at least t/2. The isolates commute with everything. In a finite realization align all their signs on a joint eigenvector with the clique sum, giving at least t/2 + 1−t. Uniform clique weights attain 1/2 and G ≤ W gives the vector lower bound. The same weights give W ≤ 1/2.

Thus size, clique number and even exact W agree while collapse differs. At p = 11 the lift already has G ≤ 0.105247 and the control has G = 0.5. This refutes a positive nonlinear comparison at W = 1/2. It does not rule out bounds on more specialized graph classes.

## 3. Exact minimum repair

On these two cases encode W⁻² as the common record 4 and use the target bit [G ≥ 1/2]. Zero extra bits fail, one distinguishing bit suffices. [Local recovery](local.json) and [core finite replay](core.json) independently verify this supplied table. This minimum concerns the two-case record. No global one-bit algorithm for detecting collapse is claimed.

## 4. Next foundational reduction

Determine whether an entire fixed-weight shell can replace the marked submenu. A separate quantitative problem is to reduce the block size required for a specified spectral threshold.
