# Full fixed-weight shells

**The previous separation fails on completion, even after arbitrary re-encoding at a fixed weight.** The existence question for a different binary alternating form remains open in this report. It suffices to decide weight two. The obstruction here needs structure beyond the assumption that G tends to zero.

[Explore the comparisons](explore.html) · [Lean source](Shell.lean) · [Lean receipt](lean.txt) · [Exact checks](tests.txt)

![Mixed-pair comparison matrix and bounds](shell.png)

## Record and target

Let B be a binary alternating form on n coordinates. Write Sᵢⱼ = (−1) raised to Bᵢⱼ and C(s,t) = ∏ᵢ∈s ∏ⱼ∈t Sᵢⱼ. If only the even subspace is given, extend a basis and assign zero on the complement. Two requests anticommute when C = −1. The menu contains **all** d-element supports. Work with complex Hermitian normalization, so every alternating form is allowed. The conclusions about transferring weights concern fixed positive even d and large n.

For a distribution q on a finite menu use the largest signed norm of the weighted sum of its Hermitian involutions, or the largest mean length of real unit vectors orthogonal on anticommuting pairs. Minimize each quantity over q to get G or W respectively. Thus a subfamily always gives an upper bound on either full-menu value. This observation has opposite consequences for the two halves of the separation problem. It preserves an upper bound on G while a lower bound on W needs a new argument. Throughout, G ≤ W by applying the signed observables to a unit vector and taking real inner products. Representation independence follows from the [paired-word identity](../../../README.md).

## A sharp obstruction for the direct lift

In the [marked construction](../README.md), choose two neighboring host blocks. Each contains N = 2^r labels. The within-block comparisons are +1. The cross matrix is the Walsh matrix H with H(a,b) = (−1)^(a·b). For any d ≥ 2 take one coordinate from each block and the same d−2 neutral coordinates. Include all N² such requests. Their comparison matrix is

    K[(a,b),(c,e)] = H(a,e) H(c,b).

This matrix is symmetric, has diagonal 1, satisfies K² = N²I and has an all-one row at the zero label. These identities follow directly from HHᵀ = NI. For N ≥ 2 the mixed menu has exactly

    W_mixed² = 1/(N+1).

**Upper certificate.** Delete zero, leaving q = N²−1 rows. The remaining matrix K₀ sends the constant vector to its negative. On the orthogonal complement its Rayleigh quotient is at most N. For any coordinate column f of feasible vectors,

    fᵀK₀f ≤ N ‖f‖² − (Σ f)²/(N−1).

Sum this over the columns. On the left, a negative entry multiplies a zero scalar product. The result is the squared length L of the unnormalized vector sum. The right side is Nq − L/(N−1). Rearranging gives (N+1)L ≤ q², so uniform weights off zero suffice. Lean proves the same inequality by adjoining a free zero-coordinate value and optimizing it.

**Lower certificate.** The full Gram matrix (J + K + NI)/(N+2), with J all ones, is positive semidefinite by K² = N²I. It has unit diagonal and the prescribed zeros. Its nonzero-label principal submatrix has constant row sum (N−1). The mean vector over those labels therefore has squared norm 1/(N+1), and its scalar product with each of them is that same value. Assign the zero label the normalized mean instead. All vectors now have projection at least 1/√(N+1) on one direction, for every choice of weights.

For two blocks alone plus neutral coordinates the whole shell has precisely this W. Map each request to the XOR of its labels in each block. All comparisons factor through this map and every mixed label is attained. For the many-block marked family there may be further constraints, so only the upper bound transfers. In particular

    G_full ≤ W_full ≤ 1/√(N+1) → 0.

The marked value 1/2 does not persist. This also explains why switching the objective from uniform tests to optimized weights matters. The witness used here can ignore all requests except q of them.

## A necessary matrix condition without Walsh structure

For any disjoint coordinate groups A and D of sizes u,v leave d−2 coordinates for a fixed core. Let H be the u-by-v cross sign matrix. Within-group signs P and Q may be arbitrary. On the uv mixed tests the comparison is

    K[(i,j),(k,l)] = Pᵢₖ Qⱼₗ Hᵢₗ Hₖⱼ

up to conjugating by a diagonal matrix of signs from the core. In particular the core need not be neutral for this estimate. For a real u-by-v array f, fix j,k and sum over i,l in the quadratic form. The absolute value of this inner sum is bounded by the operator norm of H times the length of column j and the length of row k of f. The P and Q factors just change signs. Summing over j,k and applying Cauchy gives

    ‖K‖ ≤ √(uv) ‖H‖,     W_d² ≤ ‖H‖/√(uv).

The second inequality uses uniform mixed weights and the same replacement of all-ones coefficients by K on a feasible Gram matrix as in the sharp certificate. If P and Q are all ones then K is H tensored with its transpose up to a column permutation, giving the stronger W_d ≤ ‖H‖/√(uv). In particular, every candidate with W_d ≥ c must have ‖H‖ ≥ c²√(uv) on every such rectangle. This is a necessary condition. Highly biased matrices can satisfy it without a large commuting class.

## General reduction to pairs

Write X for either G or W. Let X_t denote its full weight-t value for one form. For n ≥ d ≥ 2, d even, set h = binom(d,2) and β = (n−d+2)(n−d+1)/(n(n−1)). Then

    X₂^h ≤ X_d ≤ (2/β) X₂.

Here is a direct argument that also applies to lists with repetitions.

**Tensor lower bound.** A finite menu of value X admits a common unit direction with overlap at least X with each suitably chosen test vector. For W, take the compact convex set of positive semidefinite Gram matrices with prescribed diagonal and zeros. Minimax for the function qᵀKq, convex in q and affine in K, gives one Gram matrix with every mean of length at least W. Normalize the closest point of its convex hull to zero. The nearest point inequality gives the claimed overlaps. For G fix finite Pauli representatives. The signed maximum equals the maximum over states of Σ qᵢ |Tr(ρUᵢ)| by taking the extremal eigenvalue and choosing signs. Finite-dimensional minimax on the convex hull of these absolute expectation profiles gives an ensemble of states with each expected absolute expectation at least G. This is the operator version of the common direction. Compactness permits finite mixtures.

Represent a request by a list of even length t. In each of the binom(t,2) position pairs take the corresponding weight-two test, using the common direction or identity for a repeated coordinate. Tensor these factors in a fixed order. For lists x,y, write Mᵢⱼ = S[xᵢ,yⱼ]. Their factor signs multiply to

    ∏_{i<j} Mᵢᵢ Mᵢⱼ Mⱼᵢ Mⱼⱼ = ∏_{i,j} Mᵢⱼ.

Every diagonal factor occurs t−1 times, which is odd. Off-diagonal factors occur once. Repetitions cancel by parity. If the resulting comparison is negative at least one factor gives orthogonal vectors, so the vector tensors work with the tensor direction. For operators this is exactly the desired commutation graph. Use independent draws from the state ensemble in each tensor factor and multiply the overlaps. The [earlier representation theorem](../../../README.md) transfers the signed norm back to the original system. Thus any family of even lists of length t, including XORs, has value at least X₂ raised to binom(t,2).

**Padding upper bound.** For any distribution on pairs, a uniformly chosen core of d−2 coordinates misses a pair with probability β. Fix a core retaining at least β of the mass. Split retained pairs by their comparison sign with the core. The heavier class has mass at least β/2. Adding the core to each pair in this class preserves all comparison signs because the two switch signs cancel. On this class, after normalization, the maximum is at least X_d. Ignoring the other terms costs at most the lost mass factor. For vectors, extend by private orthogonal directions. For operators use independent random signs on discarded terms and convexity of the norm. Minimizing over the initial distribution gives the second inequality.

Consequently along n → ∞, vanishing of either quantity, and separately being bounded away from zero, are invariant across fixed positive even weights. A full-shell counterexample exists at one such weight exactly when it exists at weight two. The proof does not treat d growing with n.

## Arbitrary re-encoding of the marked example

Even if the two Walsh blocks are realized by completely different weight-d requests Aₐ and Bᵦ, concatenate the two length-d lists. The induced form on these length-2d lists is exactly K by bilinearity. Apply the general tensor bound, then padding. For d even this gives

    W₂^binom(2d,2) ≤ 1/√(N+1),
    W_d ≤ (2/β) (N+1)^(−1/(2 binom(2d,2))).

This rules out every fixed-weight realization containing growing marked Walsh blocks. No neutral coordinate or disjointness assumption is needed in this argument.

A second obstruction uses fewer comparisons. For Walsh labels let aᵢ be the i-th unit bit and bᵢ have ones precisely before i. The r concatenations (Aₐᵢ,Bᵦᵢ) are pairwise anticommuting since exactly one cross dot product is one. More generally, an unbounded clique of XORs of any bounded number of shell requests forces W to vanish. The Lean transfer theorem detects an offending position pair and tensors over the ordered position pairs, giving the weaker but sufficient inequality r W₂^(2t²) ≤ 1 for such a width-t clique. It needs only the common-direction certificate, unit vectors and the four-entry sign condition.

This necessary condition alone does not settle the question. The [incidence family](../../../README.md) has bounded clique at every fixed width yet already has W tending to zero by its real Gram estimate.

## The real-sign variant has a complete obstruction

Suppose the cocycle has signs and the actual shifts must be Hermitian using only real rephasing. Write q(x) for the binary square exponent and b for its polar form. Real rephasing preserves q. Thus q vanishes on every requested weight-d vector. Assume n ≥ d+2 and even d ≥ 2.

For distinct i,j,k,l choose d−2 further positions C. Sum q over C plus one endpoint of {i,j} and one endpoint of {k,l}. The quadratic rectangle identity gives b(i+j,k+l) = 0, writing i for the corresponding basis vector. This uses only even vectors. Consequently disjoint pair shifts commute.

Fix a coordinate o and use the basis uᵢ = o+i of the even subspace. For distinct i,j,k away from o, disjointness gives b(uᵢ,uⱼ)+b(uᵢ,uₖ) = 0. Each row is constant off its diagonal and symmetry makes the constant t global. If t = 0 then all requests commute and G = W = 1 by joint diagonalization and sign alignment. If t = 1 the form is the binary dot product on the even subspace, since the two forms agree on the basis. Fixing d−1 coordinates and varying the final one therefore gives a clique of size n−d+1. Thus W ≤ 1/√(n−d+1). In neither case can G vanish while W stays bounded away from zero. This does not constrain arbitrary complex Hermitian normalization, which was allowed in the original reduction.

## Reproduction and proof scope

[Shell.lean](Shell.lean) uses the cached Separate and Collapse objects. Shell.full proves the comparison after insertion of the neutral core on the full subtype of d-subsets. Shell.sharp and Shell.sharpFull certify the optimized upper estimate off the origin. Shell.transfer proves the tensor clique bound in the common-direction model. Shell.pairToLists builds the actual handle for arbitrary even lists from full pair handles, using the weaker ordered exponent t². The Gram lower certificate, minimax bridges, unordered-position exponent, operator transfer, padding argument and real-sign classification above are written proofs. There is no formal or informal assertion here of a universal obstruction for complex phases.

[verify.py](verify.py) checks exact integer identities and the two Obelisk receipts. [real.py](real.py) enumerates all 32,768 square forms on the six-site even subspace for each of d = 2,4. Only the trivial form survives for pairs. At weight four one more survives with all off-diagonal polar entries equal to one in the anchored basis. The visualization uses the mixed sector formula. [test.js](test.js) exercises the controls against a mock document.

~~~sh
zsh check.sh
python3 -B verify.py
python3 -B real.py
python3 -B draw.py
sips -s format png shell.svg --out shell.png
node test.js
(cd .. && shasum -a 256 -c shell/previous.sha256)
~~~

## 1. What the record forced

Completion of the prior graph brings in a Walsh comparison on mixed requests and forces both optima to vanish. Re-encoding at bounded weight cannot evade this. More generally, all fixed positive even weights have the same vanishing question.

## 2. What it did NOT force

The marked graph does not fix the full-shell value. Use two order-eight blocks, sixteen unused coordinates and two further neutral coordinates. Mark just the sixteen requests formed by one block coordinate and a fixed neutral coordinate. When all unused coordinates are neutral the complete pair shell has W = 1/3 by the exact calculation. Change only the unused coordinates to a mutually anticommuting set. The same marked requests have identical comparisons. Pairing each unused coordinate with the fixed neutral coordinate now gives a sixteen-clique and W ≤ 1/4.

## 3. Exact minimum repair

For this pair of completions take the bit [W ≥ 1/3]. The record 8 names their identical order-eight marked pattern. Zero additional bits fail and a single distinguishing probe suffices. The [local](local.json) and [core replay](core.json) engines verify this finite table after the mathematical values have been supplied. This is a two-case minimum only.

## 4. Next foundational reduction

The unresolved case is an arbitrary complex-normalized full pair shell. A separating sequence must avoid growing Walsh blocks even among bounded-length XORs. In fact, the tensor bound forces W to stay positive on every fixed even list length. It remains to construct such a sequence with G₂ tending to zero or deduce a positive lower bound on G₂ from those vector constraints.
