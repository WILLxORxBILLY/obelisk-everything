# Can an unordered collection of GHZ registers determine an order?

[Two-register calculation](History.md) · [Integer and rational checks](network.py) · [Standalone Lean lemmas](Circle.lean)

**Answer.** Overlap allows arbitrary signs. One extra, permutation-invariant optimization selects a circular order at small positive GHZ loss. The magnitudes alone recover the cycle and its graph distances. One triangle sign selects its direction under common measurement conventions. There is no distinguished first site.

Here overlap means the pair tests on ij and jk share the same physical three-qubit register j in one global state. Separate copies are available for different measurements. Two sites do not share individual qubits. This is a complete network of comparisons. No embedding, clock, adjacency along a chain, or earlier/later labeling is supplied.

The calculation builds on the four contexts left out of the perfect-parity argument in [Maudlin, pp. 23–27](https://arxiv.org/pdf/2503.20067). Its optimization is a model choice. The results are written proofs, with the separate checks described below.

## The question and the added choice

Use n ≥ 4 identical sites. On each take the [fixed Pauli readings](History.md)

    M = (ZZZ − ZXX − XZX − XXZ)/4
    D = (ZZX + ZXZ + XZZ − XXX)/4
    B = IZI.

For any global density matrix write

    Ω_ij = D_i B_j − B_i D_j,     w_ij = ⟨Ω_ij⟩,
    L = Σ_i (I − M_i),            loss = ⟨L⟩/(2n),
    S = Σ_{unordered pairs ij} |w_ij|.

The loss is the mean probability of failing one of the four even GHZ tests, chosen uniformly at a uniformly chosen site. Our **added choice** is to maximize S at a fixed loss. This asks for the most pair signal available at a given cost. No signs are rewarded over their reverses. The operator used to solve this variational problem is a support functional. There is no assumed time evolution.

### Why overlap alone cannot select an order

Write g,h,e as in [History](History.md), f = Bh. On the orthonormal list g,h,e,f the cost I−M is diagonal (0,2,1,1), D exchanges g and h and kills e,f, and B exchanges g with e and h with f. This subspace is invariant. Let G be the all-g vector, and |ij⟩ have h at i and e at j with g elsewhere. For **any** skew sign matrix A with zero diagonal, let N=n(n−1) and choose

    ψ = (G + t Σ_{i≠j} A_ij |ij⟩) / √(1+N t²),     t > 0.

Every marginal has diagonal weights proportional to (1+(n−1)(n−2)t², (n−1)t², (n−1)t², 0). Yet w_ij = 4t A_ij/(1+N t²): Ω connects G to the two signed excitations and has zero matrix elements between any two of them. Even a diamond (one source over a directed triangle) is possible arbitrarily close to perfect score. At exactly zero loss only G survives.

The two-site optimum cannot simply be imposed on every edge either. At an interior optimum from History the pair state is pure, hence factors from the remaining sites. Both sites have zero D and B means, so every other incident signal vanishes.

## What a sign can mean without an initial point

A simultaneous change of sign of D and B at i preserves M and flips all incident arrows. It is implemented on g,h,e,f by diag(1,−1,−1,1). On the orthogonal complement D=M=0 and B has balanced ± eigenspaces (its trace on both the full space and the four-dimensional block is zero). Exchange those eigenspaces. Thus independent local changes A_ij ↦ s_i A_ij s_j preserve all optimization values. We seek what is common under these changes, called switching.

Define χ(i,j,k) = A_ij A_jk A_ik for distinct indices. It is alternating, unchanged by cyclic permutation and invariant under switching. Choose a temporary root r and switch all its arrows outwards. The sign left on ij is exactly χ(r,i,j). Thus the triangle readings classify switching classes.

A quartet has a diamond when

    |A_ij A_kl − A_ik A_jl + A_il A_jk| = 3.

The other possible value is 1. After switching the first vertex outwards, value 3 means a directed triangle on the other three vertices. Consequently no diamond is equivalent to a strict total order after cutting at any r: a failure of transitivity is exactly a directed triangle. Conversely the all-forward signs of a list give value 1 on every quartet. Moving the first site of that list to the end just switches its incident arrows. The invariant data are therefore precisely an oriented list modulo cyclic rotation. There are (n−1)! such lists on labeled sites. In particular the raw arrows need not be transitive.

This part is standard tournament theory. See [the diamond and switching characterization, Proposition 1.3](https://www.sciencedirect.com/science/article/pii/S0012365X25003747) and [Belkouche et al. on counting diamonds](https://arxiv.org/abs/1906.04672). The question here is why the particular quantum comparison favors those classes.

## Selection theorem

Put 0 < u ≤ u₀ = (4N)⁻³. For every state maximizing u S − ⟨L⟩:

1. All signals are nonzero. Their signs are diamond-free. Every oriented circular order occurs, and all maximizing states have identical single-site density matrices.
2. The magnitude |w_ij| is strictly increasing with the shorter number d of steps between i and j around that circle. The weakest edges form the undirected cycle. One signed triangle fixes the choice of traversal.
3. The same conclusions hold at every fixed loss strictly above zero through the loss at u₀. The small interval is a sufficient analytic guarantee. A separate exact certificate below covers a much larger point for n=4.

### Reduction to a finite collection of eigenvalues

For auxiliary choices of signs A put

    V_A = Σ_{i≠j} A_ij D_i B_j = Σ_{i<j} A_ij Ω_ij,
    z_A(u) = largest eigenvalue of −L + u V_A.

Any arbitrary enumeration can be used in the second sum. Maximizing over signs gives the absolute values exactly, so the desired maximum is max_A z_A. A maximizing density matrix must lie in the top eigenspace for its own choice of signs. Permutation and switching conjugate the matrices. All diamond-free matrices therefore have one common top value z_*.

At zero the top eigenvalue is simple with gap 1 and eigenvector G. The norm of V_A is at most N. On the complex disk |u| ≤ R = 1/(4N), the resolvent on the circle of radius 1/2 about zero has norm at most 4 by the geometric series from the unperturbed resolvent. Its contour projection has rank one by continuity and norm at most 2. Thus the continued eigenvalue is analytic, bounded by 1/2 in modulus, and remains the simple top one for real u. It is even: simultaneously changing D to −D at every site while preserving B,M uses diag(1,−1,1,−1) and identity off the block.

### The first term that sees four sites

Let T be the inverse of L off G, extended by zero on G. Put v = V_A G = Σ A_ij |ij⟩. Then Tv = v/3 and ‖v‖² = N. Expanding an eigenvector with G coefficient one gives corrections T v, T V_A T v and T(V_A T V_A T v − (N/3) T v) through degree three. Projecting the equation onto G gives

    z_A(u) = (N/3)u² + c_A u⁴ + O(u⁶),
    c_A = ⟨V_A v, T V_A v⟩/9 − N²/27.

Write C_ij = Σ_k A_ik A_jk. The complete nonvacuum list in V_A v is as follows. Repeated letters denote distinct sites. In the last row the two h sites and the two e sites are each unordered.

| Final excitations | Amplitude | Cost in L |
|---|---:|---:|
| e_i e_j | 2 C_ij | 2 |
| h_i h_j | 2 C_ij | 4 |
| f_i e_j h_k | A_ij A_ki | 4 |
| h_i h_j e_k e_l | 2(A_ik A_jl + A_il A_jk) | 6 |

Indeed the second comparison can reuse the D site, reuse the B site, put B on the previous h, or use two new sites. D on e gives zero. Reusing both original actions returns to G and T removes it. These cases exhaust all terms.

For a single quartet, restrict the row overlaps to the quartet. Their six squared values sum to 16 on a good quartet and 0 on a diamond. The sum of the six squared two-by-two expressions in parentheses in the last row is likewise 16 or 0. [Circle.lean](Circle.lean) checks both identities for all sign assignments. In the full row sum the diagonal squares of the individual summands are constant. Every cross term belongs to exactly one quartet. Thus comparing to a diamond-free assignment reduces the first two rows by 3·16 per diamond, and the last by (4/6)·16. The third row is sign independent. In total

    c_* − c_A = (176/27) × number of diamonds in A.

For ρ = u/R the two eigenvalue tails together have modulus at most ρ⁶/(1−ρ²) by the contour bound and evenness. At u ≤ R³ this is at most u⁴/(1−R⁴), strictly below (176/27)u⁴. Thus the full eigenvalue selects exactly the diamond-free classes, even allowing every state outside the working four-dimensional local subspace.

### Distance from the same calculation

In a diamond-free class switch and permute to all forward arrows. Allow a real independent weight x_ij on each unordered comparison, initially one. Simplicity gives ∂z/∂x_ij = u A_ij w_ij by differentiating the eigenvalue equation. In particular the quadratic term Σ 2 x_ij²/3 gives 4u/3 in the signed signal.

In the weighted quartic coefficient all terms with repeated edges involve only squared weights and have the same derivative at every edge by permutation symmetry. Each remaining monomial is the product around a four-cycle. There are three per quartet. In the row-overlap squares each cycle appears with multiplicity four (the two opposite choices of row pair, twice each); in the last row it likewise occurs four times. So the coefficient of each signed product is (3·4 + (4/6)·4)/9 = 44/27. The signs, using rows i,j and columns k,l, are A_ik A_jk A_il A_jl and the other two splits.

On a quartet in increasing order the split omitting the two diagonals has negative sign and the other two have positive sign. An edge is in two of the three products. Its derivative contributes 88/27 when it is a diagonal and zero when it is a side. A chord is a diagonal in exactly (d−1)(n−d−1) quartets, by choosing one other site on each arc. Hence for a constant b_n common to all edges

    A_ij w_ij = 4u/3 + [b_n + (88/27)(d−1)(n−d−1)] u³ + O(u⁵).

For rigor, the analytic function tr(P(u) A_ij Ω_ij) with P the rank-one contour projection is odd and bounded by 4 on the disk (rank one, norm at most 2, ‖Ω‖ ≤ 2). Its tail after degree one is bounded by 4ρ³/(1−ρ²), less than 4u/3 for u ≤ R³. Thus every signed signal is positive. The difference of two tails after degree three is bounded by 8ρ⁵/(1−ρ²) ≤ 8R u³/(1−R⁴), less than (88/27)u³. The integer diagonal count strictly increases up to floor(n/2). Equal distances have equal magnitudes by cyclic permutation and switching. This proves the ordering of the readings without discarding the remainder.

### Marginals and the fixed-loss version

The global product of the simultaneous local sign switches commutes with each signed operator. Uniqueness forces its pure top state to be invariant as a density matrix, so every reduced site is invariant under its own switch. Rotations of the all-forward list are switches. Hence all sites have the same marginal, unchanged also across all maximizing assignments by permutations and switches. A distinguished starting site cannot be recovered from these invariant records. Reversing the common convention for D reverses the triangle signs, so an absolute handedness is not selected by the score.

The loss along this branch is (u z_*′−z_*)/(2n). Its derivative is u z_*″/(2n) and is strictly positive. Indeed differentiating the simple eigenvalue twice gives twice the sum of squared couplings of V_A to the other eigenvectors divided by their positive gaps. If zero, the top vector would be a common eigenvector of L and V_A. It has nonzero G component since a vector orthogonal to G scores at most −1+uN < 0. This would force it to equal G, contradicting V_A G ≠ 0. Continuity fills the stated loss interval. At each such loss a larger S would improve the support value and a tie must also maximize it.

## Four sites at u = 1/10

The independent integer calculation in [network.py](network.py) checks both switching and permutation types, with all physical sectors covered by the gap estimate. Values below have absolute error below 10⁻⁷.

| Quantity | Circular type | Diamond type |
|---|---:|---:|
| Maximum signed support value | 0.04017722 | 0.03954422 |
| Mean GHZ loss at that maximum | 0.00506448 | 0.00483172 |
| Side magnitude | 0.13343401 | 0.13033000 |
| Diagonal magnitude | 0.13659713 | 0.13033000 |

The comparison here is at common u. The circular optimizer also wins at its own fixed loss by the supporting-line argument. The diamond has no invariant sides or diagonals; its six magnitudes agree.

Since ‖Ω‖ = √2 by the [two-register blocks](History.md), every eigenvalue except the top is ≤ −1 + 6√2/10 < −0.15 by restriction to G perpendicular. The script iterates an integer shift of the matrix from G. For the normalized candidate the exact Rayleigh quotient exceeds 0.03 and the norm of its residual is below 10⁻¹². Expanding in an eigenbasis locates the top eigenvalue within that residual, and bounds the sine of the vector angle by 10⁻¹²/0.18. This gives error below 10⁻¹⁰ for each measured expectation before decimal rounding.

## Verification and scope

Run `lean Circle.lean` and `python3 network.py` here. The former checks switching, the diamond rule, the two local sums and the transitivity criterion without axioms. The latter enumerates all 8, 64 and 1,024 sign choices after fixing a source at n=4,5,6, independently applying D,B to compute fourth coefficients. It computes cubic responses by eigenvector recursion, certifies the four-site example and runs Obelisk Core's finite decoder. Of 64 raw four-site patterns, 48 give six oriented circles. From identical local records three triangle signs are necessary and sufficient among the four offered. With the pair magnitude classes, any one triangle suffices. Native receipt `06c8a9abe6031eed62ce0f9ece6ff394ce0a0f43444b4451985a2e53e7d4bedf`.

The spectral argument is a written proof outside the live Lean registry. The result concerns optimal jointly prepared correlations. The arrows neither implement signalling nor establish a preferred foliation. Cutting at an event yields a linear list. A law that selects that event is additional structure.
