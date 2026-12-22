# Reciprocal boundaries and the quantum cost of anonymity

[Interactive experiment](index.html) · [Lean source](Reciprocity.lean) · [Exact checks](checks.txt)

Two completed triples can supply each other with every missing comparison direction. They cannot reconstruct a predecessor that has already been erased. For a delayed binary comparison service, the exact size of a single common carrier is **14 complex dimensions for arbitrary quantum states, 15 for pure states, and 16 classical symbols**. There is also a symmetric joint state where either side can move safely, both moving together destroy a reference direction, and no deterministic rule respecting the symmetry can pick just one side.

The matching and feedback models are finite constructions. No physical evolution, Hilbert space or requirement to execute an operation is inferred from the existence of a matching.

## 1. Definitions and the recovery law

On six occurrences a perfect matching is a partition into three pairs. Overlay two matchings and join opposite points in each alternating component, retaining doubled edges. Write ★ for the resulting matching. Label the fifteen matchings by nonzero four-bit words in the following order. Each pair of digits denotes an edge.

    1  01 23 45       6  05 14 23      11  03 15 24
    2  01 24 35       7  04 15 23      12  02 15 34
    3  01 25 34       8  02 14 35      13  04 13 25
    4  02 13 45       9  05 13 24      14  03 14 25
    5  03 12 45      10  04 12 35      15  05 12 34

Distinct labels compare by bitwise addition in V = F₂⁴. Equal labels return themselves. [verify.py](verify.py) checks the entire table by alternating traversal. Permuting endpoints preserves ★ and extends to a linear action on V by fixing zero. This coordinate choice does not add a preferred endpoint.

For an unordered triple T={x,y,z} of distinct matchings let L=D(T)={x+y,x+z,y+z}. It consists of the three nonzero points of a two-dimensional subspace W. D(L)=L. The 35 public triples are called lines here. Given L, the 13 possible T are L itself and the three-element subsets of each of the three outside cosets of W. Indeed pairwise differences lie in W, and any three distinct elements in such a coset have the three different nonzero differences in W. The missing point δ=x+y+z is zero or outside W, and

    T = (δ+W) minus {δ}.

The public output L is available to the receiver. The delayed probe p compares each element of the live T with p. Call the resulting triple Cₚ(T). The answer is one bit, whether D(Cₚ(T)) differs from L. A device may store a sufficient encoding instead of the live T. If p is outside T, all entries translate by p so the answer is zero. If T={p,y,z}, the new public line is {y,z,y+z}. For T=L this is unchanged. Otherwise it is different. Thus the answer set is empty for T=L and exactly T for every other predecessor.

All classical collision and minimum-repair statements use **[Obelisk.recovery_iff_constant_on_fibres](../Obelisk/Recovery.lean)**. On attainable readings, a target is exactly decodable iff equal readings imply equal targets. For an auxiliary record supplied before erasure, one needs at least as many labels as the maximum number of target values sharing a reading. Numbering targets within each fibre attains that price when a fixed codebook is allowed. Extra constraints on how the labels transform can raise the price. In the quantum setting we first use this law to identify distinct target rows, then prove the additional orthogonality condition below.

## 2. The reciprocal reference theorem

Let the two public lines L and M span W and U respectively. The two systems share the same six occurrences and may compare matchings across the interface. No outside matching needs to be selected. Put r=2−dim(W∩U). The comparison closure is exactly (W+U) minus zero. Indeed the union and the nine cross-comparisons already contain every nonzero sum. Further comparisons cannot enlarge the span.

For each side, the reachable outside cosets number 2^r−1. Each exposes four distinct nonzero response rows, and all invisible inputs give the same zero row. Apply Obelisk.recovery_iff_constant_on_fibres to the response functions, with both public lines fixed. The minimum arbitrary codebook per side is 1+4(2^r−1). With independently variable predecessors and the two roles distinguished, the joint response function has the product number of classes.

| Shared entries | r | Available probes | Rows per side | Joint rows | Ordered public pairs |
|---:|---:|---:|---:|---:|---:|
| 3 | 0 | 3 | 1 | 1 | 35 |
| 1 | 1 | 7 | 5 | 25 | 630 |
| 0 | 2 | 15 | 13 | 169 | 560 |

Each line has three points. Through each point there are seven lines, including itself, since the fourteen possible other entries come in pairs. This gives 18 distinct intersecting lines and 16 complementary lines per public line.

**A canonical experiment.** In the complementary case the nine cross-comparisons are all different. Together with the original six entries they yield every matching. The set of positive answers over this entire bank, kept as an unordered subset of actual matchings, recovers T on either side by §1. This requires no distinguished order or selected first member. Keeping only how many answers were positive loses the identities. That count has values 0 or 3. By Obelisk.recovery_iff_constant_on_fibres the count-3 fibre has twelve targets, so twelve additional labels suffice and are necessary for full recovery from that count and L.

This result concerns which tests become available. If only the completed records L,M physically survive, all 169 predecessor pairs are already in one fibre. By the same theorem no processing of L,M can reproduce their different joint responses. Conversely if the service is required before compression, 169 joint labels are necessary and sufficient with fixed codebooks. Each partner supplies two missing directions; no specific member of its triple is individually indispensable, since any two span it.

Two qualifications matter. First, a shared six-occurrence interface or an identification of the two endpoint sets is required. Two disconnected copies do not provide that identification. Second, equivariance of a whole bank differs from choosing an individual probe. Exhaustion of the stabilizers of ordered complementary pairs gives 380 pairs for which no entry of the partner is fixed, and 180 for which exactly one is fixed. No deterministic equivariant selector of even one partner entry works universally. The bank construction keeps the indexing by actual matchings. Quotienting each side by independent renaming changes the problem.

## 3. The fourteen-dimensional anonymity theorem

### Contract

The encoder receives T. Its public L is known separately and serves as classical conditioning data at no cost. A single Hilbert space H carries one unitary representation of all six-endpoint permutations G=S₆. Density matrices obey ρ(gT)=U(g)ρ(T)U(g)*, and the binary tests transform covariantly with L,p. Every probe is answered exactly. The encoding cannot depend on a future choice of partner or probe. There is no auxiliary frame, extra side record, shared entanglement or separate representation chosen for each L. Under this contract:

| Encoding model | Exact minimum |
|---|---:|
| Fixed codebook without covariance | 13 labels or dimensions |
| Covariant density matrices | 14 dimensions |
| Covariant pure states | 15 dimensions |
| Randomized classical encoder with a permutation action | 15 symbols |
| Deterministic classical encoder with a permutation action | 16 symbols |

All these carriers fit in a four-bit or four-qubit register as appropriate. The separation is in exact dimension. It is not a reduction in the rounded number of qubits.

### Lower bound

The 13 target rows in a fibre are different by §1 and Obelisk.recovery_iff_constant_on_fibres. For any two choose a probe on which their bits differ. Its effect E satisfies 0 ≤ E ≤ I. Expectations one and zero force the respective supports into its eigenvalue-one and eigenvalue-zero subspaces: diagonalize the density matrix and use positivity on each occupied eigenvector. Thus the 13 supports are pairwise orthogonal. In dimension 13 they must all be rays and exhaust H. This argument allows arbitrary mixed encodings and measurements.

Here is the obstruction to 13. Split the six occurrences into Xᵢ,Yᵢ indexed modulo three. Let L consist of the three matchings Xᵢ ↔ Yᵢ₊ⱼ for j=0,1,2. This is a public line, since overlaying two shifts gives the third as the opposite matching. Consider

    g : Xᵢ → Xᵢ₊₁,  Yᵢ → Yᵢ₊₁
    h : Xᵢ → Xᵢ₊₁,  Yᵢ → Yᵢ₋₁.

Both preserve L. They are conjugate in G by reversing the Y indices, hence have equal trace in any unitary representation. The twelve outside predecessors are indexed equivariantly by their missing matching δ. An invariant matching of either rotation must be entirely cross-partition: an internal edge would have an orbit of three intersecting edges. For g the invariant cross-matchings are precisely the shifts in L. For h they are the three anti-shifts Xᵢ ↔ Yⱼ₋ᵢ, all outside L.

In an orthogonal basis of the 13 rays, only fixed rays contribute to trace. The exceptional ray T=L is fixed by both rotations. Its eigenvalue is one: simultaneous reversal of both indices preserves L and conjugates either rotation to its inverse. On a preserved ray an eigenvalue equal to its inverse and of order dividing three is one. For the anti-shift indexed by j, the reflection Xᵢ → X₋ᵢ, Yᵢ → Y₂ⱼ₋ᵢ preserves L and the anti-shift and conjugates h to its inverse. The same argument forces each additional fixed-ray eigenvalue to be one.

Therefore tr U(g)=1 and tr U(h)=4, a contradiction. This proves d≥14.

For pure states in dimension 14 the 13 message rays have a one-dimensional orthogonal complement invariant under the stabilizer of L. The same reversal argument adds one to both traces, producing 2 and 5. Thus pure-state dimension is at least 15. More generally, in any 14-dimensional solution the exceptional message for this L must have rank two. A nonexceptional rank increase would repeat on an orbit of at least three under the stabilizer (the two outside orbits have sizes 3 and 9). If all ranks were one the preceding contradiction would apply.

The argument also permits a projective unitary action when covariance is only required on density operators. In the excluded cases the exceptional ray exists. Rephase each stabilizer operator to fix a chosen vector of that ray exactly. This makes its restricted action an ordinary representation. Global conjugacy then preserves absolute trace, still violated by 1 versus 4 or 2 versus 5.

### Exact upper bound

Start with the 15-dimensional permutation space on matchings with orthonormal vectors eᵢ. The common carrier H is its 14-dimensional zero-sum subspace. For a given L let O be the twelve outside indices. Write 1_S for the sum of the basis vectors indexed by S. Set

    h = 1_O − 4·1_L
    wᵢ = eᵢ − 1_O/12 + h/√720       (i in O).

All wᵢ are in H. The centered outside vectors have Gram entries δᵢⱼ−1/12. They are orthogonal to h and ‖h‖²=60. The added term contributes 60/720=1/12 to every entry, so the twelve wᵢ are orthonormal. Their orthogonal complement in H is the two-dimensional plane Z_L of zero-sum vectors supported on L.

Encode a predecessor with missing point i outside L by the projector onto wᵢ. For T=L use the density matrix Π(Z_L)/2. These formulas commute with every endpoint renaming. For each query use the sum of the projectors for the outside messages answering yes. All required tests are covariant, commute at fixed L and can be repeated without disturbing the encoded state. Thus dimension 14 is attained. The rank-two plane supplies the missing contribution to the character: g fixes all three entries of L while h cycles them; on Z_L the traces are 2 and −1, so the two total traces now agree.

For pure states use the full 15-dimensional permutation space. Give each outside matching its own basis vector and encode the exceptional case by 1_L/√3. The same tests work.

### Classical comparison

For completeness, the [previous sixteen-symbol argument](../Synthesis/Review.md) uses a different public line, the three matchings through one edge e. Its stabilizer H₀ has order 48. It fixes the exceptional history and acts transitively on the twelve others. By Obelisk.recovery_iff_constant_on_fibres those histories require distinct labels. Thus the label set has an H₀-fixed point and a twelve-point H₀-orbit. In an alphabet of size at most 15, the full group orbit containing this latter orbit has size 12 or 15 by divisibility into 720. For size 12 the point stabilizer of order 60 contains a transposition preserving e and an outside matching, and a 5-cycle by Cauchy's theorem. Their conjugates generate at least the symmetric group on five vertices, impossible. For size 15 the H₀-fixed point identifies this transitive action with the action on edges, whose H₀-orbits have sizes 1,6,8. Neither works. Zero and the fifteen matching symbols realize the missing-point code. 

**Randomized classical encodings need exactly 15 symbols.** Exact distinct response rows require disjoint probability supports, by the same separating binary tests. Under H₀ the twelve outside supports have equal cardinality. Below 15 they must be singletons, so the size-12 orbit exclusion still applies. Conversely take the 15 matching symbols, transmit the outside missing point deterministically and use a uniform draw from L for the exceptional message. This distribution is covariant and its support is disjoint from every outside symbol. The mixed quantum advantage over randomized classical encoding is therefore one carrier dimension. Pure quantum and randomized classical encodings tie at 15 here.

## 4. The simultaneous renewal obstruction

We now supply an explicit feedback rule. It is a mathematical experiment on **live** triples. A pair of completed public lines alone cannot supply the missing predecessors or choose this rule.

Let the live inputs be T,S with public lines L=D(T), M=D(S), and take W,U complementary. The right side offers its whole M to the left and conversely. Exactly one probe from M changes D(T) if T intersects M, since the three points of M occupy the three different outside cosets of W. Otherwise no probe in M changes it. The left rule uses that unique probe p when it exists, replacing T by Cₚ(T), and holds when none exists. Right uses the analogous rule. No choice of names, orientations, lookup order or particular external probe is needed. This rule permits the probes to be tested before committing the response. It remains a stipulated rule.

### The serial preservation theorem

A responsive T has form {p,p+b,p+c}, with p in M and b,c distinct nonzero members of W. The update gives {p,b,c}. Its new line consists of b+c, p+b, p+c, all outside U. Hence complementarity survives. The same p remains the sole intersection with M. Repeating this one-sided move undoes it. Holds are also involutions. Thus either one-sided map is a permutation on complementary inputs and any prescribed succession of such moves stays complementary. A left-then-right sweep is reversed by a right-then-left sweep. This proof also shows the post-update public lines need not identify the earlier private state.

### The simultaneous loss theorem

If both respond, write a=b+c and take q in L as the right side's unique probe. Write S={q,q+e,q+f}, with e,f in M distinct and d=e+f. In W⊕U coordinates the two new lines are

    {a,p+b,p+c}       and       {d,q+e,q+f}.

They intersect precisely when q≠a and p≠d. Then the unique common point is p+q. There are nine choices of p,q. Each inequality leaves two choices of the omitted point a or d. Thus 36 of 169 pairs lose exactly one direction. Per complementary pair four inputs per side are inactive (the public line and the three omissions indexed by partner entries), giving 16 holds and 117 other safe updates. These are counts, not probabilities without a distribution on inputs.

For the complementary input domain the simultaneous map has exactly 74,480 output fibres of size one and 10,080 of size two, as checked exhaustively in [verify.py](verify.py). The latter are exactly the noncomplementary outputs. Against Obelisk.recovery_iff_constant_on_fibres with the full ordered live predecessor as target, exact reversal of this simultaneous step costs two auxiliary values in the worst case. The serial sweep is a permutation and costs one value, i.e. zero extra bits. This price concerns the observed complete updated live pair, with the old public lines not supplied separately. It differs from the 169-to-25 change in the capacity of the future menu.

### The symmetry obstruction theorem

Use the explicit live input in the four-bit chart

    T={6,7,15},  S={2,9,15},     L={1,8,9},  M={6,11,13}.

The two simultaneous outputs are {1,6,9} and {6,9,11}. Their public lines share 15. The actual endpoint permutation (0 5)(3 4) interchanges T and S. Composing it with exchange of the system roles fixes the input but swaps the two one-sided actions. An anonymous deterministic selector respecting both symmetries cannot select exactly one. Responding together loses complementarity. If preserving complementarity is mandatory, the only invariant choice among hold, left, right and both is hold.

Of the 10,080 unsafe inputs counted with public pairs unordered, 2,880 have a symmetry exchanging the roles in this manner. This is a finite enumeration over all 720 endpoint permutations. One distinguished side is sufficient to choose a safe first action. If a specific first side must be recoverable from the augmented public record, Obelisk.recovery_iff_constant_on_fibres requires two values for the two designations sharing that unmarked record. This is a side designation transforming under exchange. An inert bit with identical value and trivial action cannot break a symmetry. A symmetric random choice has symmetric law, but its individual samples still choose a side.

### The finite return theorem

For the specific rule above, the following table holds for every complementary public pair. The period counts complete left-then-right sweeps, recomputing the public line before the second update.

| Initially active sides | Simultaneous result | Serial period | Number of pairs |
|---:|---|---:|---:|
| 0 | Unchanged | 1 | 16 |
| 1 | Complementary | 2 | 36 |
| 1 | Complementary | 4 | 36 |
| 2 | Complementary | 2 | 9 |
| 2 | Lost one direction | 3 | 36 |
| 2 | Complementary | 4 | 36 |

The table is an exhaustive finite proof in [verify.py](verify.py), applying [the update](dynamics.py) to every one of 280 unordered complementary public pairs with 169 live choices. The inverse order has the same periods. Period totals are 16,45,36,72 for lengths 1,2,3,4. In particular the explicit conflict above belongs to a three-sweep orbit whose two directions correspond to the two orders.

## 5. The stationary countermodel

Take two distinct complementary lines as both the public and live triples. Each is already closed under its own comparisons. The two jointly generate all 15 nonzero matchings, and the table of all their comparisons is itself closed. All delayed responses for these two exceptional inputs are zero. The serial and simultaneous rules above hold them fixed. This example has full mutual reference capacity and no change at all.

More generally the static evaluation table contains all mathematical answers without a call to a scheduler. Even if the stipulated feedback rule is applied repeatedly, the finite returns above defeat any strictly increasing score along all active serial steps. Coupling can force retention **if** the future service is promised. It can even make an extra choice necessary **if** a safe move must occur. It cannot force the promise, the choice, an irreversible arrow, or unbounded novelty from perfect pairings alone.

## Verification and reproduction

Run `sh check.sh`, `python3 verify.py` and `node test.js` in this folder. All paths in the archive preserve their relative layout. The browser viewer is offline. The algebraic proofs do not require NumPy. [Reciprocity.lean](Reciprocity.lean) checks the reduced response tables and prices, support-rank arithmetic, phase and trace arithmetic, symmetry dilemma and stationary witness under Lean 4.36.0, one job, warnings as errors. The Hilbert-space proof, matching geometry and orbit arguments are written proofs. The rotation fixed sets, Gram coefficients, label covariance, partner selectors, fibres and finite dynamics are checked by exact integer enumeration. The full quantum proof is not Lean-formalized. No priority claim is made.
