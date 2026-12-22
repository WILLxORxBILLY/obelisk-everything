# Commutation determined by the selected relationships

## The Relationship Quotient Theorem

Fix n cells, q=2ⁿ and m=q², with the offset experiment and involutions on used supports of [Contract.md](Contract.md). Take the active nonzero labels A, or any larger set of nonzero labels containing them. Define

    W = F₂^A / span{e_a + e_b + e_c | (a,b,c) is selected},   v_x = [e_x].
    π(v_x) = x,   v_0 = 0.

The map to the original labels is well-defined, since selected lines sum to zero. For any assignment of scalar exchange signs on a nonzero block satisfying the products, the exchange bit matrix on A is exactly the pullback of an alternating form K on W satisfying two linear tests.

1. Each selected pair commutes, K(v_a,v_b)=0.
2. For a basis of dependencies of the incidence rows, concatenate each dependency's triples and sort the letters by label. Sum K(v_x,v_y) over all crossings. Require even total.

Indeed exchanging any letter past ab=c makes the three exchange rows sum to zero. This proves factorization on W even when π has nonzero kernel. Sorting a dependency of products of involutions proves the second test. Conversely split K into symplectic pairs and radical. Assign the corresponding Pauli word on p qubits, 2p=rank K, to each label, dropping radical coordinates. Correct the product signs by flips on the individual words. Each dependency sign is the sorting parity, so the incidence equations for these flips are consistent. This proves the scalar sign classification, before testing calibration. If all commutators are central on the zero support, apply this argument on each irreducible block separately. Different blocks may realize different forms. No form on the original bits is imposed. ∎

## The Offset Capacity Theorem

Suppose Alice's used space has **one** scalar sign per pair in A, independent of block. Let R=rad K, a=dim π(R), d=2ᵖ and b=⌈(|A|+1)/d²⌉. The common dimension budget D must satisfy

    floor(D/d)² ≥ b 2ᵃ.

Transfer makes the scalar signs the same on Bob's used space. In an irreducible summand of the active detectors, a product with radical degree commutes with every letter, so is scalar. Representatives of the 2^(2p) cosets modulo R are trace-orthogonal by conjugating with a distinguishing generator. They span the generated matrix algebra, since words of the same degree modulo R differ by a scalar. The irreducible algebra is full, so its dimension is d². Equivalently, choose p independent pairs of anticommuting words, phase them to square to one and diagonalize one of each pair. Their partners transitively flip the signs. The remaining letters are products of those words up to scalars, so irreducibility forces one-dimensional joint eigenspaces.

For a fixed left-right pair of irreducibles every nonzero pure-state coefficient block is a scalar times a unitary by transfer. Dividing two such intertwiners shows that the difference of their offsets must act by conjugation within the left block. Every radical word is scalar there. Thus the difference character must be trivial on π(R). One pair covers at most m/2ᵃ offsets. At every offset, |A|+1 independent operators require at least b occupied pairs, since each pair contributes at most d² dimensions. Counting the pairs over all offsets proves the bound. Neither irreducible multiplicities nor mixtures weaken it. ∎

## The Two-Register Theorem

Now take A to be all nonzero labels and ask whether there is a device at dimension at most 2q with a single scalar exchange sign per pair on Alice's entire used space. The signs are unknown. Products need hold only on the occupied zero support. For each viable form on W let 2p be its rank and a=dim π(rad K). **The exact test is that some viable form passes either condition.**

1. p+a ≤ n+1.
2. p=n, a=2 and all m label symbols including zero are distinct modulo the radical.

For necessity, every irreducible active block has dimension 2ᵖ. This excludes p>n+1. For p=n+1 the capacity bound requires a=0. For p=n it gives a≤2. For p<n, at least 2^(2n−2p) blocks participate at each offset and a≥2n−2p by surjectivity of π. Thus p≤n−2 is impossible and p=n−1 requires a=2. In the remaining case p=n, a=2 both sides have exactly two irreducible blocks, with exactly one block pair per offset by equality in capacity. On the occupied block a collision modulo the radical would make two labels proportional, violating orthogonality.

For sufficiency in case 1, write W as paired planes plus R. On p qubits encode the paired coordinates. On a additional qubits use independent X words for the image of R in V. This linear map has kernel R∩ker π, so the native projection factors through its image. Distinct labels remain distinct. Every offset character therefore extends to a Pauli shift. Correct signs as in the Relationship Quotient Theorem, and use the transpose and entangled construction of [Contract.md](Contract.md).

In case 2, let g(x) be symplectic Pauli coordinates modulo R. These are a permutation of all m addresses. Let s_x be the corrected signs as bits. The native functions B(x,d), taken modulo implemented shifts B(g(x),z), span a space of dimension a. Indeed the symbols span W, and a native functional factors through W/R exactly if it vanishes on π(R). Choose u and v representing a basis of this quotient of functions. For each d solve

    B(x,d) = i B(x,u) + j B(x,v) + B(g(x),z)   for all x.

The first station has two q-dimensional blocks indexed by i and the second two indexed by j. Use the same word P(g(x)) on both stations, transposed on the second. The first sign is s_x+i B(x,u), the second s_x+j B(x,v). For d occupy block pair (i,j) with the maximally entangled state shifted on the first side by P(z). All detectors are fixed. Trace orthogonality gives every off-diagonal moment and the displayed identity gives the matching moments. At zero use (0,0,0). The additional signs cancel in every compatible product. This constructs the device in dimension 2q per station. ∎

The same argument gives an exact compact test on **any spanning active alphabet** when p=n, a=2 and the active symbols including zero have distinct images. The graph of the map x↦g(x) on the active labels spans a linear relation in V⊕F₂^(2n) of dimension 2n+a with both projections onto. For the second projection this follows from the definition of g. Both projection kernels have dimension a. The relation is a union of disjoint complete bipartite graphs on equally sized left and right classes, by linearity. Complete the active matching by any bijection inside each class. This preserves the graph rank and both twist directions. The conclusion is an upper certificate even for the unrestricted model.

## The Unique Active Form Theorem

For [the 26 input triples](lines.json), **exactly one scalar exchange form on the 35 active labels can work throughout Alice's used space at dimension 16**. It is allowed to vary the observables themselves across irreducible blocks. Its exchange signs cannot come from any bilinear form on the original six bits.

The active incidence matrix has rank 25. The 35 symbols give W of dimension 10 and π has rank six. On the original bits the commutation and sorting tests have zero kernel, so β≥16 by [the native gap](Contract.md). In W there are 45 possible form coordinates and 19 free bits. [capacity.py](capacity.py) checks every one of the 524,288 possibilities. The offset rank used there is computed from H=ker π. If z is the rank of the restricted map H→W* induced by K, then dim π(R)=dim R−dim(R∩H)=6−2p+z. The 36 active labels including identity require the number of pairs in the capacity bound. Just 50 forms remain at dimension 16, all with p=3 and a=2. Exactly one separates the 36 symbols. The one-pair argument rules out all 49 collisions. See [counts](capacity.log) and [candidate list](capacity.json). The unique form is 31643666302808 in the [quotient basis](initial.py), with upper-triangular entries in increasing second index, then increasing first index, starting at bit zero.

For an independent check, [scan.cpp](scan.cpp) and [pool.py](pool.py) enumerate by a binary Gray walk. Exactly eight rank-six forms separate the active symbols. Seven have graph rank nine and one has rank eight. See [pool.log](pool.log). The rank-eight graph completes by the preceding theorem. Thus the optimum is 16. The count of one concerns a common scalar exchange law on the active labels. The older construction could instead change that law between zero and nonzero offset blocks. The difference between the two constructions matters. ∎

## The Spectral Counting Theorem

Suppose L is a set of c pairwise commuting label involutions including the identity on the zero support. Regard their products as binary words, modulo **any verified** equalities among those products. Write X for the c corresponding binary vectors. Suppose X+X contains a binary subspace of dimension h. Then

    β ≥ 2ʰ ⌈c / 2ʰ⌉.

The proof uses the marginal expectation at zero. A nonzero element of that subspace is represented by two distinct labels, so its expectation is zero. Joint sign projections of the h basis words therefore have weights exactly 1/2ʰ by expansion. No unproved independence of the formal words in the actual device is needed. Each joint eigenspace for all of L has weight at most 1/c. Indeed the c signs are orthonormal functions of the full joint eigenvalue with its probability weights. At an outcome of weight p the corresponding row of the matrix with orthonormal columns has squared norm cp≤1. Thus each of the 2ʰ groups requires at least ⌈c/2ʰ⌉ occupied full outcomes, and these occupy orthogonal subspaces. ∎

## The Two Completions Theorem

**Every one of the 289 other compatible triples t has a common future T for which β(M∪T)=16 and β(M∪T∪{t})=64**, where M is the original set of 26. Both comparisons allow arbitrary devices. The choice of T depends on t. Two distinct scalar exchange matrices on all 63 nonzero labels suffice for the cheaper sides of all these comparisons. They agree on the 35 active labels. The sign choices for the individual detectors can change with T.

[final.json](final.json) contains the two permutations, the 32 sign assignments and support lists, and the proof data for each target. [verify_pair.py](verify_pair.py) checks every line product and all 64 offset choices. Both completions use u=1, v=16 and four block pairs serving 16 offsets apiece. Every cheaper system contains M, so the native lower bound still applies. For each expensive side the checker verifies a commuting set and equalities of its pair products. [words.py](words.py) replays every cancellation, reversal and merge needed by the two-letter proofs using a separate equivalence relation. The rules are ab=cd ⇒ ba=dc and ca=db. For (25,34,59) the additional [word table](long.cpp) introduces names for products, using xa=y ⇒ ya=x and xa=y, xb=z, ac=b ⇒ yc=z. Mergers identify only provably equal words. Completeness of the table is unnecessary. All equality tests in this case use names obtained by following transitions from the identity.

A verified equality ab=cd gives the relation e_a+e_b+e_c+e_d=0 among commuting labels. [pack.py](pack.py) reduces these rows together with e₀=0. For each witness the checker verifies that every vector of the supplied binary subspace belongs to the differences of the reduced label vectors. The Spectral Counting Theorem gives 64 in each case. The classical upper bound is 64. See [verify.log](verify.log). ∎

## The Majority Reduction Theorem

To decide whether a common scalar law can realize a selection by dimension 2q, [quotient.py](quotient.py) only needs an alphabet containing the active labels and, including zero, **strictly more than half of all labels**. Enlarge a smaller alphabet with arbitrary labels to meet this bound. Apply the same two conditions from the Two-Register Theorem there.

Such an alphabet spans V. The cases p≥n have the same necessity proof as before, since b≥1. For p<n write l=n−p≥1. The capacity bound and a≥2l imply b≤4. But b>4ˡ/2. Thus l=1, b≥3 and 2ᵃ≤16/3, forcing a=2. This is case 1. For sufficiency in case 1 choose a preimage in W for every missing original address and use its Pauli word. Distinct addresses remain distinct because π factors through the image. Case 2 uses the matching extension proved above. This proves the claimed criterion, even if only the majority alphabet was required to share a scalar exchange law to begin with. ∎

## The Completion Minimum Theorem

Two full exchange matrices are **necessary** for the 289 cheaper-side witnesses in the Two Completions Theorem if each cheaper realization has scalar exchange signs fixed over the entire used space for all labels. The claim permits different choices of detector signs, states and extensions. It does not restrict the expensive side.

By the Unique Active Form Theorem, there are two irreducible blocks per station for the active detectors and exactly one occupied pair per offset. Every block participates. The marginal at an offset has as support the corresponding whole eight-dimensional block. By transfer, all remaining detectors preserve each such block. Their commutation signs with the active generators fix their Pauli coordinates uniquely, because on an active irreducible the 64 Pauli words are a basis with distinct conjugation signs under those generators. In each block the active words may be identified with the chosen Pauli coordinates up to individual signs and unitary equivalence, using the paired-generator proof of the capacity bound. Hence the extra detectors are Pauli words up to signs and have the same coordinates on both left blocks. Orthogonality at zero makes the resulting g a permutation.

Consider the graph of this full permutation. Its rank equals six plus the dimension of the native characters modulo the implemented shifts. Applying capacity to the full alphabet at dimension 16 bounds that dimension by two. The active graph already has rank eight. Thus the whole permutation is inside the active graph span. The remaining nonempty matching classes have sizes 1, 2 and 3, with counts 5, 7 and 3 respectively. There are (2!)⁷(3!)³ = 27,648 completions. Distinct completions give distinct full exchange matrices because the original 35 images span all six Pauli coordinates.

For one such g let J contain the compatible lines (x,y,z) with g(x)+g(y)=g(z) and B(g(x),g(y))=0. The remaining product tests are one incidence sign system. [minimal.py](minimal.py) checks every completion. Each has some outside line t in J whose addition cannot cause a sign contradiction above M. To verify this, regard each sign equation h·s=b as column (h,b), contract M, and start a basis with the contradiction e=(0,1). Each nonbasis column connects to the basis elements of its expansion. A change from consistent to inconsistent would give a minimal expression of e using t, hence a circuit containing both. Such a circuit cannot cross components, since distinct components use disjoint basis coordinates. The reported t lies outside e's component. See [mat.py](mat.py), [the run](minimal.log), and [one zero-based target per completion](blind.json).

Any cheaper support using this matrix is a consistent subset of J containing M. Adding the reported t preserves consistency. With the new signs, the same two-register construction still realizes it at 16, so this matrix can never witness the required increase for t. Exhaustion proves necessity. The two matrices in final.json prove sufficiency. ∎

## The Parallel Sign Theorem

For arbitrary additional triples above M, the decision at dimension 16 under a common scalar exchange law is exactly a sequence of bitset operations and binary row reductions. [indexer.py](indexer.py) assigns one bit to each of the 27,648 completions. For each triple store an admissibility mask J and a bitset of right sides b. Intersect the live mask with J. Reduce the common incidence row against the pivots, XORing the corresponding right-side bitsets. If the row vanishes, discard exactly the set bits of the reduced right side. Otherwise keep that pivot. The same pivots work across all surviving completions because their incidence columns agree. This implements the preceding necessity and sufficiency test independently in every bit position. ∎

The index has two 3,456-byte masks per compatible triple. After preprocessing, a row needs at most 63 pivot XORs and a constant number of mask operations. Reducing the basis fully and masking away dead coordinates gives an insertion-order independent description of the surviving sign systems. This is sufficient for updates. Minimality of that description as a predictive record is not asserted. The general calculator instead takes up to 2ᶠ iterations times polynomial work in the explicit alphabet size, where f is the number of free form bits on W. Its work cap gives an undecided answer on exhaustion.

## The Central Block Theorem

A further exact reduction permits exchange signs to differ between irreducible blocks. Assume commutators of the detectors are central throughout the used space. This condition is stronger than requiring centrality only at zero. The following is an algebraic characterization for any budget. It does not require a common exchange matrix.

Use the *free* binary symbols on all nonzero labels. A block type consists of an alternating form J on these symbols and an individual sign string σ with σ₀=0. Quotient by the radical of J and fix paired coordinates g_J. A block costs 2^(rank J/2). Identify sign strings differing by an implemented shift B(g_J(x),z) with the pairing in those coordinates. The types are finite. Use transposed conventions at the second station.

Choose two sets of types, left and right, each within budget. For each offset d retain those left types whose twist by B(x,d) is in the right set. At d=0 further retain only types satisfying every product in the selection. For each d require a probability distribution on the retained types with

    Σ weights × [g_J(x)=g_J(y)] × (−1)^(σ_x+σ_y) = 0    for each x≠y.

The existence of the sets and distributions is necessary and sufficient under centrality. On each irreducible the exchange signs are scalar, since the commutators are central and conjugation by an endpoint inverts them. The paired-generator decomposition above gives the indicated irreducible signed Pauli words. Equivalent irreducibles differ by a shift of signs, because every sign change on a paired basis is implemented by a Pauli word and any remaining intertwiner must be scalar. The trace contribution of each matched block to the Gram matrix is exactly the displayed signed indicator. Transfer projects each pure component onto matching pairs only, and their squared norms give the weights. Repeated equivalent copies can be merged. At zero all occupied blocks satisfy the products. Conversely mix the maximally entangled vectors of the matched pairs using those weights, applying the shift that aligns each pair. The displayed equations and unit diagonal establish calibration and the zero products give the required compatible tests. ∎

This last theorem eliminates continuous matrix variables for central devices but still involves a finite selection problem and linear feasibility. A general optimal device need not be assumed central. The 289 comparisons above are unconditional because each expensive-side proof uses only forced product identities and calibration.

## The Spectator Theorem

Take any of the 289 certified comparisons, append s≥0 cells and impose every triple multiplying a nonzero original pure label with a nonzero pure label of the appended cells. Keep all offset calibrations for the enlarged system. Leave the appended cells otherwise free. **For all n=3+s the two optimal dimensions are exactly**

    16 · 2ˢ  →  64 · 2ˢ,      equivalently  2q  →  8q  with q=2ⁿ.

For the cheaper side, tensor the verified 16-dimensional device with ordinary Pauli coordinates on the appended cells, using product offset states and tensor words on mixed labels. This gives all required moments and products. A native form at the enlarged minimum would have to vanish on every cross pair, so would split into two diagonal blocks. Its original restriction has to be zero by the tests on M alone. It is singular, and the doubling gap forces the matching lower bound 2q.

For the expensive side the classical 64-dimensional device on the first three cells tensored with the same appended device attains 8q. For the lower bound, [verify_six.py](verify_six.py) verifies six independent commuting spectral bits for every target. There were 255 such certificates in the first verification. For the other 34, [six.py](six.py) constructs the additional [proof vectors](upgrade.json) using the longer word table. See [the replay](verify_six.log). The certificates depend solely on the original products. They therefore apply on the enlarged zero support. All appended detectors commute there with the original detectors by the cross products.

Let E be any one of the 64 joint sign projections. Its expansion consists of the identity and 63 nonconstant products, each equal on this support to A_x A_y for two distinct original labels. Write R_u for an appended detector including R₀=I, and ω for zero marginal expectation. For all u,v,

    ω(E R_u R_v) = [u=v] / 64.

Indeed each nonconstant term gives ω((A_x R_u)(A_y R_v))=0 by orthogonality of the distinct mixed labels. The constant term gives the displayed expression. Thus 4ˢ appended operators are orthogonal on every projected sector. Each sector needs at least 2ˢ dimensions, proving the lower bound. This argument also shows why merely counting occupied sectors without the mixed moments would be insufficient. ∎

Each comparison is a witness above the same embedded M. The cross products can themselves be included in the common future. This proves liveness of all 289 embedded targets in every larger full universe. It makes no claim about every other target using one of the new coordinates.
