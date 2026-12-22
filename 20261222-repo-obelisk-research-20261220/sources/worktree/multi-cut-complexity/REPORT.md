# Which Boolean cuts can be added?

**Result.** In the unrestricted single-output XOR–AND model, a conjunction on fresh variables costs exactly its own number of ANDs even when XORed with an arbitrary function. Writing C for the minimum AND count,

    C(g(y) ⊕ x₁⋯xₜ) = C(g) + t − 1,       t ≥ 1.

The proof below constructs a smaller circuit by substitution. It gives a self-contained explicit P family with C ≥ n + Ω(√log n), and a family with C ≥ 5n/4 − O(log n) using the stronger known directional-disperser bound as an input. Both families have a large flat on which a derivative is constant. The bounds above n concern growing families. **No ω(n) lower bound is proved.** I make no priority claim.

The [source analysis](SOURCES.md) covers the two arithmetic proof branches, ETH, and the local theorem contracts. [Reproduction instructions](README.md) describe the exact solver and proof files. These are mathematical arguments with finite Python checks. No Lean proofs were built or kernel-checked here.

## 1. An eliminable block

In a topological listing of s ANDs, each operand is affine in the original inputs and the previous AND results. The output is affine in all these bits. Masks can be arbitrarily dense. A product gate is evaluated once, with any number of consumers.

**Lemma.** Suppose for disjoint inputs x of length t and y of length q,

    F(x,y) = g(y) ⊕ [x = 1ᵗ] h(y),       h ≠ 0.

Then C(F) ≥ t−1+C(g). For h identically one, equality holds. An invertible affine change of all inputs and an affine output offset are free, so the same statement applies in those coordinates after removing the offset.

**Proof.** Pick y₀ with h(y₀)=1. Maintain a circuit on y and a subset of the original x coordinates still free. Initially all t are free. Maintain the invariant that on the slice y=y₀ the output equals g(y₀) XOR the indicator that *all remaining free coordinates are one*. Each substitution preserves a nested subset of the original inputs containing the anchor (1ᵗ,y₀).

While at least two x coordinates are free, find the first remaining AND whose operand contains a free x directly in its affine mask. This gate exists. Otherwise all AND outputs depend only on y by induction, making the anchored output affine in the remaining x, impossible for a conjunction of two or more variables.

Write that operand as xᵢ ⊕ L. Here L omits xᵢ and may use y, other free inputs and earlier gate results. **Every earlier gate is independent of all free x**, by the choice of the first gate. Let b be the operand value at the anchor in the current circuit. Substitute

    xᵢ ← b ⊕ L

in every consumer, including the output. The earlier gates are unchanged. The selected AND becomes b times its other substituted operand, hence affine in available wires, and can be deleted everywhere. No AND is added. The chosen free inputs still parameterize a graph over every y. At y₀, when all remaining coordinates are one, the eliminated bit is one by construction. If any remaining coordinate is zero, the old conjunction vanishes regardless of xᵢ. This proves the invariant.

After t−1 deletions, fix the last *original* free x coordinate to zero. This kills the exceptional term for **every** y, regardless of how earlier substitutions depended on y. The remaining circuit computes g with at most s−t+1 ANDs. A separate conjunction and free XOR attain equality for h=1. This includes t=1. □

A restriction here can depend on a previously computed nonlinear y wire. It need only be affine in the currently available wires. Treating it as an affine flat in the original inputs for every y would be incorrect. On the anchor slice the earlier wires are constants. See [the constructive transformation](eliminate.py) and [a substitution using a previous nonlinear result](certs/sum6.json).

**Potential.** For a DAG D let f be its truth function. Maximize the following certificate score over finite nested decompositions of f. At each node one may remove affine offsets and change affine coordinates invertibly. Either stop with a verified lower bound B on the residual function, or display a block satisfying the lemma, charge t−1 and recurse on g. Take the maximum of the sums along such paths. Leaf certificates used here are degree minus one (clamped at zero), quadratic polar rank divided by two, exact SAT exclusion, a missing truth table from the census below, or the directional bound below. Call the maximum Φ(D). Each step deletes distinct gates before the next charge is made, so Φ(D) ≤ C(f) ≤ s. The proof uses nested restrictions, with one surviving child per step. It does not sum incompatible branches. The score is a lower-bound certificate, with no assertion that computing its maximum is efficient.

For example, XORs of conjunctions on disjoint blocks have exact complexity Σ(tᵢ−1). This includes parity of directed Hamiltonian cycles on three vertices without self-loops, abc ⊕ def, of cost four. A conjunction of t inputs XORed with K closed Q₈ loops on 6K parameters costs t−1+3K exactly.

## 2. Two explicit families above n

### A construction requiring no disperser theorem

Use base-two logarithms. For n large set q=⌊log log n⌋, t=n−q, M=2^q and k=⌊√M/2⌋. For q<10 use the n-input conjunction instead. Enumerate the q-bit circuits with k AND slots, including dummy slots. Constants in AND operands can be eliminated by replacing (a⊕u)(b⊕v) with ab ⊕ ub ⊕ va ⊕ uv for bits u,v and propagating the correction forward. Thus the number of bits needed to specify the entire DAG is

    B = Σ_{i=0}^{k−1} 2(q+i) + (q+k+1) = k² + 2qk + q + 1.

For q≥10, B/M ≤ 1/4 + q/√M + (q+1)/M < 1, and k>q. Take g to be the least unsigned M-bit truth table omitted by this enumeration, low bit first. This deterministically defines g with C(g)≥k+1. Computing it by enumeration is polynomial in n because 2^B ≤ 2^M ≤ n, with only polynomial work per table and polynomial storage. Scanning for a missing table takes at most 2^B+1 probes. No advice is needed.

For Fₙ=g(y) ⊕ x₁⋯xₜ the lemma gives

    C(Fₙ) ≥ n + k − q = n + Ω(√log n).

For example q=10 gives k=16, B=587 and a bound of n+6. That example starts at n=2^1024. [family.py](family.py) checks the parameters and a tiny census, not the giant enumeration. The upper bound is n+O(Mq) by writing g as a sum of point indicators. Thus this family itself is linear in AND cost. The construction is an explicit asymptotic witness with an impractical threshold.

**A₅ realization.** Write g as the balanced XOR of ≤M conjunctions of q literals and combine with a balanced conjunction on x. This is a polynomial-size formula of depth O(log n). Apply the local Barrington compiler. Each level duplicates a child a bounded number of times, giving polynomial word length. The word evaluates to α exactly when Fₙ=1 and to the identity otherwise. Testing for α is exactly this Boolean function. The varying input is the n assignment bits, with the word fixed for that length. This is an explicit A₅ word family with the same bound. The hard part is the small residual function. Perfectness by itself supplies no AND lower bound.

### A stronger transfer with a published input construction and a recent preprint

Let q=⌊n/2⌋, t=n−q. Take g on q bits to be the explicit directional affine disperser used in [Braulov et al., Theorems 1.1 and 2.1](https://arxiv.org/pdf/2612.22834), based on [Li and Zhong](https://arxiv.org/pdf/2404.17013). Their result for g alone is C(g)≥3q/2−O(log q). The lemma transfers this to

    C(g(y) ⊕ x₁⋯xₜ) ≥ n + q/2 − O(log n) = 5n/4 − O(log n).

Here is the directional argument to specify the dependency. Every nonzero in-flat derivative of g is nonconstant on every affine flat of dimension ≥d, with d=O(log q). A prefix of q−d ANDs can be made affine on a d-flat through any two prescribed distinct points. At each gate choose one of the two affine operands or their XOR that agrees at the two points and fix it. The product becomes affine by Boolean idempotence. Fewer than q−d gates would already make the whole function affine on such a flat. With r gates after this prefix, write g=c⊕S(T) where T consists of the 2r operand contributions from inputs and prefix outputs, and c is the affine output bypass from that same prefix. If 2r<q there is a collision T(a)=T(b). On the prefix flat through a,b the map (T,c) is affine. The derivative in direction a⊕b cancels S(T) and is constant, a contradiction.

The combined function fails the directional hypothesis on the hyperplane x₁=0, where the derivative along x₂ is zero for t≥2. The transfer therefore certifies a different family even though the original disperser alone gives a stronger numerical bound. The external explicit construction is used only in this second route.

**Ceiling.** If a path removes T variables, its internal score is at most T. With only leaf bounds ≤A times residual arity for a fixed A≥1, this method is bounded by An. The census exploits a more expensive leaf on very few variables. Neither construction yields ω(n). There is no proof here for general Boolean HC, unrestricted A₅ satisfiability, or an NP circuit separation.

## 3. Falsification ledger

Write R(S) for log₂ real rank of the matrix of signs (−1)^f across a bipartition S. On quadratics this is exactly the binary rank of the crossing block of the polar matrix. Row and column signs remove local terms and the remaining rows are characters, with one orthogonal row per distinct character. For arbitrary functions computed with s ANDs, all gate values depend on at most 2s linear forms of the original inputs by induction on the operand masks, plus constants. An affine output bypass contributes only row and column signs. Thus R(S) ≤ 2s at every cut.

| Proposed lower charge | Exact test and verdict |
|---|---|
| Sum of R(S)/2 over balanced prefix cuts | [One AND](certs/broadcast18.json) gives 7 at n=18. [A matching](certs/matching18.json) gives 51/2 against 9. For the reflected matching the sum grows quadratically. At n=7 the matching alone ties. |
| Sum over all three re-pairings of half the negative log purity | [One AND on eight inputs](certs/broadcast8.json) gives three units. Each purity is 1/4. Taking the minimum or maximum gives one and is valid by the single-cut rank bound. |
| Sum of symplectic charges on disjoint two-faces, or one log dimension-gap bit per independently witnessed noncentral commutator face | [One AND](certs/broadcast18.json) activates nine faces. The A₅ witness is [34,23]=16 on each face. No joint calibrated device follows from these face tests. |
| Degree minus one plus quadratic rank/2 on a residual slice | [A reused internal wire](certs/reused.json) gives 3 against 2. Even demanding a disjoint cubic and quadratic coordinate witness gives [3 against 2](certs/disjoint.json). |
| Cost of the Boolean component selecting one variable in each block | [Two blocks, eight labels](certs/graph_2_3.json) give a component costing 8 from a function costing 4. The graph tensor construction below extends this to every k. |
| Nonnegative weighted cuts with a universal one-gate budget | Survives only with linear capacity. [Full six-bit product census](certs/mean.json) and proof below. |
| Nested exceptional-block charge | Survives by the lemma, [256 ternary cores](certs/all_cores.json), [HC₃](certs/hc3.json), mixed nonlinear substitutions and nonconstant h tests. |

**Shared witnesses.** Use f=(⊕ even-indexed bits)(⊕ odd-indexed bits), with indices starting at zero. Each balanced prefix used here has both parities independent on both sides. Every consecutive aligned pair with the other bits zero gives AND. This also refutes the sum over a binary tree containing the disjoint pair tests. For the internal example use u=ab and f=(u⊕c⊕e)(u⊕d⊕f₀). The two uses of u are free. Degree three forces two gates, and a=0 leaves a rank-two polar form. For disjoint coordinates use (ab⊕d)(c⊕e⊕f₀). The cube abc and the residual d(e⊕f₀) share a multiplication despite disjoint coordinate tests.

**Four copies.** For the sign matrix H, put P=tr((HHᵀ)²)/2^(2n). The charge −log₂(P)/2 is at most R/2 by Cauchy–Schwarz on the squared singular values. On a quadratic all nonzero singular values are equal, giving P=2^(−R). The script also evaluates the four-corner product directly for 372 cuts. In the eight-input example group adjacent pairs into four bundles. Whichever two bundles are on a side, both parities are available there. All three pairings therefore have rank four. This is a Boolean analogue of changing a pairing. It makes no assertion about a Clifford trace inequality on arbitrary Boolean gates.

**A no-go for fixed nonnegative cut prices.** Give each nontrivial bipartition weight w≥0, with ΣwR/2 ≤ 1 on every single product of two linear forms. Pick the forms independently and uniformly. For a fixed crossing pair of coordinates the 2×2 coefficient matrix is invertible with probability 6/16. On that event the mixed polar entry is one, so E R ≥ 3/8. Consequently Σw ≤ 16/3. Since R≤n/2 on every function the proposed bound is at most 4n/3. The argument also works for purity charges, since they coincide with rank on these random products. This applies to any individually universally budgeted weighting, even if one maximizes over such weightings afterwards. It does not address signed combinations or weights billed against a narrower set of gates justified by an earlier restriction. A budget on one gate alone is necessary and need not suffice for soundness. Averaging R/2 with weights summing to one is sound directly.

## 4. Reproducing the arithmetic target as a cheap Boolean component

Take one block at each of k vertices, with one input X(a,ρ) per tuple of ℓ-bit neighbor labels. Let pₐ be the parity of all inputs in block a. Let l(a,b,j) be the parity of those whose label for neighbor b has bit j set. Compute

    H = ∏ₐ pₐ · ∏_{a<b,j} (1 ⊕ l(a,b,j) ⊕ l(b,a,j)).

The k + ℓ binom(k,2) linear parts are independent. In a block, the constant function and the label coordinate functions are independent by testing the zero label and unit labels. Each directed label coordinate belongs to just one comparison. Hence H has exactly that degree after an affine change of coordinates. A chain uses degree minus one ANDs, which is optimal.

The ANF coefficient of a monomial picking one variable per block is the parity of H on subsets of those variables. Every proper subset misses a block and vanishes. At the full set H is one exactly when the two labels on every edge agree. Thus the component is precisely the complete-graph polynomial of the arithmetic proof, equation (2.1), over F₂. The extra components matter. For two blocks it is inner product of length 2^ℓ, against ℓ+1 gates for H. For three blocks and one bit per edge [all eight consistent monomials](certs/graph_3_1.json) were recovered from five ANDs.

Even allowing paid XORs, H has size 2^O(kℓ) times polynomial factors by literal summation. So in the flat case the arithmetic network bound 2^Ω(ℓ k^(3/2)) cannot extend to circuits merely having this Boolean component. This does not give a cheap circuit for the component itself.
