# Removing the assumption that only the order matters

The two-angle result compares systems of the same size by order alone. The [locked primitives](../../../core/Obelisk/Primitives.lean) allow actual ordered values. They do not require a device to ignore the values. Here we keep all the marks distinct, even in experiments of the same size. This gives a more general classification and a sharp cost of checking the fusion relations.

## A phase for each pair and no further obstruction

Take one finite ordered subdivision into m gaps. Include every coarsening obtained by deleting internal marks, with fixed outer ends. Use the active model of [Proof §§2–4](Proof.md), with the same split and untouched channel equations. A different system is now allowed for each subset of marks. No comparison of isomorphic chains by relabeling is assumed. We classify the labeled operators at each resolution, allowing changes of basis within word spaces. Embeddings are part of the hypotheses, not classified output.

For each pair of finest gaps i<j choose any unit complex number w_ij. At any resolution whose ordered gaps are consecutive blocks B of fine gaps, the square of performing the B and C moves in order has phase

    W(B,C)^(z_B z_C),     W(B,C) = ∏_{i∈B, j∈C} w_ij      (B before C).

Here square means S_B S_C S_B S_C. There are **exactly binom(m,2) independent circle parameters** at fixed multiplicity. There is no hidden matrix in a square. Every choice occurs and completely describes the moves up to word-preserving unitary equivalence.

### Necessity

Induct simultaneously at all resolutions on the separation of the two gaps. For neighbors, merging the pair shows the square is scalar on their equal-side subspace since a coarse reflection squares to the identity. Conjugating by the first move gives the inverse on the unequal subspace. For i+1<j first merge i,i+1. On their equal subspace the commutator expansion in [Proof §4](Proof.md) gives

    C′_(merged,j) = (S_i C_(i+1,j) S_i) C_ij.

Both the coarse commutator and the conjugated one on the right have smaller separation. The right factor C_ij must be scalar there, with coefficient W′_(merged,j)/W_(i+1,j). Conjugation extends it to the other half. This proves the two-bit formula without any homogeneity.

The same equation now says coefficients multiply when merging the earlier two gaps. For merging later gaps expand [U,VW]=[U,V] V[U,W]V⁻¹ with [U,V]=UVU⁻¹V⁻¹. The middle move does not change the two readings in the second commutator. A merge touching neither member leaves the coefficient unchanged by the spectator equation. Iterating gives the rectangle product above.

### Existence and completeness

Choose real θ_ij with exp(2iθ_ij)=w_ij. Sum these real angles over each block rectangle to get Θ_BC. On every resolution set

    S_C |x,h⟩ = exp(i Σ_{B<C} Θ_BC z_B z_C) |x⊕e_C,h⟩ .

These are involutions. On copied words an untouched move has exactly its old phase. Performing the two children, right child first, has the parent phase times exp(iΘ_left,right). Thus the copy inclusions work at all levels. Each pair commutator has exactly the required phase. For an arbitrary solution, divide its edge maps by these explicit phases. The resulting commuting involutions transport the all-zero fiber to all other words independently of path, proving equivalence. The only extra factor is the common hidden fiber. There is no supposition of scalar hidden dynamics in this proof.

The w values can also be viewed as a multiplicative pairing on ordered gap chains, extended by inversion for reversed arguments and value one on a repeated gap. Splitting a gap adds the two child chains. The rectangle identity is precisely bilinearity in this convention. This is one place where the subdivision law determines the available mathematical structure without determining its numerical values.

## Minimum number of comparisons

Use a setting consisting of two distinct gap reflections at one available resolution. Perform the sharp repeat experiment of [Proof §5](Proof.md) and know its exact failure probability. The setting tests whether W=1 because p=(1−Re W)/4. A zero in the mathematics means an exactly zero probability, not a finite batch with no failures.

**Exactly m(m−1)/2 settings are necessary and sufficient to certify plain fusion in the worst case.** Even if each setting must use *adjacent* gaps, it suffices to operate on at most four coarse gaps at a time.

For each i<j leave gap i alone and merge i+1 through j as its right neighbor. Collapse any prefix and suffix to one gap each. The measured phase is

    R_ij = ∏_{k=i+1}^j w_ik .

All these phases equal one exactly when every w_ij equals one, since w_ij=R_ij/R_i,j−1 with empty product one. This inversion tests flatness without recovering the sign of any nonzero angle. If the probabilities are ≤ε, then |1−R|≤√(8ε), so |1−w_ij|≤2√(8ε). The bound on each elementary commutator has no factor depending on m.

For necessity, follow the all-zero transcript of any adaptive exact strategy. Every setting gives one integer linear equation in the finest phase angles modulo 2π. Fewer settings leave a nonzero real null vector. Scale it to a sufficiently small nonzero vector so at least one circle value differs from one. Existence above gives an admissible device with exactly the same transcript. The lower bound counts distinct tested pairs and resolutions. It does not count statistical samples, or permit a single setting that returns many pair tests.

There is a sharp explicit collision for each omitted prefix test. Change w_ij by a phase and w_i,j+1 by its inverse if j<m. Exactly R_ij changes. For m=3 take w₁₂=w₂₃=1 and w₁₃=−1. Both adjacent repeats on this three-gap device pass, yet merging the last two makes the remaining pair fail with probability 1/2. This is the end twist in [the experiment](index.html).

## How little additional symmetry suffices

1. If the moves at every resolution depend only on the number and order of the gaps, the [two-angle theorem](Proof.md) gives a common adjacent phase and at most one extra end phase. At m=3 the two primitive angles are independently variable, so a single pair setting cannot certify flatness in this class either.
2. If in addition the same pair experiment has the same result after cropping away outside gaps, one adjacent test suffices. Comparing all adjacent pairs at two and three gaps as **operators** removes the end phase entirely. Comparing only repeat probabilities identifies real parts, which suffices to propagate a zero. In particular the usual unmarked interval with no privileged outer ends has just one angle under order invariance and operator-level restriction.
3. Under order reversal implemented by a unitary that identifies each labeled move with its reflected move up to sign, a common adjacent phase must equal its inverse. This leaves +1 and −1. The family with α=π/2 and β=0 realizes the latter at the level of move equivalence by the square classification. Reversal alone therefore still allows the incompatible choice. Exchanging both field names leaves z_i z_j unchanged and does not impose even this restriction.
4. If an inserted cut may be forgotten even in an interferometer comparing the two orders on a copied state, the adjacent commutator is +1 at every coarsening. The rectangle argument forces **all** w_ij=1. In particular a purely real family of lifts with real copying maps and real channel intertwiners between real spaces has only real split scalars. Its square phases are all +1. Real structure here is an additional operational restriction.

## What can be constructed with just ordinary functions?

Given the finite set of sections, take its real-valued functions. Use point indicators as orthogonal states and act on functions by precomposition with the actual permutations. Then the preceding interferometric condition holds by equality of permutations. Even the relative positive weights of the indicators are determined if every active exchange is an isometry, since the exchange graph is connected. The projection onto functions independent of one side is the average of the identity and that exchange. The projection onto states that descend across a cut is multiplication by its equality predicate. These are exactly the two path projections.

This is a canonical mathematical construction on the chosen sections. Declaring those functions to be amplitudes, and their projections to be available physical measurements, are further interpretations. A probability distribution on the same eight sections with ordinary deterministic moves obeys the classical subdivision tests as well. Its sharp classical events all commute. Thus a choice of operational meaning is essential even if the same linear operators can be written down.
